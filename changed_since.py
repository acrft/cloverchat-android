#!/usr/bin/env python3
"""List every class and method that changed between the last build he confirmed opening
and the build being shipped. Marks anything that can run before the first screen draws."""
import os, re, sys, glob

BASE = sys.argv[1] if len(sys.argv) > 1 else '/tmp/d179'
NEW = sys.argv[2] if len(sys.argv) > 2 else '/tmp/v186d'

# classes that can execute before / while the first screen draws
LAUNCH = {
    'LoginActivity', 'ChatsActivity', 'Nav', 'CrashReport', 'Store', 'Sessions',
    'Accounts', 'Foreground', 'KeepAliveService', 'NotifierService', 'Render',
    'Rows', 'ListState', 'ChatCache', 'EmptyState', 'Flow', 'ChatRows', 'Bidi',
    'Avatars', 'ImgCache', 'Diag', 'Updater', 'AccountTapGuard', 'AvatarGuard',
}

def methods(path):
    """name+sig -> body text"""
    try:
        txt = open(path, encoding='utf-8', errors='ignore').read()
    except OSError:
        return {}
    out = {}
    for m in re.finditer(r'^\.method[^\n]*\n(?:(?!^\.end method).)*?^\.end method$', txt, re.S | re.M):
        block = m.group(0)
        head = block.splitlines()[0]
        name = head.split()[-1]
        body = re.sub(r'\s+', ' ', block)
        out[name] = body
    return out

def smali_files(root):
    out = {}
    for d in ('smali', 'smali_classes2'):
        for f in glob.glob(os.path.join(root, d, '**', '*.smali'), recursive=True):
            out[os.path.relpath(f, root)] = f
    return out

base, new = smali_files(BASE), smali_files(NEW)
changed, added, removed = [], [], []
for rel in sorted(set(base) | set(new)):
    if rel not in base:
        added.append(rel)
        continue
    if rel not in new:
        removed.append(rel)
        continue
    bm, nm = methods(base[rel]), methods(new[rel])
    diff = [k for k in sorted(set(bm) | set(nm)) if bm.get(k) != nm.get(k)]
    if diff:
        changed.append((rel, diff))

def cls(rel):
    return os.path.basename(rel)[:-6]

lines = []
for rel in added:
    lines.append('NEW CLASS   %s' % cls(rel))
for rel in removed:
    lines.append('GONE CLASS  %s' % cls(rel))
for rel, ms in changed:
    for m in ms:
        short = m.split('(')[0]
        lines.append('METHOD      %s#%s' % (cls(rel), short))

launch = []
for rel in added:
    if cls(rel).split('$')[0] in LAUNCH:
        launch.append('%s (new class)' % cls(rel))
for rel, ms in changed:
    if cls(rel).split('$')[0] in LAUNCH:
        for m in ms:
            launch.append('%s#%s' % (cls(rel), m.split('(')[0]))

print('changed since %s: %d classes added, %d removed, %d with method changes'
      % (os.path.basename(BASE), len(added), len(removed), len(changed)))
for l in lines:
    print('  ' + l)
if launch:
    print('CAN RUN DURING LAUNCH (%d):' % len(launch))
    for l in launch:
        print('  ' + l)
else:
    print('CAN RUN DURING LAUNCH: none')
