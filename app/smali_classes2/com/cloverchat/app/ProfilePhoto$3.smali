.class Lcom/cloverchat/app/ProfilePhoto$3;
.super Ljava/lang/Object;
.source "ProfilePhoto.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/ProfilePhoto;->build()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/ProfilePhoto;

.field private final synthetic val$photo:Landroid/widget/ImageView;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/ProfilePhoto;Landroid/widget/ImageView;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/cloverchat/app/ProfilePhoto$3;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    iput-object p2, p0, Lcom/cloverchat/app/ProfilePhoto$3;->val$photo:Landroid/widget/ImageView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 135
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto$3;->val$photo:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 136
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto$3;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    invoke-static {v0}, Lcom/cloverchat/app/ProfilePhoto;->access$0(Lcom/cloverchat/app/ProfilePhoto;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "ic_person_line"

    const-string v2, "drawable"

    iget-object v3, p0, Lcom/cloverchat/app/ProfilePhoto$3;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    invoke-static {v3}, Lcom/cloverchat/app/ProfilePhoto;->access$0(Lcom/cloverchat/app/ProfilePhoto;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 138
    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto$3;->val$photo:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 139
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto$3;->val$photo:Landroid/widget/ImageView;

    const v1, -0xb399a0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 140
    iget-object v0, p0, Lcom/cloverchat/app/ProfilePhoto$3;->val$photo:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/cloverchat/app/ProfilePhoto$3;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    const/high16 v2, 0x42a00000    # 80.0f

    invoke-static {v1, v2}, Lcom/cloverchat/app/ProfilePhoto;->access$1(Lcom/cloverchat/app/ProfilePhoto;F)I

    move-result v1

    iget-object v3, p0, Lcom/cloverchat/app/ProfilePhoto$3;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    invoke-static {v3, v2}, Lcom/cloverchat/app/ProfilePhoto;->access$1(Lcom/cloverchat/app/ProfilePhoto;F)I

    move-result v3

    iget-object v4, p0, Lcom/cloverchat/app/ProfilePhoto$3;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    invoke-static {v4, v2}, Lcom/cloverchat/app/ProfilePhoto;->access$1(Lcom/cloverchat/app/ProfilePhoto;F)I

    move-result v4

    iget-object v5, p0, Lcom/cloverchat/app/ProfilePhoto$3;->this$0:Lcom/cloverchat/app/ProfilePhoto;

    invoke-static {v5, v2}, Lcom/cloverchat/app/ProfilePhoto;->access$1(Lcom/cloverchat/app/ProfilePhoto;F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/ImageView;->setPadding(IIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
