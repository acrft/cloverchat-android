.class public Lcom/cloverchat/app/AuthWeb;
.super Landroid/app/Activity;
.source "AuthWeb.java"


# static fields
.field private static final START:Ljava/lang/String; = "https://cloverchat.github.io/?app=1"

.field private static final TAG:Ljava/lang/String; = "CloverChat"


# instance fields
.field private web:Landroid/webkit/WebView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$0(Lcom/cloverchat/app/AuthWeb;Ljava/lang/String;)Z
    .locals 0

    .line 124
    invoke-direct {p0, p1}, Lcom/cloverchat/app/AuthWeb;->handle(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1(Lcom/cloverchat/app/AuthWeb;)V
    .locals 0

    .line 141
    invoke-direct {p0}, Lcom/cloverchat/app/AuthWeb;->showOffline()V

    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 121
    invoke-virtual {p0}, Lcom/cloverchat/app/AuthWeb;->getResources()Landroid/content/res/Resources;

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

.method private handle(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    const-string v1, "alamchat:"

    .line 126
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "com.cloverchat.app:"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const-string v0, "authweb: deep link back to app"

    const-string v1, "CloverChat"

    .line 127
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v2, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string p1, "android.intent.category.BROWSABLE"

    .line 130
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 131
    invoke-virtual {p0, v0}, Lcom/cloverchat/app/AuthWeb;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "authweb: open failed "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 135
    :goto_1
    invoke-virtual {p0}, Lcom/cloverchat/app/AuthWeb;->finish()V

    const/4 p1, 0x1

    return p1
.end method

.method private showOffline()V
    .locals 7

    const-string v0, "CloverChat"

    :try_start_0
    const-string v3, "<html dir=rtl><head><meta name=viewport content=\'width=device-width,initial-scale=1\'><style>body{background:#0d1f1a;color:#e8f5ee;font-family:sans-serif;text-align:center;padding:48px 24px}h2{font-size:22px}p{font-size:16px;color:#a9c3b6}a{display:inline-block;margin-top:28px;background:#39d98a;color:#06231a;text-decoration:none;padding:14px 28px;border-radius:24px;font-weight:bold}</style></head><body><h2>\u0645\u0641\u064a\u0634 \u0627\u062a\u0635\u0627\u0644 \u0628\u0627\u0644\u0625\u0646\u062a\u0631\u0646\u062a</h2><p>\u0627\u062a\u0623\u0643\u062f \u0645\u0646 \u0627\u0644\u0634\u0628\u0643\u0629 \u0648\u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a. \u062d\u0633\u0627\u0628\u0643 \u0648\u0645\u062d\u0627\u062f\u062b\u0627\u062a\u0643 \u0632\u064a \u0645\u0627 \u0647\u0645\u0627\u060c \u0645\u0641\u064a\u0634 \u062d\u0627\u062c\u0629 \u062a\u0639\u0645\u0644\u0647\u0627 \u063a\u064a\u0631 \u0625\u0646\u0643 \u062a\u062c\u0631\u0651\u0628 \u062a\u0627\u0646\u064a.</p><a href=\'https://cloverchat.github.io/?app=1\'>\u0625\u0639\u0627\u062f\u0629 \u0627\u0644\u0645\u062d\u0627\u0648\u0644\u0629</a></body></html>"

    const-string v1, "authweb: offline page shown"

    .line 152
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    iget-object v1, p0, Lcom/cloverchat/app/AuthWeb;->web:Landroid/webkit/WebView;

    const/4 v2, 0x0

    const-string v4, "text/html"

    const-string v5, "utf-8"

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 155
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "authweb: offline page failed "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/cloverchat/app/AuthWeb;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 162
    iget-object v0, p0, Lcom/cloverchat/app/AuthWeb;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->goBack()V

    return-void

    .line 165
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 14

    const-string v0, "CloverChat"

    .line 34
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 36
    :try_start_0
    new-instance p1, Landroid/webkit/WebView;

    invoke-direct {p1, p0}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/cloverchat/app/AuthWeb;->web:Landroid/webkit/WebView;

    .line 37
    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const/4 v1, 0x1

    .line 38
    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 39
    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 40
    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    const/4 v2, 0x0

    .line 41
    invoke-virtual {p1, v2}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 42
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p1

    .line 43
    invoke-virtual {p1, v1}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 44
    iget-object v3, p0, Lcom/cloverchat/app/AuthWeb;->web:Landroid/webkit/WebView;

    invoke-virtual {p1, v3, v1}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    .line 45
    iget-object p1, p0, Lcom/cloverchat/app/AuthWeb;->web:Landroid/webkit/WebView;

    new-instance v3, Lcom/cloverchat/app/AuthWeb$1;

    invoke-direct {v3, p0}, Lcom/cloverchat/app/AuthWeb$1;-><init>(Lcom/cloverchat/app/AuthWeb;)V

    invoke-virtual {p1, v3}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 68
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 69
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 70
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 71
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 72
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v4, 0xe

    .line 73
    invoke-direct {p0, v4}, Lcom/cloverchat/app/AuthWeb;->dp(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AuthWeb;->dp(I)I

    move-result v7

    invoke-direct {p0, v4}, Lcom/cloverchat/app/AuthWeb;->dp(I)I

    move-result v8

    invoke-direct {p0, v6}, Lcom/cloverchat/app/AuthWeb;->dp(I)I

    move-result v9

    invoke-virtual {v3, v5, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v5, -0xf2e0e6

    .line 74
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 75
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 76
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 77
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "\u062a\u062d\u062f\u064a\u062b \u0627\u0644\u062a\u0637\u0628\u064a\u0642"

    .line 78
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v7, -0x170a12

    .line 79
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41500000    # 13.0f

    .line 80
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 81
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v7, -0x563c4a

    .line 82
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41300000    # 11.0f

    .line 83
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 84
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 85
    invoke-virtual {v10, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 86
    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 87
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v7, -0x806574

    .line 88
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 89
    invoke-virtual {v11, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 90
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 93
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 94
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v1, v2, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 95
    invoke-virtual {v3, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "\u062a\u062d\u0642\u0642 \u0645\u0646 \u0627\u0644\u062a\u062d\u062f\u064a\u062b"

    .line 97
    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, -0xf9dce6

    .line 98
    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 99
    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v1, 0x11

    .line 100
    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 101
    invoke-direct {p0, v4}, Lcom/cloverchat/app/AuthWeb;->dp(I)I

    move-result v1

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lcom/cloverchat/app/AuthWeb;->dp(I)I

    move-result v12

    invoke-direct {p0, v4}, Lcom/cloverchat/app/AuthWeb;->dp(I)I

    move-result v4

    invoke-direct {p0, v5}, Lcom/cloverchat/app/AuthWeb;->dp(I)I

    move-result v5

    invoke-virtual {v13, v1, v12, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    const v1, -0xc62676

    .line 102
    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 103
    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    new-instance v12, Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    const v4, 0x1010078

    invoke-direct {v12, p0, v1, v4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v1, 0x64

    .line 105
    invoke-virtual {v12, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 106
    invoke-virtual {v12, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 107
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v1, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lcom/cloverchat/app/AuthWeb;->dp(I)I

    move-result v3

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    iget-object v1, p0, Lcom/cloverchat/app/AuthWeb;->web:Landroid/webkit/WebView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    invoke-virtual {p0, p1}, Lcom/cloverchat/app/AuthWeb;->setContentView(Landroid/view/View;)V

    move-object v8, p0

    .line 111
    invoke-static/range {v8 .. v13}, Lcom/cloverchat/app/UpdateRow;->auto(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    const-string p1, "authweb: loading https://cloverchat.github.io/?app=1"

    .line 112
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    iget-object p1, p0, Lcom/cloverchat/app/AuthWeb;->web:Landroid/webkit/WebView;

    const-string v1, "https://cloverchat.github.io/?app=1"

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 115
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "authweb: failed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    invoke-virtual {p0}, Lcom/cloverchat/app/AuthWeb;->finish()V

    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 171
    :try_start_0
    iget-object v0, p0, Lcom/cloverchat/app/AuthWeb;->web:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 172
    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    .line 173
    iget-object v0, p0, Lcom/cloverchat/app/AuthWeb;->web:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 177
    :catchall_0
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method
