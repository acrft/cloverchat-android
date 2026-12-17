import re, sys, os, zipfile, struct

apk = sys.argv[1]
smali_roots = sys.argv[2:]

def dex_defined_classes(data):
    if data[:4] != b'dex\n':
        return set()
    string_ids_size, string_ids_off = struct.unpack_from('<II', data, 56)
    type_ids_size, type_ids_off = struct.unpack_from('<II', data, 64)
    class_defs_size, class_defs_off = struct.unpack_from('<II', data, 96)
    out = set()
    for i in range(class_defs_size):
        class_idx = struct.unpack_from('<I', data, class_defs_off + i * 32)[0]
        if class_idx >= type_ids_size:
            continue
        str_idx = struct.unpack_from('<I', data, type_ids_off + class_idx * 4)[0]
        if str_idx >= string_ids_size:
            continue
        soff = struct.unpack_from('<I', data, string_ids_off + str_idx * 4)[0]
        p = soff
        # uleb128 utf16 length
        while p < len(data) and (data[p] & 0x80):
            p += 1
        p += 1
        end = data.find(b'\x00', p)
        out.add(data[p:end].decode('utf-8', 'replace'))
    return out

defined = set()
with zipfile.ZipFile(apk) as z:
    for n in z.namelist():
        if n.startswith('classes') and n.endswith('.dex'):
            defined |= dex_defined_classes(z.read(n))

refs = set()
for smali_root in smali_roots:
  for root, dirs, files in os.walk(smali_root):
    for f in files:
        if not f.endswith('.smali'):
            continue
        t = open(os.path.join(root, f), encoding='utf-8', errors='replace').read()
        for m in re.finditer(r'Lcom/alamchat/app/([A-Za-z0-9_$]+);', t):
            refs.add(m.group(1))

missing = [c for c in sorted(refs) if ('Lcom/alamchat/app/%s;' % c) not in defined]
if missing:
    print("REF GUARD FAILED: %d app classes referenced but NOT defined in the dex: %s" % (len(missing), ", ".join(missing[:12])))
    sys.exit(1)
print("REF GUARD OK: all %d com.alamchat.app classes referenced by the code are defined in the dex (%d classes defined)" % (len(refs), len(defined)))
