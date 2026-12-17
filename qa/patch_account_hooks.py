base='/tmp/apk/src/smali/com/alamchat/app/'

# 1) فتح التطبيق: الحساب يتوفّق مع حالة الدخول
p=base+'ChatsActivity.smali'; s=open(p,encoding='utf-8').read()
if 'CloverAccount;->sync' not in s:
    k=s.index('.method protected onCreate(Landroid/os/Bundle;)V')
    end=s.index('.end method', k)
    body=s[k:end]
    j=body.rindex('return-void')
    body=body[:j]+'    invoke-static {p0}, Lcom/alamchat/app/CloverAccount;->sync(Landroid/content/Context;)V\n\n    '+body[j:]
    s=s[:k]+body+s[end:]
open(p,'w',encoding='utf-8').write(s)
print('chats onCreate hook:', s.count('CloverAccount;->sync'))
