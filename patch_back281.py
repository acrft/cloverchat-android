base='/tmp/apk/src/smali/com/alamchat/app/'
p=base+'ProfileActivity.smali'; s=open(p,encoding='utf-8').read()

if '.method public onBackPressed()V' not in s:
    s = s.rstrip() + """

.method public onBackPressed()V
    .locals 1

    invoke-static {}, Lcom/alamchat/app/ProfilePhoto;->back()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method
"""
    open(p,'w',encoding='utf-8').write(s)
    print('onBackPressed added')
else:
    print('onBackPressed already there')
