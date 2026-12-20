.class public final synthetic Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;

.field public final synthetic f$1:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

.field public final synthetic f$2:Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$$ExternalSyntheticLambda0;->f$0:Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;

    iput-object p2, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$$ExternalSyntheticLambda0;->f$1:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    iput-object p3, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$$ExternalSyntheticLambda0;->f$2:Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$$ExternalSyntheticLambda0;->f$0:Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;

    iget-object v1, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$$ExternalSyntheticLambda0;->f$1:Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;

    iget-object v2, p0, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView$$ExternalSyntheticLambda0;->f$2:Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;

    invoke-static {v0, v1, v2}, Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;->$r8$lambda$DpsXI_61SoFM0VNllT4s17ZHCCo(Landroid/widget/photopicker/EmbeddedPhotoPickerProvider;Landroidx/photopicker/embedded/EmbeddedPhotoPickerView;Landroid/widget/photopicker/EmbeddedPhotoPickerFeatureInfo;)V

    return-void
.end method
