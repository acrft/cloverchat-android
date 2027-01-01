.class public Lcom/cloverchat/app/LoginNative;
.super Landroid/app/Activity;
.source "LoginNative.java"


# static fields
.field private static final EXEC:Ljava/util/concurrent/Executor;

.field private static final TAG:Ljava/lang/String; = "CloverChat"

.field private static final WEB_CLIENT_ID:Ljava/lang/String; = "165465387126-91h9f02vu1fmptvod37070efemic17e9.apps.googleusercontent.com"


# instance fields
.field private busy:Landroid/widget/ProgressBar;

.field private status:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 138
    new-instance v0, Lcom/cloverchat/app/LoginNative$1;

    invoke-direct {v0}, Lcom/cloverchat/app/LoginNative$1;-><init>()V

    sput-object v0, Lcom/cloverchat/app/LoginNative;->EXEC:Ljava/util/concurrent/Executor;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cloverchat/app/LoginNative;Ljava/lang/String;)V
    .locals 0

    .line 143
    invoke-direct {p0, p1}, Lcom/cloverchat/app/LoginNative;->startProvider(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1(Landroidx/credentials/GetCredentialResponse;)Ljava/lang/String;
    .locals 0

    .line 195
    invoke-static {p0}, Lcom/cloverchat/app/LoginNative;->googleIdToken(Landroidx/credentials/GetCredentialResponse;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2(Lcom/cloverchat/app/LoginNative;Z)V
    .locals 0

    .line 210
    invoke-direct {p0, p1}, Lcom/cloverchat/app/LoginNative;->setBusy(Z)V

    return-void
.end method

.method static synthetic access$3(Lcom/cloverchat/app/LoginNative;Ljava/lang/String;)V
    .locals 0

    .line 214
    invoke-direct {p0, p1}, Lcom/cloverchat/app/LoginNative;->setStatus(Ljava/lang/String;)V

    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 219
    invoke-virtual {p0}, Lcom/cloverchat/app/LoginNative;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private static googleIdToken(Landroidx/credentials/GetCredentialResponse;)Ljava/lang/String;
    .locals 2

    .line 197
    :try_start_0
    invoke-virtual {p0}, Landroidx/credentials/GetCredentialResponse;->getCredential()Landroidx/credentials/Credential;

    move-result-object p0

    .line 198
    instance-of v0, p0, Landroidx/credentials/CustomCredential;

    if-eqz v0, :cond_0

    .line 199
    check-cast p0, Landroidx/credentials/CustomCredential;

    const-string v0, "com.google.android.libraries.identity.googleid.TYPE_GOOGLE_ID_TOKEN_CREDENTIAL"

    .line 200
    invoke-virtual {p0}, Landroidx/credentials/CustomCredential;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 201
    invoke-virtual {p0}, Landroidx/credentials/CustomCredential;->getData()Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/libraries/identity/googleid/GoogleIdTokenCredential;->createFrom(Landroid/os/Bundle;)Lcom/google/android/libraries/identity/googleid/GoogleIdTokenCredential;

    move-result-object p0

    invoke-virtual {p0}, Lcom/google/android/libraries/identity/googleid/GoogleIdTokenCredential;->getIdToken()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    .line 205
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loginnative: token parse failed "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "CloverChat"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private providerButton(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 97
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 98
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 99
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x12

    .line 100
    invoke-direct {p0, v2}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v3

    const/16 v4, 0xf

    invoke-direct {p0, v4}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 101
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 102
    invoke-virtual {v2, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 p2, 0x1a

    .line 103
    invoke-direct {p0, p2}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v2, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 104
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 105
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {p2, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0xe

    .line 106
    invoke-direct {p0, v2}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v2

    iput v2, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 107
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 110
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41800000    # 16.0f

    .line 112
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    .line 113
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 114
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, v3, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 115
    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p4, :cond_0

    .line 118
    invoke-virtual {p0}, Lcom/cloverchat/app/LoginNative;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string p2, "drawable"

    invoke-virtual {p0}, Lcom/cloverchat/app/LoginNative;->getPackageName()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p4, p2, p3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_0

    .line 120
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 121
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 122
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p3, 0x18

    invoke-direct {p0, p3}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result p4

    invoke-direct {p0, p3}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result p3

    invoke-direct {p1, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    :cond_0
    new-instance p1, Lcom/cloverchat/app/LoginNative$2;

    invoke-direct {p1, p0, p5}, Lcom/cloverchat/app/LoginNative$2;-><init>(Lcom/cloverchat/app/LoginNative;Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private setBusy(Z)V
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/cloverchat/app/LoginNative;->busy:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private setStatus(Ljava/lang/String;)V
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/cloverchat/app/LoginNative;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private startGoogle()V
    .locals 7

    const/4 v0, 0x1

    .line 155
    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginNative;->setBusy(Z)V

    const-string v0, "\u062c\u0627\u0631\u064a \u0641\u062a\u062d \u0646\u0627\u0641\u0630\u0629 \u0627\u062e\u062a\u064a\u0627\u0631 \u062d\u0633\u0627\u0628 \u062c\u0648\u062c\u0644\u2026"

    .line 156
    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginNative;->setStatus(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 158
    :try_start_0
    invoke-static {p0}, Landroidx/credentials/CredentialManager$-CC;->create(Landroid/content/Context;)Landroidx/credentials/CredentialManager;

    move-result-object v1

    .line 159
    new-instance v2, Lcom/google/android/libraries/identity/googleid/GetGoogleIdOption$Builder;

    invoke-direct {v2}, Lcom/google/android/libraries/identity/googleid/GetGoogleIdOption$Builder;-><init>()V

    .line 160
    invoke-virtual {v2, v0}, Lcom/google/android/libraries/identity/googleid/GetGoogleIdOption$Builder;->setFilterByAuthorizedAccounts(Z)Lcom/google/android/libraries/identity/googleid/GetGoogleIdOption$Builder;

    move-result-object v2

    const-string v3, "165465387126-91h9f02vu1fmptvod37070efemic17e9.apps.googleusercontent.com"

    .line 161
    invoke-virtual {v2, v3}, Lcom/google/android/libraries/identity/googleid/GetGoogleIdOption$Builder;->setServerClientId(Ljava/lang/String;)Lcom/google/android/libraries/identity/googleid/GetGoogleIdOption$Builder;

    move-result-object v2

    .line 162
    invoke-virtual {v2, v0}, Lcom/google/android/libraries/identity/googleid/GetGoogleIdOption$Builder;->setAutoSelectEnabled(Z)Lcom/google/android/libraries/identity/googleid/GetGoogleIdOption$Builder;

    move-result-object v2

    .line 163
    invoke-virtual {v2}, Lcom/google/android/libraries/identity/googleid/GetGoogleIdOption$Builder;->build()Lcom/google/android/libraries/identity/googleid/GetGoogleIdOption;

    move-result-object v2

    .line 164
    new-instance v3, Landroidx/credentials/GetCredentialRequest$Builder;

    invoke-direct {v3}, Landroidx/credentials/GetCredentialRequest$Builder;-><init>()V

    .line 165
    invoke-virtual {v3, v2}, Landroidx/credentials/GetCredentialRequest$Builder;->addCredentialOption(Landroidx/credentials/CredentialOption;)Landroidx/credentials/GetCredentialRequest$Builder;

    move-result-object v2

    .line 166
    invoke-virtual {v2}, Landroidx/credentials/GetCredentialRequest$Builder;->build()Landroidx/credentials/GetCredentialRequest;

    move-result-object v3

    const/4 v4, 0x0

    .line 167
    sget-object v5, Lcom/cloverchat/app/LoginNative;->EXEC:Ljava/util/concurrent/Executor;

    .line 168
    new-instance v6, Lcom/cloverchat/app/LoginNative$3;

    invoke-direct {v6, p0}, Lcom/cloverchat/app/LoginNative$3;-><init>(Lcom/cloverchat/app/LoginNative;)V

    move-object v2, p0

    .line 167
    invoke-interface/range {v1 .. v6}, Landroidx/credentials/CredentialManager;->getCredentialAsync(Landroid/content/Context;Landroidx/credentials/GetCredentialRequest;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroidx/credentials/CredentialManagerCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 189
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "loginnative: google throwable="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "CloverChat"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginNative;->setBusy(Z)V

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u062a\u0639\u0630\u0631 \u062a\u0633\u062c\u064a\u0644 \u0627\u0644\u062f\u062e\u0648\u0644 \u0628\u062c\u0648\u062c\u0644: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginNative;->setStatus(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private startProvider(Ljava/lang/String;)V
    .locals 2

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "loginnative: provider="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CloverChat"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "Google"

    .line 145
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 146
    invoke-direct {p0}, Lcom/cloverchat/app/LoginNative;->startGoogle()V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 149
    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginNative;->setBusy(Z)V

    .line 150
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0628\u0646\u062c\u0647\u0632 \u0627\u0644\u062f\u062e\u0648\u0644 \u0628\u0627\u0633\u062a\u062e\u062f\u0627\u0645 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u2026"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/cloverchat/app/LoginNative;->setStatus(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 15

    move-object v6, p0

    .line 39
    invoke-super/range {p0 .. p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 40
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 41
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 42
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setLayoutDirection(I)V

    const v9, -0xf2e0e6

    .line 43
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/16 v0, 0x16

    .line 44
    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v1

    const/16 v10, 0x1c

    invoke-direct {p0, v10}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v2

    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v3

    const/16 v4, 0x18

    invoke-direct {p0, v4}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v4

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 46
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\u2618 CloverChat"

    .line 47
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0xc62676

    .line 48
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41e00000    # 28.0f

    .line 49
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v11, 0x11

    .line 50
    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 51
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 53
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0627\u0644\u062f\u062e\u0648\u0644 \u0644\u0644\u062a\u0637\u0628\u064a\u0642"

    .line 54
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v12, -0x170a12

    .line 55
    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41c00000    # 24.0f

    .line 56
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 57
    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v2, 0xe

    .line 58
    invoke-direct {p0, v2}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v2

    const/4 v3, 0x6

    invoke-direct {p0, v3}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v3

    const/4 v13, 0x0

    invoke-virtual {v1, v13, v2, v13, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 59
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 61
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0627\u062e\u062a\u0627\u0631 \u0637\u0631\u064a\u0642\u0629 \u0627\u0644\u062f\u062e\u0648\u0644. \u0646\u0641\u0633 \u0627\u0644\u062d\u0633\u0627\u0628 \u0648\u0646\u0641\u0633 \u0627\u0644\u0645\u062d\u0627\u062f\u062b\u0627\u062a \u0645\u0647\u0645\u0627 \u062f\u062e\u0644\u062a \u0628\u0623\u064a \u0637\u0631\u064a\u0642\u0629."

    .line 62
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0x563c4a

    .line 63
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41600000    # 14.0f

    .line 64
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 65
    invoke-virtual {v1, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 66
    invoke-direct {p0, v0}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v0

    invoke-virtual {v1, v13, v13, v13, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 67
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u0645\u062a\u0627\u0628\u0639\u0629 \u0628\u0627\u0633\u062a\u062e\u062f\u0627\u0645 Google"

    const/4 v2, -0x1

    const v3, -0xe5e5e6

    const-string v4, "googleg_standard_color_18"

    const-string v5, "google"

    move-object v0, p0

    .line 69
    invoke-direct/range {v0 .. v5}, Lcom/cloverchat/app/LoginNative;->providerButton(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u0645\u062a\u0627\u0628\u0639\u0629 \u0628\u0627\u0633\u062a\u062e\u062f\u0627\u0645 GitHub"

    const v2, -0xe9e4de

    const/4 v3, -0x1

    const/4 v4, 0x0

    const-string v5, "github"

    move-object v0, p0

    .line 70
    invoke-direct/range {v0 .. v5}, Lcom/cloverchat/app/LoginNative;->providerButton(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u0645\u062a\u0627\u0628\u0639\u0629 \u0628\u0627\u0633\u062a\u062e\u062f\u0627\u0645 Telegram"

    const v2, -0xdd6127

    const-string v5, "telegram"

    move-object v0, p0

    .line 71
    invoke-direct/range {v0 .. v5}, Lcom/cloverchat/app/LoginNative;->providerButton(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 73
    new-instance v0, Landroid/widget/ProgressBar;

    invoke-direct {v0, p0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/cloverchat/app/LoginNative;->busy:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    .line 74
    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 75
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v10}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v1

    invoke-direct {p0, v10}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 76
    iput v8, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v1, 0x12

    .line 77
    invoke-direct {p0, v1}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 78
    iget-object v1, v6, Lcom/cloverchat/app/LoginNative;->busy:Landroid/widget/ProgressBar;

    invoke-virtual {v7, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/cloverchat/app/LoginNative;->status:Landroid/widget/TextView;

    .line 81
    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 82
    iget-object v0, v6, Lcom/cloverchat/app/LoginNative;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 83
    iget-object v0, v6, Lcom/cloverchat/app/LoginNative;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setGravity(I)V

    .line 84
    iget-object v0, v6, Lcom/cloverchat/app/LoginNative;->status:Landroid/widget/TextView;

    const/16 v1, 0xc

    invoke-direct {p0, v1}, Lcom/cloverchat/app/LoginNative;->dp(I)I

    move-result v1

    invoke-virtual {v0, v13, v1, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 85
    iget-object v0, v6, Lcom/cloverchat/app/LoginNative;->status:Landroid/widget/TextView;

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 87
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 88
    invoke-virtual {v0, v9}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 89
    invoke-virtual {v0, v8}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 90
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 91
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v0, v1}, Lcom/cloverchat/app/LoginNative;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    invoke-virtual {p0}, Lcom/cloverchat/app/LoginNative;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v9}, Landroid/view/View;->setBackgroundColor(I)V

    const-string v0, "CloverChat"

    const-string v1, "loginnative: shown"

    .line 93
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
