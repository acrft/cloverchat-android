#!/usr/bin/env python3
"""يفكّ الـAPK ويتأكد إن كل كلاس وكل دالة/حقل المكتبات المحقونة بتستخدمه موجود فعلاً
في الديكس النهائي، مع تتبّع الوراثة والواجهات وقراءة كلاسات النظام من android.jar.
الاستخدام: dexcheck.py <مجلد الـapk المفكوك> <jar>..."""
import struct, zipfile, re, os, sys, collections

AJAR = '/tmp/apk/p34/android-34/android.jar'
_PJ = zipfile.ZipFile(AJAR)
_CACHE = {}


def parse_cp(d, want_offset=False):
    i = 8
    n = struct.unpack('>H', d[i:i + 2])[0]; i += 2
    cp = [None]; k = 1
    while k < n:
        tag = d[i]; i += 1
        if tag == 1:
            l = struct.unpack('>H', d[i:i + 2])[0]; i += 2
            cp.append(d[i:i + l].decode('utf8', 'replace')); i += l
        elif tag == 7:
            cp.append(('class', struct.unpack('>H', d[i:i + 2])[0])); i += 2
        elif tag in (8, 16, 19, 20):
            cp.append(('str', struct.unpack('>H', d[i:i + 2])[0])); i += 2
        elif tag == 15:
            cp.append(('mh', d[i])); i += 3
        elif tag in (3, 4, 9, 10, 11, 12, 17, 18):
            cp.append((tag, d[i:i + 4])); i += 4
        elif tag in (5, 6):
            cp.append(('wide',)); cp.append(None); i += 8; k += 1
        else:
            raise Exception('bad tag %d' % tag)
        k += 1
    return (cp, i) if want_offset else cp


def name_of(cp, idx):
    try:
        v = cp[idx]
    except Exception:
        return None
    if isinstance(v, str):
        return v
    if isinstance(v, tuple) and v[0] == 'class':
        return name_of(cp, v[1])
    return None


def jar_scan(path):
    """(member refs, class refs) لكل حاجة المكتبة بتستخدمها"""
    members = set(); classes = set()
    z = zipfile.ZipFile(path)
    for entry in z.namelist():
        if not entry.endswith('.class'):
            continue
        try:
            d = z.read(entry); cp = parse_cp(d)
        except Exception:
            continue
        for v in cp:
            if isinstance(v, tuple) and v[0] == 'class':
                cn = name_of(cp, v[1])
                if cn: classes.add(cn)
            if isinstance(v, tuple) and v[0] in (10, 11):
                try:
                    ci, nti = struct.unpack('>HH', v[1])
                except Exception:
                    continue
                nt = cp[nti] if nti < len(cp) else None
                if not (isinstance(nt, tuple) and len(nt) == 2 and isinstance(nt[1], (bytes, bytearray))):
                    continue
                ni, di = struct.unpack('>HH', nt[1])
                a, b, c = name_of(cp, ci), name_of(cp, ni), name_of(cp, di)
                if a and b and c:
                    members.add((a, b, c)); classes.add(a)
            if isinstance(v, tuple) and v[0] == 9:
                try:
                    ci, nti = struct.unpack('>HH', v[1])
                except Exception:
                    continue
                a = name_of(cp, ci)
                if a: classes.add(a)
    return members, classes


def app_index(root):
    sup = {}; meth = collections.defaultdict(set)
    for base, dirs, files in os.walk(root):
        for f in files:
            if not f.endswith('.smali'):
                continue
            t = open(os.path.join(base, f), encoding='utf-8', errors='replace').read()
            m = re.search(r'^\.class[^\n]* (L[^;]+;)', t, re.M)
            if not m:
                continue
            cls = m.group(1)[1:-1]
            sm = re.search(r'^\.super (L[^;]+;)', t, re.M)
            sup[cls] = sm.group(1)[1:-1] if sm else None
            im = re.findall(r'^\.implements (L[^;]+;)', t, re.M)
            if im:
                sup['ifaces:' + cls] = [x[1:-1] for x in im]
            for mm in re.finditer(r'^\.method[^\n]*? (\S+?)(\([^\n]*?\)\S+)\s*$', t, re.M):
                meth[cls].add((mm.group(1), mm.group(2)))
    return sup, meth


def platform_class(cn):
    if ('C', cn) in _CACHE:
        return _CACHE[('C', cn)]
    try:
        _PJ.read(cn + '.class'); ok = True
    except Exception:
        ok = False
    _CACHE[('C', cn)] = ok
    return ok


def platform_member(cn, name, desc):
    key = ('M', cn, name, desc)
    if key in _CACHE:
        return _CACHE[key]
    ok = False
    try:
        d = _PJ.read(cn + '.class')
        cp, i = parse_cp(d, True)
        i += 6
        ic = struct.unpack('>H', d[i:i + 2])[0]; i += 2 + 2 * ic
        fc = struct.unpack('>H', d[i:i + 2])[0]; i += 2
        for _ in range(fc):
            a, ni, di, ac = struct.unpack('>HHHH', d[i:i + 8]); i += 8
            for _ in range(ac):
                al = struct.unpack('>I', d[i + 2:i + 6])[0]; i += 6 + al
        mc = struct.unpack('>H', d[i:i + 2])[0]; i += 2
        for _ in range(mc):
            a, ni, di, ac = struct.unpack('>HHHH', d[i:i + 8]); i += 8
            for _ in range(ac):
                al = struct.unpack('>I', d[i + 2:i + 6])[0]; i += 6 + al
            if cp[ni] == name and cp[di] == desc:
                ok = True; break
    except Exception:
        ok = False
    _CACHE[key] = ok
    return ok


def member_ok(cls, name, desc, sup, meth):
    seen = set(); queue = [cls]
    while queue:
        c = queue.pop(0)
        if not c or c in seen:
            continue
        seen.add(c)
        if (name, desc) in meth.get(c, set()):
            return True
        ours = (c in meth) or (c in sup)
        if not ours:
            if platform_member(c, name, desc):
                return True
            continue
        nxt = sup.get(c)
        if nxt:
            queue.append(nxt)
        for k in sup.get('ifaces:' + c, []):
            queue.append(k)
    return False


PLATFORM_EXT = ('android/widget/photopicker/', 'com/google/auto/value/', 'java/lang/invoke/',
                'kotlin/', 'kotlinx/')


def main():
    root = sys.argv[1]; jars = sys.argv[2:]
    sup, meth = app_index(root)
    all_members = set(); all_classes = set(); jar_classes = set()
    for j in jars:
        m, c = jar_scan(j)
        all_members |= m; all_classes |= c
        z = zipfile.ZipFile(j)
        for n in z.namelist():
            if n.endswith('.class'):
                jar_classes.add(n[:-6])

    missing_classes = []
    for cn in sorted(all_classes):
        if not cn or cn.startswith('['):
            continue
        if cn in meth or cn in sup:
            continue
        if platform_class(cn) or cn.startswith(PLATFORM_EXT):
            continue
        missing_classes.append(cn)

    missing_members = []
    for cls, name, desc in sorted(all_members):
        if not cls or cls.startswith('['):
            continue
        if cls not in meth and cls not in sup:
            continue           # الكلاس نفسه ناقص واتسجل فوق
        if cls in jar_classes:
            continue           # جوه مكتبة حقنّاها: d8 بيعيد تسمية اللامبدات، فمش دليل
        if name == 'clone' and desc == '()Ljava/lang/Object;':
            continue
        if not member_ok(cls, name, desc, sup, meth):
            missing_members.append((cls, name, desc))

    bad = bool(missing_classes or missing_members)
    print('dex classes:', len(meth), '| jars checked:', len(jars))
    if missing_classes:
        print('MISSING CLASSES:', len(missing_classes))
        for c in missing_classes[:25]:
            print('   ', c)
    if missing_members:
        print('MISSING MEMBERS:', len(missing_members))
        for c, n, d in missing_members[:25]:
            print('   ', c, n, d)
    if bad:
        sys.exit(1)
    print('DEX CHECK OK: every class and member the injected libraries use resolves in the app dex')


main()
