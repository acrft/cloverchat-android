import re
base='/tmp/apk/src/smali/com/alamchat/app/'

# ---------- 1) صف جهات الاتصال ----------
p=base+'ContactsActivity.smali'; s=open(p,encoding='utf-8').read()
needle = "    move-result-object v7\n\n    .line 183\n    move-object v8, v7"
inject = """    move-result-object v7

    invoke-static {p0, v7, v0}, Lcom/alamchat/app/LocalName;->row(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    .line 183
    move-object v8, v7"""
if 'LocalName;->row' not in s:
    assert needle in s, 'render anchor not found'
    s = s.replace(needle, inject, 1)
if 'LocalName;->banner' not in s:
    key='onCreate(Landroid/os/Bundle;)V'
    k=s.index(key); start=s.rindex('.method',0,k); end=s.index('.end method',k)
    body=s[start:end]; j=body.rindex('return-void')
    body=body[:j]+'    invoke-static {p0}, Lcom/alamchat/app/LocalName;->attach(Landroid/content/Context;)V\n\n    invoke-static {p0}, Lcom/alamchat/app/LocalName;->banner(Landroid/app/Activity;)V\n\n    '+body[j:]
    s=s[:start]+body+s[end:]
open(p,'w',encoding='utf-8').write(s)
print('contacts screen: row hook', s.count('LocalName;->row'), '| banner hook', s.count('LocalName;->banner'))

# ---------- 2) المزامنة: الأرقام اللي اتبعتت والـuids اللي رجعت ----------
p=base+'ContactsActivity$sync$1.smali'; s=open(p,encoding='utf-8').read()
if 'LocalName;->holdPhones' not in s:
    a='    :cond_3\n    new-instance v5, Lorg/json/JSONObject;'
    assert a in s, 'phones anchor not found'
    s=s.replace(a,'    :cond_3\n    invoke-static {v8}, Lcom/alamchat/app/LocalName;->holdPhones(Lorg/json/JSONArray;)V\n\n    new-instance v5, Lorg/json/JSONObject;',1)
if 'LocalName;->zipUids' not in s:
    b='    .line 134\n    :cond_8\n    new-instance v0, Ljava/util/ArrayList;'
    assert b in s, 'uids anchor not found'
    s=s.replace(b,'    invoke-static {v4}, Lcom/alamchat/app/LocalName;->zipUids(Ljava/util/Collection;)V\n\n    .line 134\n    :cond_8\n    new-instance v0, Ljava/util/ArrayList;',1)
open(p,'w',encoding='utf-8').write(s)
print('sync: holdPhones', s.count('holdPhones'), '| zipUids', s.count('zipUids'))
