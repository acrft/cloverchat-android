.class Lcom/cloverchat/app/VoiceUi$5;
.super Ljava/lang/Object;
.source "VoiceUi.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/VoiceUi;->wire()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/cloverchat/app/VoiceUi;


# direct methods
.method constructor <init>(Lcom/cloverchat/app/VoiceUi;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 4

    .line 137
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_d

    if-eq p1, v1, :cond_9

    const/4 v2, 0x2

    if-eq p1, v2, :cond_3

    const/4 p2, 0x3

    if-eq p1, p2, :cond_0

    return v0

    .line 170
    :cond_0
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$9(Lcom/cloverchat/app/VoiceUi;)Z

    move-result p1

    if-nez p1, :cond_1

    return v0

    .line 171
    :cond_1
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1, v0}, Lcom/cloverchat/app/VoiceUi;->access$7(Lcom/cloverchat/app/VoiceUi;Z)V

    .line 172
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$11(Lcom/cloverchat/app/VoiceUi;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v1

    .line 173
    :cond_2
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/cloverchat/app/VoiceUi;->access$18(Lcom/cloverchat/app/VoiceUi;Ljava/lang/String;)V

    return v1

    .line 146
    :cond_3
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$9(Lcom/cloverchat/app/VoiceUi;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$10(Lcom/cloverchat/app/VoiceUi;)Landroid/media/MediaRecorder;

    move-result-object p1

    if-nez p1, :cond_4

    goto :goto_0

    .line 147
    :cond_4
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$11(Lcom/cloverchat/app/VoiceUi;)Z

    move-result p1

    if-eqz p1, :cond_5

    return v1

    .line 148
    :cond_5
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget-object v2, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v2}, Lcom/cloverchat/app/VoiceUi;->access$12(Lcom/cloverchat/app/VoiceUi;)F

    move-result v2

    sub-float/2addr p1, v2

    .line 149
    iget-object v2, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {v2}, Lcom/cloverchat/app/VoiceUi;->access$13(Lcom/cloverchat/app/VoiceUi;)F

    move-result v2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    sub-float/2addr v2, p2

    .line 150
    iget-object p2, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    const/16 v3, 0x46

    invoke-static {p2, v3}, Lcom/cloverchat/app/VoiceUi;->access$14(Lcom/cloverchat/app/VoiceUi;I)I

    move-result p2

    int-to-float p2, p2

    cmpl-float p2, v2, p2

    if-lez p2, :cond_6

    .line 151
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1, v1}, Lcom/cloverchat/app/VoiceUi;->access$15(Lcom/cloverchat/app/VoiceUi;Z)V

    return v1

    .line 154
    :cond_6
    iget-object p2, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p2, v3}, Lcom/cloverchat/app/VoiceUi;->access$14(Lcom/cloverchat/app/VoiceUi;I)I

    move-result v2

    neg-int v2, v2

    int-to-float v2, v2

    cmpg-float p1, p1, v2

    if-gez p1, :cond_7

    const/4 v0, 0x1

    :cond_7
    invoke-static {p2, v0}, Lcom/cloverchat/app/VoiceUi;->access$16(Lcom/cloverchat/app/VoiceUi;Z)V

    return v1

    :cond_8
    :goto_0
    return v0

    .line 157
    :cond_9
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$9(Lcom/cloverchat/app/VoiceUi;)Z

    move-result p1

    if-nez p1, :cond_a

    return v0

    .line 158
    :cond_a
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1, v0}, Lcom/cloverchat/app/VoiceUi;->access$7(Lcom/cloverchat/app/VoiceUi;Z)V

    .line 159
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$11(Lcom/cloverchat/app/VoiceUi;)Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, "CloverChat"

    const-string p2, "recorder released while locked, still recording"

    .line 160
    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1

    .line 163
    :cond_b
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$17(Lcom/cloverchat/app/VoiceUi;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 164
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    const-string p2, "\u0627\u062a\u0644\u063a\u0649 \u0627\u0644\u062a\u0633\u062c\u064a\u0644"

    invoke-static {p1, p2}, Lcom/cloverchat/app/VoiceUi;->access$18(Lcom/cloverchat/app/VoiceUi;Ljava/lang/String;)V

    goto :goto_1

    .line 166
    :cond_c
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1, v1}, Lcom/cloverchat/app/VoiceUi;->access$19(Lcom/cloverchat/app/VoiceUi;Z)V

    :goto_1
    return v1

    .line 139
    :cond_d
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$1(Lcom/cloverchat/app/VoiceUi;)Z

    move-result p1

    if-eqz p1, :cond_e

    return v0

    .line 140
    :cond_e
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-static {p1, v2}, Lcom/cloverchat/app/VoiceUi;->access$4(Lcom/cloverchat/app/VoiceUi;F)V

    .line 141
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p2

    invoke-static {p1, p2}, Lcom/cloverchat/app/VoiceUi;->access$5(Lcom/cloverchat/app/VoiceUi;F)V

    .line 142
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1, v0}, Lcom/cloverchat/app/VoiceUi;->access$6(Lcom/cloverchat/app/VoiceUi;Z)V

    .line 143
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1, v1}, Lcom/cloverchat/app/VoiceUi;->access$7(Lcom/cloverchat/app/VoiceUi;Z)V

    .line 144
    iget-object p1, p0, Lcom/cloverchat/app/VoiceUi$5;->this$0:Lcom/cloverchat/app/VoiceUi;

    invoke-static {p1}, Lcom/cloverchat/app/VoiceUi;->access$8(Lcom/cloverchat/app/VoiceUi;)Z

    move-result p1

    return p1
.end method
