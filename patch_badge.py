base='/tmp/apk/src/smali/com/alamchat/app/'
p=base+'ProfileActivity.smali'; s=open(p,encoding='utf-8').read()

# 1) الشارة تفتح شيت الاختيارين، والصورة نفسها تفضل تفتح المشاهد
old_badge = """    .line 149
    invoke-direct {p0}, Lcom/alamchat/app/ProfileActivity;->pickPhoto()V"""
new_badge = """    .line 149
    invoke-static {p0}, Lcom/alamchat/app/BadgeMenu;->open(Landroid/app/Activity;)V"""
if 'BadgeMenu;->open' not in s:
    assert old_badge in s, 'badge lambda anchor not found'
    s = s.replace(old_badge, new_badge, 1)

# 2) رِبِل على الشارة عشان تبان زرار
if 'BadgeMenu;->decorate' not in s:
    a = """    sget p1, Lcom/alamchat/app/R$id;->changePhoto:I

    invoke-virtual {p0, p1}, Lcom/alamchat/app/ProfileActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1"""
    assert a in s, 'changePhoto anchor not found'
    i = s.index(a)
    j = s.index('invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V', i)
    j = j + len('invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V')
    s = s[:j] + '\n\n    invoke-static {p1}, Lcom/alamchat/app/BadgeMenu;->decorate(Landroid/view/View;)V' + s[j:]
open(p,'w',encoding='utf-8').write(s)
print('badge -> menu:', s.count('BadgeMenu;->open'), '| decorate:', s.count('BadgeMenu;->decorate'), '| viewer kept:', s.count('pickPhoto()V'))
