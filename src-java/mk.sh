#!/bin/bash
set -e
mkdir -p /tmp/jsrc/stub/com/alamchat/app /tmp/jout/stub /tmp/jout/cls
cat > /tmp/jsrc/stub/com/alamchat/app/R.java <<'EOF'
package com.alamchat.app;
public final class R {
    public static final class id {
        public static final int updVer = 0x7f05008d;
        public static final int updStatus = 0x7f05008e;
        public static final int updCheck = 0x7f05008f;
    }
}
EOF
cat > /tmp/jsrc/stub/com/alamchat/app/Updater.java <<'EOF'
package com.alamchat.app;
public final class Updater {
    public static void install(android.app.Activity a, String tag) { }
}
EOF
cd /tmp/jsrc
echo "--- compile stubs ---"
java -jar /tmp/ecj.jar -source 1.8 -target 1.8 -nowarn -cp /tmp/apk/p34/android-34/android.jar -d /tmp/jout/stub stub/com/alamchat/app/R.java stub/com/alamchat/app/Updater.java 2>&1 | tail -3
echo "--- compile UpdateRow ---"
java -jar /tmp/ecj.jar -source 1.8 -target 1.8 -nowarn -cp /tmp/apk/p34/android-34/android.jar:/tmp/jout/stub -d /tmp/jout/cls UpdateRow.java 2>&1 | tail -8
ls -la /tmp/jout/cls/com/alamchat/app/ 2>&1
