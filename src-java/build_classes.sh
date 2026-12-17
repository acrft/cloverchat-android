#!/bin/bash
set -e
S=/tmp/jsrc/stub/com/alamchat/app
mkdir -p "$S" /tmp/jout/stub /tmp/jout/cls /tmp/jout/dex
cat > "$S/ImgCache.java" <<'EOF'
package com.alamchat.app;
import android.content.Context;
import android.graphics.Bitmap;
public final class ImgCache {
    public static final ImgCache INSTANCE = null;
    public Bitmap get(Context c, String url) { return null; }
}
EOF
cat > "$S/Avatars.java" <<'EOF'
package com.alamchat.app;
import android.content.Context;
import android.graphics.Bitmap;
public final class Avatars {
    public static final Avatars INSTANCE = null;
    public Bitmap circle(Bitmap b) { return null; }
    public Bitmap build(Context c, String url, String name) { return null; }
}
EOF
cat > "$S/Users.java" <<'EOF'
package com.alamchat.app;
import org.json.JSONObject;
public final class Users {
    public static final Users INSTANCE = null;
    public JSONObject cached(String uid) { return null; }
    public JSONObject fetch(String uid, String token) { return null; }
    public void put(String uid, JSONObject o) { }
}
EOF
cat > "$S/Cache.java" <<'EOF'
package com.alamchat.app;
import android.content.Context;
import org.json.JSONObject;
import java.util.Map;
public final class Cache {
    public static final Cache INSTANCE = null;
    public Map<String, JSONObject> loadProfiles(Context c, String uid) { return null; }
}
EOF
cat > "$S/Store.java" <<'EOF'
package com.alamchat.app;
import android.content.Context;
public final class Store {
    public static final Companion Companion = null;
    public String getUid() { return null; }
    public String token() { return null; }
    public static final class Companion {
        public Store get(Context c) { return null; }
    }
}
EOF
rm -f "$S/Api.java"
D8=/tmp/apk/bt/android-14/lib/d8.jar
AJAR=/tmp/apk/p34/android-34/android.jar
cd /tmp/jsrc
echo "--- stubs ---"
java -jar /tmp/ecj.jar -source 1.8 -target 1.8 -nowarn -cp "$AJAR" -d /tmp/jout/stub \
  "$S/R.java" "$S/Updater.java" "$S/ImgCache.java" "$S/Avatars.java" "$S/Users.java" "$S/Cache.java" "$S/Store.java" 2>&1 | tail -5
echo "--- real ---"
java -jar /tmp/ecj.jar -source 1.8 -target 1.8 -nowarn -cp "$AJAR:/tmp/jout/stub" -d /tmp/jout/cls \
  UpdateRow.java NotifIcon.java 2>&1 | tail -10
ls /tmp/jout/cls/com/alamchat/app/
echo "--- d8 ---"
java -cp "$D8" com.android.tools.r8.D8 --min-api 21 --release --lib "$AJAR" --classpath /tmp/jout/stub \
  --output /tmp/jout/dex /tmp/jout/cls/com/alamchat/app/*.class 2>&1 | tail -5
ls -la /tmp/jout/dex
