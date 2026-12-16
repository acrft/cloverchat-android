import sys
p='/tmp/apk/src/smali/androidx/core/view/ViewCompat.smali'
s=open(p,encoding='utf-8').read()
if 'saveAttributeDataForStyleable' in s:
    print('ViewCompat: already has saveAttributeDataForStyleable'); sys.exit(0)
if not s.rstrip().endswith('.end method'):
    print('VIEWCOMPAT GUARD FAILED: file does not end with a method'); sys.exit(1)
s=s.rstrip('\n')+'''

# نسخة core الأحدث: CameraX بينده عليها في PreviewView ومش موجودة في core اللي في التطبيق
.method public static saveAttributeDataForStyleable(Landroid/view/View;Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;II)V
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :done

    invoke-virtual/range {p0 .. p6}, Landroid/view/View;->saveAttributeDataForStyleable(Landroid/content/Context;[ILandroid/util/AttributeSet;Landroid/content/res/TypedArray;II)V

    :done
    return-void
.end method
'''
open(p,'w',encoding='utf-8').write(s)
print('ViewCompat: added saveAttributeDataForStyleable')
