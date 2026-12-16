import sys
p='/tmp/apk/src/smali/androidx/lifecycle/MutableLiveData.smali'
s=open(p,encoding='utf-8').read()
if '<init>(Ljava/lang/Object;)V' in s:
    print('MutableLiveData: constructor already there'); sys.exit(0)
anchor='''.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Landroidx/lifecycle/LiveData;-><init>()V

    return-void
.end method
'''
if anchor not in s:
    print('LIVEDATA GUARD FAILED: the empty constructor changed shape'); sys.exit(1)
add=anchor+'''
# نسخة الكاميرا: CameraX 1.3.4 بتعمل MutableLiveData بقيمة ابتدائية
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Landroidx/lifecycle/LiveData;-><init>()V

    invoke-virtual {p0, p1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void
.end method
'''
open(p,'w',encoding='utf-8').write(s.replace(anchor, add, 1))
print('MutableLiveData: added the (Object) constructor')
