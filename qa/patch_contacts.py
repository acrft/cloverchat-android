import re
p='/tmp/apk/src/smali/com/alamchat/app/ContactsActivity.smali'
s=open(p,encoding='utf-8').read()

# 1) السطر: اسم الحساب + اسم جهة الاتصال بين قوسين لو موجود
needle = "    move-result-object v7\n\n    .line 183\n    move-object v8, v7"
inject = """    move-result-object v7

    invoke-static {p0, v7, v0}, Lcom/alamchat/app/LocalName;->row(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    .line 183
    move-object v8, v7"""
if 'LocalName;->row' not in s:
    assert needle in s, 'render anchor not found'
    s = s.replace(needle, inject, 1)

# 2) طلب الإذن لما الشاشة تفتح
if 'LocalName;->ask' not in s:
    key = 'onCreate(Landroid/os/Bundle;)V'
    k = s.index(key)
    start = s.rindex('.method', 0, k)
    end = s.index('.end method', k)
    body = s[start:end]
    j = body.rindex('return-void')
    body = body[:j] + '    invoke-static {p0}, Lcom/alamchat/app/LocalName;->ask(Landroid/content/Context;)V\n\n    ' + body[j:]
    s = s[:start] + body + s[end:]

open(p,'w',encoding='utf-8').write(s)
print('contacts row patched:', s.count('LocalName;->row'), 'line hook,', s.count('LocalName;->ask'), 'ask hook')
