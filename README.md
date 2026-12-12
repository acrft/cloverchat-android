# CloverChat / كلوفر شات

<p align="right" dir="rtl">
تطبيق شات للأندرويد. الكود هنا مفتوح، والنسخ الجاهزة للتركيب (APK) موجودة في صفحة <b>Releases</b> مش جوه المستودع.
<br>
آخر نسخة: من صفحة Releases. حمّل الـAPK وثبّته، والتطبيق بيحدّث نفسه من نفس الصفحة.
<br>
<b>البناء:</b> <code>bash build.sh</code> — بيفك الشجرة من <code>app/</code> ويبني ويوقّع. المستودع مفيهوش أي مفتاح توقيع ولا كلمة سر، لازم تحط مفتاحك انت في متغيرات البيئة (شوف <code>BUILD.md</code>).
<br>
<b>بصمة SHA-1 للمفتاح الرسمي:</b> <code>4D:53:F9:F5:1E:48:92:3B:F9:AD:55:C2:39:68:49:77:57:48:1D:7D</code>
<br>
<b>المتطلبات:</b> Java 8+، apktool، Android build-tools (aapt2, d8, zipalign, apksigner).
</p>

CloverChat is an Android chat app. The source lives here; ready-to-install builds (APK) are on the **Releases** page, not in the repo.

- **Install:** download the APK from Releases. The app updates itself from the same page.
- **Build:** `bash build.sh` decodes the tree from `app/`, builds and signs it. No signing key or password is stored in this repo; supply your own through environment variables (see `BUILD.md`).
- **Signing certificate SHA-1:** `4D:53:F9:F5:1E:48:92:3B:F9:AD:55:C2:39:68:49:77:57:48:1D:7D`
- **Requirements:** Java 8+, apktool, Android build-tools (`aapt2`, `d8`, `zipalign`, `apksigner`).
- **Package:** `com.alamchat.app` — minSdk 21, targetSdk 34.
