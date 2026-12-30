.class Lcom/cloverchat/app/LinkedRows$8;
.super Ljava/lang/Object;
.source "LinkedRows.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/cloverchat/app/LinkedRows;->run(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final synthetic val$act:Landroid/app/Activity;

.field private final synthetic val$box:Landroid/widget/LinearLayout;

.field private final synthetic val$label:Landroid/widget/TextView;

.field private final synthetic val$name:Ljava/lang/String;

.field private final synthetic val$provider:Ljava/lang/String;

.field private final synthetic val$token:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 0

    .line 835
    iput-object p1, p0, Lcom/cloverchat/app/LinkedRows$8;->val$token:Ljava/lang/String;

    iput-object p2, p0, Lcom/cloverchat/app/LinkedRows$8;->val$provider:Ljava/lang/String;

    iput-object p3, p0, Lcom/cloverchat/app/LinkedRows$8;->val$act:Landroid/app/Activity;

    iput-object p4, p0, Lcom/cloverchat/app/LinkedRows$8;->val$label:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/cloverchat/app/LinkedRows$8;->val$name:Ljava/lang/String;

    iput-object p6, p0, Lcom/cloverchat/app/LinkedRows$8;->val$box:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 14

    const-string v0, "UTF-8"

    const/4 v1, 0x0

    .line 841
    :try_start_0
    new-instance v2, Ljava/net/URL;

    const-string v3, "https://cloverchat-unlink.eldinalam91.workers.dev/"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    .line 840
    check-cast v2, Ljava/net/HttpURLConnection;

    const-string v3, "POST"

    .line 842
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v3, 0x3a98

    .line 843
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 844
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v3, 0x1

    .line 845
    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    const-string v3, "content-type"

    const-string v4, "application/json"

    .line 846
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "authorization"

    .line 847
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Bearer "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcom/cloverchat/app/LinkedRows$8;->val$token:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "user-agent"

    const-string v4, "CloverChat"

    .line 848
    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 849
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v4, "provider"

    .line 850
    iget-object v5, p0, Lcom/cloverchat/app/LinkedRows$8;->val$provider:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 851
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v4

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/io/OutputStream;->write([B)V

    .line 852
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0x190

    if-lt v3, v4, :cond_0

    .line 853
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v4

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :goto_0
    const-string v5, ""

    if-eqz v4, :cond_2

    .line 856
    :try_start_1
    new-instance v6, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v6}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v7, 0x1000

    new-array v7, v7, [B

    .line 859
    :goto_1
    invoke-virtual {v4, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8

    if-gtz v8, :cond_1

    .line 862
    invoke-virtual {v4}, Ljava/io/InputStream;->close()V

    .line 863
    new-instance v4, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v6

    invoke-direct {v4, v6, v0}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    goto :goto_2

    .line 860
    :cond_1
    invoke-virtual {v6, v7, v1, v8}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    :cond_2
    move-object v4, v5

    .line 865
    :goto_2
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    const/16 v0, 0xc8

    if-ne v3, v0, :cond_6

    .line 866
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_6

    .line 867
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v2, "ok"

    .line 868
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    const-string v3, "providers"

    .line 869
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_5

    const/4 v3, 0x0

    .line 871
    :goto_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lt v3, v4, :cond_3

    goto :goto_4

    .line 872
    :cond_3
    iget-object v4, p0, Lcom/cloverchat/app/LinkedRows$8;->val$provider:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v4, :cond_4

    const/4 v2, 0x0

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_5
    :goto_4
    move v8, v2

    goto :goto_6

    :catchall_0
    move-exception v0

    move v1, v2

    goto :goto_5

    .line 878
    :cond_6
    :try_start_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "HTTP "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v13, v5

    const/4 v8, 0x0

    goto :goto_7

    :catchall_1
    move-exception v0

    .line 881
    :goto_5
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    move v8, v1

    :goto_6
    move-object v13, v5

    .line 886
    :goto_7
    :try_start_4
    iget-object v0, p0, Lcom/cloverchat/app/LinkedRows$8;->val$act:Landroid/app/Activity;

    new-instance v1, Lcom/cloverchat/app/LinkedRows$8$1;

    iget-object v9, p0, Lcom/cloverchat/app/LinkedRows$8;->val$label:Landroid/widget/TextView;

    iget-object v10, p0, Lcom/cloverchat/app/LinkedRows$8;->val$name:Ljava/lang/String;

    iget-object v11, p0, Lcom/cloverchat/app/LinkedRows$8;->val$box:Landroid/widget/LinearLayout;

    move-object v6, v1

    move-object v7, p0

    move-object v12, v0

    invoke-direct/range {v6 .. v13}, Lcom/cloverchat/app/LinkedRows$8$1;-><init>(Lcom/cloverchat/app/LinkedRows$8;ZLandroid/widget/TextView;Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return-void
.end method
