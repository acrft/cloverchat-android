#!/usr/bin/env python3
"""يفحص المانيفست المدموج داخل الـAPK ويتأكد إن كل حاجة الكاميرا محتاجاها موجودة.

الاستخدام: python3 manifest_check.py /path/app.apk
بيفشل (exit 1) لو خدمة CameraX أو الـmeta-data ناقصة، أو لو دخل مدخل تصحيح (DebugSheetActivity).
"""
import subprocess, sys, os

AAPT2 = "/tmp/apk/bt/android-14/aapt2"

def xmltree(apk):
    out = subprocess.run([AAPT2, "dump", "xmltree", "--file", "AndroidManifest.xml", apk],
                         capture_output=True, text=True)
    if out.returncode != 0:
        print("manifest_check: aapt2 failed:", out.stderr.strip()[:300])
        sys.exit(2)
    return out.stdout

def main(apk):
    tree = xmltree(apk)
    problems = []

    # الخدمة لازم تكون جوه <application> كـ E: service
    service_ok = False
    lines = tree.splitlines()
    for i, ln in enumerate(lines):
        if "E: service" in ln:
            block = "\n".join(lines[i:i + 4])
            if 'androidx.camera.core.impl.MetadataHolderService' in block:
                service_ok = True
                if 'android:enabled' in block and '=false' not in block.replace(' ', ''):
                    problems.append("MetadataHolderService must be android:enabled=\"false\"")
    if not service_ok:
        problems.append("MetadataHolderService is not declared (CameraX throws "
                        "NameNotFoundException on every device without it)")

    if 'androidx.camera.core.CameraXConfig.Provider' not in tree:
        problems.append("the CameraXConfig.Provider meta-data is missing")
    if 'com.alamchat.app.DebugSheetActivity' in tree:
        problems.append("a debug-only entry point leaked into the release manifest")

    for name, want in (("android.permission.CAMERA", True),
                       ("android.permission.READ_MEDIA_IMAGES", True),
                       ("android.permission.READ_EXTERNAL_STORAGE", True)):
        if want and name not in tree:
            problems.append("permission missing: " + name)

    if problems:
        print("MANIFEST CHECK FAILED in " + os.path.basename(apk))
        for p in problems:
            print("  - " + p)
        sys.exit(1)
    print("MANIFEST CHECK OK: CameraX service + provider meta-data + permissions, no debug entry ("
          + os.path.basename(apk) + ")")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print(__doc__)
        sys.exit(2)
    main(sys.argv[1])
