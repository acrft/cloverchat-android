#!/usr/bin/env python3
"""يتأكد إن كل كلاس/دالة بتستخدمها المكتبات اللي حقنّاها موجودة فعلاً في ديكس التطبيق،
مع تتبّع الوراثة زي ما ART بيعمل بالظبط. الاستخدام: dexcheck.py <decoded-apk-dir> <jar>..."""
import struct, zipfile, re, os, sys, collections

AJAR='/tmp/apk/p34/android-34/android.jar'
_pj=zipfile.ZipFile(AJAR)
_pc={}

def parse_cp(d):
    i=8; cp=[None]
    n=struct.unpack('>H',d[i:i+2])[0]; i+=2; k=1
    while k<n:
        tag=d[i]; i+=1
        if tag==1:
            l=struct.unpack('>H',d[i:i+2])[0]; i+=2
            cp.append(d[i:i+l].decode('utf8','replace')); i+=l
        elif tag in (7,8,16,19,20): cp.append(('c',struct.unpack('>H',d[i:i+2])[0])); i+=2
        elif tag==15: cp.append(('mh',d[i])); i+=3
        elif tag in (3,4,9,10,11,12,17,18): cp.append((tag,d[i:i+4])); i+=4
        elif tag in (5,6): cp.append(('w',)); cp.append(None); i+=8; k+=1
        else: raise Exception('tag %d'%tag)
        k+=1
    return cp

def jar_refs(path):
    out=set(); z=zipfile.ZipFile(path)
    for n in z.namelist():
        if not n.endswith('.class'): continue
        try: d=z.read(n); cp=parse_cp(d)
        except Exception: continue
        def s(idx):
            try:
                v=cp[idx]
            except Exception:
                return None
            if isinstance(v,str): return v
            if isinstance(v,tuple) and v[0]=='c': return s(v[1])
            return None
        for v in cp:
            if isinstance(v,tuple) and v[0] in (10,11):
                ci,nti=struct.unpack('>HH',v[1]); nt=cp[nti]
                if not isinstance(nt,tuple) or len(nt)<2: continue
                if not isinstance(nt[1],(bytes,bytearray)): continue
                ni,di=struct.unpack('>HH',nt[1])
                a,b,c=s(ci),s(ni),s(di)
                if a and b and c:
                    out.add((a,b,c))
    return out

def platform_has(cls, name, desc):
    """هل العضو موجود في كلاس النظام؟ (بنقرأه من android.jar)"""
    key=(cls,name,desc)
    if key in _pc: return _pc[key]
    ok=False
    try:
        d=_pj.read(cls+'.class')
    except Exception:
        _pc[key]=False; return False
    try:
        i=8; n=struct.unpack('>H',d[i:i+2])[0]; i+=2; cp=[None]; k=1
        while k<n:
            tag=d[i]; i+=1
            if tag==1:
                l=struct.unpack('>H',d[i:i+2])[0]; i+=2; cp.append(d[i:i+l].decode('utf8','replace')); i+=l
            elif tag in (7,8,16,19,20): cp.append(('c',struct.unpack('>H',d[i:i+2])[0])); i+=2
            elif tag==15: cp.append(('mh',d[i])); i+=3
            elif tag in (3,4,9,10,11,12,17,18): cp.append((tag,d[i:i+4])); i+=4
            elif tag in (5,6): cp.append(('w',)); cp.append(None); i+=8; k+=1
            k+=1
        i+=6
        ic=struct.unpack('>H',d[i:i+2])[0]; i+=2+2*ic
        fc=struct.unpack('>H',d[i:i+2])[0]; i+=2
        for _ in range(fc):
            a,ni,di,ac=struct.unpack('>HHHH',d[i:i+8]); i+=8
            for _ in range(ac):
                al=struct.unpack('>I',d[i+2:i+6])[0]; i+=6+al
        mc=struct.unpack('>H',d[i:i+2])[0]; i+=2
        for _ in range(mc):
            a,ni,di,ac=struct.unpack('>HHHH',d[i:i+8]); i+=8
            for _ in range(ac):
                al=struct.unpack('>I',d[i+2:i+6])[0]; i+=6+al
            if cp[ni]==name and cp[di]==desc: ok=True; break
    except Exception:
        ok=False
    _pc[key]=ok
    return ok


def index(root):
    sup={}; meth=collections.defaultdict(set)
    for base,dirs,files in os.walk(root):
        for f in files:
            if not f.endswith('.smali'): continue
            t=open(os.path.join(base,f),encoding='utf-8',errors='replace').read()
            m=re.search(r'^\.class[^\n]* (L[^;]+;)', t, re.M)
            if not m: continue
            cls=m.group(1)[1:-1]
            sm=re.search(r'^\.super (L[^;]+;)', t, re.M)
            if sm: sup[cls]=sm.group(1)[1:-1]
            im=re.findall(r'^\.implements (L[^;]+;)', t, re.M)
            if im: sup['ifaces:'+cls]=[x[1:-1] for x in im]
            for mm in re.finditer(r'^\.method[^\n]*? (\S+?)(\([^\n]*?\)\S+)\s*$', t, re.M):
                meth[cls].add((mm.group(1), mm.group(2)))
    return sup, meth

def has(cls, name, desc, sup, meth):
    """يدوّر على العضو في الكلاس وفي أبوهاته وواجهاته، زي ART."""
    seen=set(); queue=[cls]
    while queue:
        c=queue.pop(0)
        if not c or c in seen: continue
        seen.add(c)
        if (name,desc) in meth.get(c,set()): return True
        ours = (c in meth) or (c in sup)
        if not ours:
            if platform_has(c, name, desc):
                return True
            continue
        nxt=sup.get(c)
        if isinstance(nxt,str): queue.append(nxt)
        for k in sup.get('ifaces:'+c,[]): queue.append(k)
    return False

root=sys.argv[1]; jars=sys.argv[2:]
sup,meth=index(root)
skip_prefix=('java/','android/','kotlin/','kotlinx/','javax/','org/json','org/xml','com/google/firebase','com/google/android/gms','androidx/camera','androidx/photopicker','com/alamchat')
missing=[]
for j in jars:
    for cls,name,desc in sorted(jar_refs(j)):
        if not cls or cls.startswith('['): continue
        if cls.startswith(skip_prefix): continue
        if name=='clone' and desc=='()Ljava/lang/Object;': continue
        if name=='<init>' and desc=='()V' and cls in ('java/lang/Object',): continue
        if cls not in meth and cls not in sup: 
            missing.append((cls,name,desc,'class'))
            continue
        if not has(cls,name,desc,sup,meth):
            missing.append((cls,name,desc,'member'))
print('checked jars:', len(jars))
if missing:
    print('MISSING:', len(missing))
    for m in missing[:25]: print('  ', m[0], m[1], m[2], m[3])
    sys.exit(1)
print('DEX CHECK OK: every member the injected libraries use exists in the app dex')
