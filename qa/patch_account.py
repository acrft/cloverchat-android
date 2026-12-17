p='/tmp/apk/src/AndroidManifest.xml'; s=open(p,encoding='utf-8').read()
perms = ['android.permission.AUTHENTICATE_ACCOUNTS','android.permission.MANAGE_ACCOUNTS','android.permission.GET_ACCOUNTS']
for perm in perms:
    if perm not in s:
        s = s.replace('</manifest>', '    <uses-permission android:name="%s"/>\n</manifest>' % perm)
if 'android.accounts.AccountAuthenticator' not in s:
    svc = ('\n        <service android:name="com.alamchat.app.CloverAuthService" android:exported="true">'
           '\n            <intent-filter>'
           '\n                <action android:name="android.accounts.AccountAuthenticator" />'
           '\n            </intent-filter>'
           '\n            <meta-data android:name="android.accounts.AccountAuthenticator" android:resource="@xml/authenticator" />'
           '\n        </service>')
    i = s.index('<application '); j = s.index('>', i) + 1
    s = s[:j] + svc + s[j:]
open(p,'w',encoding='utf-8').write(s)
print('manifest: perms', all(x in s for x in perms), '| service', 'AccountAuthenticator' in s)
