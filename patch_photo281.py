base='/tmp/apk/src/smali/com/alamchat/app/'

# ---------- 1) الصورة تتسجّل أول ما تختار، مش مستنية زرار الحفظ ----------
p=base+'ProfileActivity.smali'; s=open(p,encoding='utf-8').read()
if '.method public static final synthetic savePickedPhoto' not in s:
    s = s.rstrip() + """

.method public static final synthetic savePickedPhoto(Lcom/alamchat/app/ProfileActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/alamchat/app/ProfileActivity;->save()V

    return-void
.end method
"""
open(p,'w',encoding='utf-8').write(s)
print('save bridge added')

p=base+'ProfileActivity$onActivityResult$1$1.smali'; s=open(p,encoding='utf-8').read()
if 'savePickedPhoto' not in s:
    old = """    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void"""
    new = """    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    # الصورة تتسجّل على طول، مش مستنية زرار الحفظ
    iget-object v0, p0, Lcom/alamchat/app/ProfileActivity$onActivityResult$1$1;->this$0:Lcom/alamchat/app/ProfileActivity;

    invoke-static {v0}, Lcom/alamchat/app/ProfileActivity;->savePickedPhoto(Lcom/alamchat/app/ProfileActivity;)V

    return-void"""
    assert old in s, 'picker lambda anchor not found'
    s=s.replace(old,new,1)
open(p,'w',encoding='utf-8').write(s)
print('photo commits on pick:', s.count('savePickedPhoto'))
