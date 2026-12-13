.class public final Lcn/mhook/cloud/CloudApi;
.super Ljava/lang/Object;
.source "CloudApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/cloud/CloudApi$Resp;,
        Lcn/mhook/cloud/CloudApi$CloudException;,
        Lcn/mhook/cloud/CloudApi$ProgressListener;,
        Lcn/mhook/cloud/CloudApi$Slice;
    }
.end annotation


# static fields
.field public static BASE:Ljava/lang/String; = null

.field private static final HOST_BYTES:[B

.field private static final HOST_KEY:I = 0x5a

.field private static final K_CREDITS:Ljava/lang/String; = "credits"

.field private static final K_NAME:Ljava/lang/String; = "name"

.field private static final K_PRICE:Ljava/lang/String; = "unpack_price"

.field private static final K_SID:Ljava/lang/String; = "sid"

.field private static final K_VIP_DAYS:Ljava/lang/String; = "vip_days"

.field private static final K_VIP_FOREVER:Ljava/lang/String; = "vip_forever"

.field private static final K_VIP_LABEL:Ljava/lang/String; = "vip_label"

.field private static final K_VIP_ON:Ljava/lang/String; = "vip_active"

.field private static final SP:Ljava/lang/String; = "mhook_cloud"

.field public static lastNoticeError:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x9

    .line 28
    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcn/mhook/cloud/CloudApi;->HOST_BYTES:[B

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/mhook/cloud/CloudApi;->host()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/mhook/cloud/CloudApi;->BASE:Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 1
        0x37t
        0x32t
        0x35t
        0x35t
        0x31t
        0x74t
        0x2at
        0x28t
        0x35t
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bearer(Landroid/content/Context;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 200
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 201
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 202
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 203
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bearer "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "Authorization"

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method public static cancelTask(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 515
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/api/tasks/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/cancel"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    const/16 v1, 0x3a98

    invoke-static {p0, p1, v0, v1}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 516
    iget-boolean p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    return p0
.end method

.method public static changePassword(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 448
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 449
    const-string v1, "old"

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    const-string p1, "new"

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 451
    const-string p1, "/api/password"

    const/16 p2, 0x3a98

    invoke-static {p0, p1, v0, p2}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 452
    iget-boolean p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p1, :cond_0

    .line 455
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 453
    :cond_0
    new-instance p1, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p1, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static checkInvite(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 131
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 132
    const-string v1, "code"

    invoke-static {p1}, Lcn/mhook/cloud/CloudApi;->normInvite(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    const-string p1, "/api/register/check"

    const/16 v1, 0x3a98

    invoke-static {p0, p1, v0, v1}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 134
    iget-object p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    if-eqz p1, :cond_0

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    :cond_0
    new-instance p0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    return-object p0
.end method

.method public static clearSession(Landroid/content/Context;)V
    .locals 1

    .line 99
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string/jumbo v0, "sid"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "name"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "credits"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string/jumbo v0, "vip_active"

    .line 100
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string/jumbo v0, "vip_label"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string/jumbo v0, "vip_days"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string/jumbo v0, "vip_forever"

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 101
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static credits(Landroid/content/Context;)I
    .locals 2

    .line 69
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "credits"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static deleteTask(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 525
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/api/tasks/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x3a98

    const/4 v5, 0x0

    const-string v1, "DELETE"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcn/mhook/cloud/CloudApi;->request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 526
    iget-boolean p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    return p0
.end method

.method public static device(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 462
    const-string v0, "/api/device"

    const/16 v1, 0x2710

    invoke-static {p0, v0, v1}, Lcn/mhook/cloud/CloudApi;->get(Landroid/content/Context;Ljava/lang/String;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 463
    iget-boolean v0, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz v0, :cond_0

    .line 466
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 464
    :cond_0
    new-instance v0, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {v0, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static downloadBytes(Landroid/content/Context;Ljava/lang/String;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string/jumbo v0, "sid="

    const-string/jumbo v1, "\u4e0b\u8f7d\u5931\u8d25 HTTP "

    .line 589
    invoke-static {p0}, Lcn/mhook/cloud/NetGuard;->detect(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    const/4 v2, 0x0

    .line 595
    :try_start_0
    new-instance v3, Ljava/net/URL;

    invoke-static {p0, p1}, Lcn/mhook/cloud/CloudApi;->downloadUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v2, 0x3a98

    .line 596
    :try_start_1
    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v2, 0x1d4c0

    .line 597
    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 598
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 599
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 600
    const-string v2, "Cookie"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v2, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 602
    :cond_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    const/16 v0, 0xc8

    if-ne p0, v0, :cond_3

    .line 606
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    .line 607
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 608
    new-array v1, v1, [B

    .line 610
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    .line 611
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 613
    :cond_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 614
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_2

    .line 617
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    return-object p0

    .line 604
    :cond_3
    :try_start_2
    new-instance v0, Lcn/mhook/cloud/CloudApi$CloudException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    move-object v2, p1

    goto :goto_1

    :catchall_1
    move-exception p0

    :goto_1
    if-eqz v2, :cond_4

    .line 617
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 619
    :cond_4
    throw p0

    .line 590
    :cond_5
    invoke-static {p0}, Lcn/mhook/cloud/NetGuard;->hardKill(Landroid/content/Context;)V

    .line 591
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "network blocked"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static downloadTo(Landroid/content/Context;Ljava/lang/String;Ljava/io/OutputStream;Lcn/mhook/cloud/CloudApi$ProgressListener;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string/jumbo v0, "sid="

    const-string/jumbo v1, "\u4e0b\u8f7d\u5931\u8d25 HTTP "

    .line 543
    invoke-static {p0}, Lcn/mhook/cloud/NetGuard;->detect(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_7

    const/4 v2, 0x0

    .line 549
    :try_start_0
    new-instance v3, Ljava/net/URL;

    invoke-static {p0, p1}, Lcn/mhook/cloud/CloudApi;->downloadUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v2, 0x3a98

    .line 550
    :try_start_1
    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v2, 0x1d4c0

    .line 551
    invoke-virtual {p1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 552
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 553
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    .line 554
    const-string v2, "Cookie"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, v2, p0}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    :cond_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p0

    const/16 v0, 0xc8

    if-ne p0, v0, :cond_5

    .line 561
    const-string p0, "Content-Length"

    invoke-virtual {p1, p0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_1

    .line 564
    :try_start_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_1
    const-wide/16 v0, -0x1

    .line 568
    :goto_0
    :try_start_3
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    const/high16 v2, 0x10000

    .line 569
    new-array v2, v2, [B

    const-wide/16 v3, 0x0

    .line 572
    :cond_2
    :goto_1
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_3

    const/4 v6, 0x0

    .line 573
    invoke-virtual {p2, v2, v6, v5}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v5, v5

    add-long/2addr v3, v5

    if-eqz p3, :cond_2

    .line 576
    invoke-interface {p3, v3, v4, v0, v1}, Lcn/mhook/cloud/CloudApi$ProgressListener;->onProgress(JJ)V

    goto :goto_1

    .line 579
    :cond_3
    invoke-virtual {p2}, Ljava/io/OutputStream;->flush()V

    .line 580
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz p1, :cond_4

    .line 583
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    return-void

    .line 558
    :cond_5
    :try_start_4
    new-instance p2, Lcn/mhook/cloud/CloudApi$CloudException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p0

    move-object v2, p1

    goto :goto_2

    :catchall_2
    move-exception p0

    :goto_2
    if-eqz v2, :cond_6

    .line 583
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 585
    :cond_6
    throw p0

    .line 544
    :cond_7
    invoke-static {p0}, Lcn/mhook/cloud/NetGuard;->hardKill(Landroid/content/Context;)V

    .line 545
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "network blocked"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static downloadUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 531
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcn/mhook/cloud/CloudApi;->BASE:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/api/tasks/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "/download"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static dumpAuthDiag(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/cloud/CloudApi$Resp;Lcn/mhook/cloud/CloudApi$Resp;)V
    .locals 9

    .line 238
    const-string v0, " "

    .line 0
    const-string v1, "bearer -> HTTP "

    const-string v2, "cookie -> HTTP "

    const-string/jumbo v3, "sid len="

    const-string v4, "=== "

    .line 238
    :try_start_0
    new-instance v5, Ljava/io/File;

    sget-object v6, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 239
    invoke-static {v6}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    const-string v7, "mhook_dump"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 241
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_0

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    move-result v6

    if-nez v6, :cond_0

    goto/16 :goto_3

    .line 244
    :cond_0
    new-instance v6, Ljava/io/File;

    const-string/jumbo v7, "stress_auth.txt"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 245
    new-instance v5, Ljava/io/PrintWriter;

    new-instance v7, Ljava/io/FileWriter;

    const/4 v8, 0x1

    invoke-direct {v7, v6, v8}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    invoke-direct {v5, v7}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 247
    :try_start_1
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 248
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/util/Date;

    invoke-direct {v4}, Ljava/util/Date;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "  "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 249
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    if-nez v6, :cond_1

    move v4, v3

    goto :goto_0

    :cond_1
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v4

    :goto_0
    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v4, " prefix="

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz v6, :cond_3

    .line 250
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v7, 0x6

    if-ge v4, v7, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v6, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    :goto_1
    const-string v3, "-"

    :goto_2
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " loggedIn="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 251
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 249
    invoke-virtual {v5, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 252
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p2, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p2, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 253
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 255
    :try_start_2
    invoke-virtual {v5}, Ljava/io/PrintWriter;->flush()V

    .line 256
    invoke-virtual {v5}, Ljava/io/PrintWriter;->close()V

    return-void

    :catchall_0
    move-exception p0

    .line 255
    invoke-virtual {v5}, Ljava/io/PrintWriter;->flush()V

    .line 256
    invoke-virtual {v5}, Ljava/io/PrintWriter;->close()V

    .line 257
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :goto_3
    return-void
.end method

.method public static features(Landroid/content/Context;Ljava/lang/String;)Lcn/mhook/cloud/CloudApi$Resp;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 182
    new-instance v6, Ljava/util/HashMap;

    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_0

    .line 183
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 184
    const-string v0, "If-None-Match"

    invoke-interface {v6, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const/16 v4, 0x2ee0

    const/4 v5, 0x0

    .line 186
    const-string v1, "GET"

    const-string v2, "/api/features"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v6}, Lcn/mhook/cloud/CloudApi;->request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/util/Map;)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 187
    iget p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    const/16 v0, 0x130

    if-ne p1, v0, :cond_1

    goto :goto_0

    .line 190
    :cond_1
    iget-boolean p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p1, :cond_2

    :goto_0
    return-object p0

    .line 191
    :cond_2
    new-instance p1, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p1, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static get(Landroid/content/Context;Ljava/lang/String;I)Lcn/mhook/cloud/CloudApi$Resp;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 725
    const-string v1, "GET"

    move-object v0, p0

    move-object v2, p1

    move v4, p2

    invoke-static/range {v0 .. v5}, Lcn/mhook/cloud/CloudApi;->request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    return-object p0
.end method

.method private static host()Ljava/lang/String;
    .locals 2

    .line 35
    sget-object v0, Lcn/mhook/cloud/CloudApi;->HOST_BYTES:[B

    const/16 v1, 0x5a

    invoke-static {v0, v1}, Lcn/mhook/cloud/NetGuard;->unxor([BI)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static loggedIn(Landroid/content/Context;)Z
    .locals 0

    .line 60
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 61
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static login(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 109
    const-string v1, "name"

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    const-string p1, "password"

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    const-string p1, "remember"

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    const-string p1, "/api/login"

    const/16 p2, 0x4e20

    invoke-static {p0, p1, v0, p2}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p1

    .line 113
    iget-boolean p2, p1, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p2, :cond_0

    .line 116
    iget-object p2, p1, Lcn/mhook/cloud/CloudApi$Resp;->sid:Ljava/lang/String;

    iget-object p3, p1, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v0, "user"

    invoke-virtual {p3, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p3

    const/4 v0, -0x1

    invoke-static {p0, p2, p3, v0, v0}, Lcn/mhook/cloud/CloudApi;->saveSession(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;II)V

    .line 118
    :try_start_0
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->me(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    :catch_0
    iget-object p0, p1, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 114
    :cond_0
    new-instance p0, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p1, p1, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static logout(Landroid/content/Context;)V
    .locals 3

    .line 428
    :try_start_0
    const-string v0, "/api/logout"

    new-instance v1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    const/16 v2, 0x1f40

    invoke-static {p0, v0, v1, v2}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 431
    :catch_0
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->clearSession(Landroid/content/Context;)V

    return-void
.end method

.method public static me(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 158
    const-string v0, "/api/me"

    const/16 v1, 0x3a98

    invoke-static {p0, v0, v1}, Lcn/mhook/cloud/CloudApi;->get(Landroid/content/Context;Ljava/lang/String;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object v0

    .line 159
    iget-boolean v1, v0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-nez v1, :cond_1

    .line 160
    iget v1, v0, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    const/16 v2, 0x191

    if-ne v1, v2, :cond_0

    .line 161
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->clearSession(Landroid/content/Context;)V

    .line 163
    :cond_0
    new-instance p0, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object v0, v0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 165
    :cond_1
    iget-object v1, v0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v2, "user"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    .line 166
    iget-object v2, v0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    const-string v3, "credits"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, -0x1

    if-eqz v2, :cond_2

    .line 167
    iget-object v2, v0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v2

    goto :goto_0

    :cond_2
    if-eqz v1, :cond_3

    .line 168
    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v2

    goto :goto_0

    :cond_3
    move v2, v4

    .line 169
    :goto_0
    iget-object v3, v0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v5, "unpack_price"

    invoke-virtual {v3, v5}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 170
    iget-object v3, v0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v3, v5}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v4

    :cond_4
    const/4 v3, 0x0

    .line 172
    invoke-static {p0, v3, v1, v2, v4}, Lcn/mhook/cloud/CloudApi;->saveSession(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;II)V

    .line 173
    iget-object p0, v0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0
.end method

.method public static normInvite(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 126
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "[\\s\\-_]"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static notice(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 482
    const-string v0, "/api/notice"

    const/16 v1, 0x2710

    invoke-static {p0, v0, v1}, Lcn/mhook/cloud/CloudApi;->get(Landroid/content/Context;Ljava/lang/String;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object v0

    .line 483
    iget-boolean v1, v0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-nez v1, :cond_0

    iget v1, v0, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    const/16 v2, 0x191

    if-ne v1, v2, :cond_0

    const/4 v8, 0x0

    .line 484
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->bearer(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v9

    const-string v4, "GET"

    const-string v5, "/api/notice"

    const/4 v6, 0x0

    const/16 v7, 0x2710

    move-object v3, p0

    invoke-static/range {v3 .. v9}, Lcn/mhook/cloud/CloudApi;->request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/util/Map;)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object v0

    .line 486
    :cond_0
    iget-boolean p0, v0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    const/4 v1, 0x0

    if-nez p0, :cond_2

    .line 487
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "HTTP "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v0, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object v2, v0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    if-nez v2, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    iget-object v0, v0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    :goto_0
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcn/mhook/cloud/CloudApi;->lastNoticeError:Ljava/lang/String;

    return-object v1

    .line 490
    :cond_2
    sput-object v1, Lcn/mhook/cloud/CloudApi;->lastNoticeError:Ljava/lang/String;

    .line 491
    iget-object p0, v0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0
.end method

.method private static post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p2, :cond_0

    const/4 p2, 0x0

    .line 721
    new-array p2, p2, [B

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    :goto_0
    move-object v5, p2

    .line 720
    const-string v1, "POST"

    const-string v3, "application/json"

    move-object v0, p0

    move-object v2, p1

    move v4, p3

    invoke-static/range {v0 .. v5}, Lcn/mhook/cloud/CloudApi;->request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    return-object p0
.end method

.method private static postBearer(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-nez p2, :cond_0

    .line 210
    new-instance p2, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p2}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 211
    :cond_0
    invoke-virtual {p2}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    .line 212
    const-string v4, "application/json"

    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->bearer(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v7

    const-string v2, "POST"

    move-object v1, p0

    move-object v3, p1

    move v5, p3

    invoke-static/range {v1 .. v7}, Lcn/mhook/cloud/CloudApi;->request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/util/Map;)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    return-object p0
.end method

.method private static read(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 829
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v1, 0x2000

    .line 830
    :try_start_1
    new-array v1, v1, [B

    .line 832
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    .line 833
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 835
    :cond_0
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 836
    :try_start_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_1
    return-object v1

    :catchall_0
    move-exception v1

    .line 829
    :try_start_3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p0, :cond_2

    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v0
.end method

.method public static redeem(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 436
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 437
    const-string v1, "code"

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    const-string p1, "/api/redeem"

    const/16 v1, 0x3a98

    invoke-static {p0, p1, v0, v1}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p1

    .line 439
    iget-boolean v0, p1, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz v0, :cond_0

    .line 442
    iget-object v0, p1, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "balance"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x0

    .line 443
    invoke-static {p0, v2, v2, v0, v1}, Lcn/mhook/cloud/CloudApi;->saveSession(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;II)V

    .line 444
    iget-object p0, p1, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 440
    :cond_0
    new-instance p0, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p1, p1, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static register(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 140
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 141
    const-string v1, "code"

    invoke-static {p1}, Lcn/mhook/cloud/CloudApi;->normInvite(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    const-string p1, "name"

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    const-string p1, "password"

    invoke-virtual {v0, p1, p3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x1

    .line 144
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const-string p2, "remember"

    invoke-virtual {v0, p2, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    const-string p1, "/api/register"

    const/16 p2, 0x4e20

    invoke-static {p0, p1, v0, p2}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p1

    .line 146
    iget-boolean p2, p1, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p2, :cond_0

    .line 150
    :try_start_0
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->me(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 153
    :catch_0
    iget-object p0, p1, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 147
    :cond_0
    new-instance p0, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p1, p1, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcn/mhook/cloud/CloudApi$Resp;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    .line 730
    invoke-static/range {v0 .. v6}, Lcn/mhook/cloud/CloudApi;->request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/util/Map;)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    return-object p0
.end method

.method private static request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/util/Map;)Lcn/mhook/cloud/CloudApi$Resp;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/Object;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcn/mhook/cloud/CloudApi$Resp;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 737
    const-string v0, "error"

    const-string v1, "ok"

    invoke-static {p0}, Lcn/mhook/cloud/NetGuard;->detect(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_15

    const/4 v2, 0x0

    .line 743
    :try_start_0
    new-instance v3, Ljava/net/URL;

    const-string v4, "http"

    invoke-virtual {p2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcn/mhook/cloud/CloudApi;->BASE:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-direct {v3, p2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p2

    check-cast p2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 744
    :try_start_1
    invoke-virtual {p2, p1}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 p1, 0x3a98

    .line 745
    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p2, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 746
    invoke-virtual {p2, p4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 747
    const-string p1, "Accept"

    const-string p4, "application/json"

    invoke-virtual {p2, p1, p4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 748
    const-string p1, "User-Agent"

    const-string p4, "mhook-android/1.0"

    invoke-virtual {p2, p1, p4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 749
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 750
    const-string/jumbo p4, "sid="

    if-eqz p1, :cond_1

    :try_start_2
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 751
    const-string v3, "Cookie"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v3, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz p6, :cond_2

    .line 754
    invoke-interface {p6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p6

    if-eqz p6, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Ljava/util/Map$Entry;

    .line 755
    invoke-interface {p6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {p6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Ljava/lang/String;

    invoke-virtual {p2, v3, p6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const/4 p1, 0x1

    if-eqz p5, :cond_7

    .line 759
    invoke-virtual {p2, p1}, Ljava/net/HttpURLConnection;->setDoOutput(Z)V

    if-eqz p3, :cond_3

    .line 761
    const-string p6, "Content-Type"

    invoke-virtual {p2, p6, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 763
    :cond_3
    instance-of p3, p5, Lcn/mhook/cloud/CloudApi$Slice;

    if-eqz p3, :cond_4

    move-object p3, p5

    check-cast p3, Lcn/mhook/cloud/CloudApi$Slice;

    iget p3, p3, Lcn/mhook/cloud/CloudApi$Slice;->len:I

    goto :goto_2

    :cond_4
    move-object p3, p5

    check-cast p3, [B

    array-length p3, p3

    .line 764
    :goto_2
    invoke-virtual {p2, p3}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 765
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 766
    :try_start_3
    instance-of p6, p5, Lcn/mhook/cloud/CloudApi$Slice;

    if-eqz p6, :cond_5

    .line 767
    check-cast p5, Lcn/mhook/cloud/CloudApi$Slice;

    .line 768
    iget-object p6, p5, Lcn/mhook/cloud/CloudApi$Slice;->data:[B

    iget v3, p5, Lcn/mhook/cloud/CloudApi$Slice;->off:I

    iget p5, p5, Lcn/mhook/cloud/CloudApi$Slice;->len:I

    invoke-virtual {p3, p6, v3, p5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_3

    .line 770
    :cond_5
    check-cast p5, [B

    invoke-virtual {p3, p5}, Ljava/io/OutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :goto_3
    if-eqz p3, :cond_7

    .line 772
    :try_start_4
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_5

    :catchall_0
    move-exception p0

    if-eqz p3, :cond_6

    .line 765
    :try_start_5
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_4
    throw p0

    .line 774
    :cond_7
    :goto_5
    new-instance p3, Lcn/mhook/cloud/CloudApi$Resp;

    invoke-direct {p3}, Lcn/mhook/cloud/CloudApi$Resp;-><init>()V

    .line 775
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p5

    iput p5, p3, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    .line 777
    instance-of p5, p2, Ljavax/net/ssl/HttpsURLConnection;

    if-eqz p5, :cond_9

    move-object p5, p2

    check-cast p5, Ljavax/net/ssl/HttpsURLConnection;

    invoke-static {p5}, Lcn/mhook/cloud/NetGuard;->verifyPin(Ljavax/net/ssl/HttpsURLConnection;)Z

    move-result p5

    if-eqz p5, :cond_8

    goto :goto_6

    .line 778
    :cond_8
    new-instance p0, Lcn/mhook/cloud/CloudApi$CloudException;

    const-string/jumbo p1, "\u5b89\u5168\u8fde\u63a5\u6821\u9a8c\u5931\u8d25\uff0c\u8bf7\u68c0\u67e5\u7f51\u7edc\u73af\u5883"

    invoke-direct {p0, p1}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 780
    :cond_9
    :goto_6
    const-string p5, "Set-Cookie"

    invoke-virtual {p2, p5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    const/4 p6, 0x0

    if-eqz p5, :cond_b

    .line 782
    const-string v3, ";"

    invoke-virtual {p5, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p5

    array-length v3, p5

    move v4, p6

    :goto_7
    if-ge v4, v3, :cond_b

    aget-object v5, p5, v4

    .line 783
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 784
    invoke-virtual {v5, p4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_a

    const/4 v6, 0x4

    .line 785
    invoke-virtual {v5, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, p3, Lcn/mhook/cloud/CloudApi$Resp;->sid:Ljava/lang/String;

    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 789
    :cond_b
    const-string p4, "X-Upload-Ahead"

    invoke-virtual {p2, p4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 790
    const-string p5, "X-Upload-Eta"

    invoke-virtual {p2, p5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    if-nez p4, :cond_c

    move p4, p6

    goto :goto_8

    .line 792
    :cond_c
    :try_start_7
    invoke-static {p4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p4

    :goto_8
    iput p4, p3, Lcn/mhook/cloud/CloudApi$Resp;->headerAhead:I
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catch_0
    if-nez p5, :cond_d

    const/4 p4, 0x5

    goto :goto_9

    .line 796
    :cond_d
    :try_start_8
    invoke-static {p5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p4

    :goto_9
    iput p4, p3, Lcn/mhook/cloud/CloudApi$Resp;->headerEta:I
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 799
    :catch_1
    :try_start_9
    const-string p4, "ETag"

    invoke-virtual {p2, p4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    iput-object p4, p3, Lcn/mhook/cloud/CloudApi$Resp;->etag:Ljava/lang/String;

    .line 800
    iget p4, p3, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    const/16 p5, 0x130

    if-ne p4, p5, :cond_e

    .line 802
    iput-boolean p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    .line 803
    new-instance p0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    iput-object p0, p3, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    if-eqz p2, :cond_13

    .line 823
    :goto_a
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_f

    .line 806
    :cond_e
    :try_start_a
    iget p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    const/16 p4, 0x190

    if-lt p1, p4, :cond_f

    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object p1

    goto :goto_b

    :cond_f
    invoke-virtual {p2}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    :goto_b
    if-nez p1, :cond_10

    .line 807
    const-string p1, ""

    goto :goto_c

    :cond_10
    invoke-static {p1}, Lcn/mhook/cloud/CloudApi;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 809
    :goto_c
    :try_start_b
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p4

    if-eqz p4, :cond_11

    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    goto :goto_d

    :cond_11
    invoke-static {p1}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    :goto_d
    iput-object p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_2
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    goto :goto_e

    .line 811
    :catch_2
    :try_start_c
    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    iput-object p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    .line 812
    iget-object p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    invoke-static {p6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p4

    invoke-virtual {p1, v1, p4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 813
    iget-object p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo p4, "\u8fd4\u56de\u683c\u5f0f\u5f02\u5e38"

    invoke-virtual {p1, v0, p4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 815
    :goto_e
    iget-object p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    .line 816
    iget-object p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    .line 817
    iget-boolean p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p1, :cond_12

    iget-object p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->sid:Ljava/lang/String;

    if-eqz p1, :cond_12

    .line 818
    iget-object p1, p3, Lcn/mhook/cloud/CloudApi$Resp;->sid:Ljava/lang/String;

    const/4 p4, -0x1

    invoke-static {p0, p1, v2, p4, p4}, Lcn/mhook/cloud/CloudApi;->saveSession(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;II)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    :cond_12
    if-eqz p2, :cond_13

    goto :goto_a

    :cond_13
    :goto_f
    return-object p3

    :catchall_2
    move-exception p0

    move-object v2, p2

    goto :goto_10

    :catchall_3
    move-exception p0

    :goto_10
    if-eqz v2, :cond_14

    .line 823
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 825
    :cond_14
    throw p0

    .line 738
    :cond_15
    invoke-static {p0}, Lcn/mhook/cloud/NetGuard;->hardKill(Landroid/content/Context;)V

    .line 739
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "network blocked"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static retryTask(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 520
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/api/tasks/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/retry"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    const/16 v1, 0x3a98

    invoke-static {p0, p1, v0, v1}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 521
    iget-boolean p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    return p0
.end method

.method private static saveSession(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;II)V
    .locals 2

    .line 77
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 79
    const-string/jumbo v1, "sid"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_0
    if-eqz p2, :cond_1

    .line 82
    const-string p1, "name"

    invoke-virtual {p2, p1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_1
    if-ltz p3, :cond_2

    .line 85
    const-string p1, "credits"

    invoke-interface {v0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    :cond_2
    if-ltz p4, :cond_3

    .line 89
    const-string/jumbo p1, "unpack_price"

    invoke-interface {v0, p1, p4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 91
    :cond_3
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p2, :cond_4

    .line 93
    const-string/jumbo p1, "vip"

    invoke-virtual {p2, p1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    .line 94
    invoke-virtual {p2, p1}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/cloud/CloudApi;->saveVip(Landroid/content/Context;Lcom/alibaba/fastjson/JSONObject;)V

    :cond_4
    return-void
.end method

.method public static saveVip(Landroid/content/Context;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 3

    if-nez p1, :cond_0

    goto :goto_0

    .line 390
    :cond_0
    :try_start_0
    const-string v0, "label"

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 391
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string/jumbo v1, "vip_active"

    const-string v2, "active"

    .line 392
    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string/jumbo v1, "vip_label"

    if-nez v0, :cond_1

    .line 393
    const-string v0, ""

    :cond_1
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string/jumbo v0, "vip_days"

    const-string v1, "days_left"

    .line 394
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string/jumbo v0, "vip_forever"

    const-string v1, "forever"

    .line 395
    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 396
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public static sid(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 56
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string/jumbo v0, "sid"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static sp(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 52
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "mhook_cloud"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static stressAuthorize(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 274
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 275
    const-string v1, "method"

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    const-string/jumbo p1, "url"

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    const-string/jumbo p1, "tier"

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    const-string p1, "confirm"

    invoke-virtual {v0, p1, p4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    const-string p1, "/api/stress/authorize"

    const/16 p2, 0x2710

    const-string p3, "POST"

    invoke-static {p0, p3, p1, v0, p2}, Lcn/mhook/cloud/CloudApi;->stressRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 280
    iget-boolean p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p1, :cond_0

    .line 283
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 281
    :cond_0
    new-instance p1, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p1, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static stressCancel(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/api/stress/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/cancel"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    const/16 v1, 0x2710

    const-string v2, "POST"

    invoke-static {p0, v2, p1, v0, v1}, Lcn/mhook/cloud/CloudApi;->stressRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 337
    iget-boolean p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p1, :cond_0

    .line 340
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    const-string p1, "ok"

    invoke-virtual {p0, p1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result p0

    return p0

    .line 338
    :cond_0
    new-instance p1, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p1, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static stressConfig(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    const/16 v1, 0x2710

    .line 264
    const-string v2, "GET"

    const-string v3, "/api/stress/config"

    invoke-static {p0, v2, v3, v0, v1}, Lcn/mhook/cloud/CloudApi;->stressRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 265
    iget-boolean v0, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz v0, :cond_0

    .line 268
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 266
    :cond_0
    new-instance v0, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {v0, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static stressCreate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 293
    invoke-static {p0, p1, p2, p3, p4}, Lcn/mhook/cloud/CloudApi;->stressAuthorize(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 294
    new-instance v1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 295
    const-string v2, "method"

    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v1, v2, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    const-string/jumbo p1, "url"

    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-virtual {v1, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 297
    const-string/jumbo p1, "tier"

    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result p3

    :cond_2
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    const-string p1, "confirm"

    invoke-virtual {v1, p1, p4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    const-string/jumbo p1, "ticket"

    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p5, :cond_3

    .line 300
    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 301
    const-string p1, "body"

    invoke-virtual {v1, p1, p5}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    if-eqz p6, :cond_4

    .line 303
    invoke-virtual {p6}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 304
    const-string p1, "cookie"

    invoke-virtual {v1, p1, p6}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    if-eqz p7, :cond_5

    .line 306
    invoke-virtual {p7}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    .line 307
    const-string/jumbo p1, "verify"

    invoke-virtual {v1, p1, p7}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    :cond_5
    const-string p1, "/api/stress"

    const/16 p2, 0x4e20

    const-string p3, "POST"

    invoke-static {p0, p3, p1, v1, p2}, Lcn/mhook/cloud/CloudApi;->stressRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p1

    .line 310
    iget-boolean p2, p1, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p2, :cond_7

    .line 313
    iget-object p2, p1, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    const-string p3, "credits"

    invoke-virtual {p2, p3}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 314
    iget-object p2, p1, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {p2, p3}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result p2

    const/4 p3, -0x1

    const/4 p4, 0x0

    invoke-static {p0, p4, p4, p2, p3}, Lcn/mhook/cloud/CloudApi;->saveSession(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;II)V

    .line 316
    :cond_6
    iget-object p0, p1, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 311
    :cond_7
    new-instance p0, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p1, p1, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static stressGet(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/api/stress/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0x2710

    const-string v2, "GET"

    invoke-static {p0, v2, p1, v0, v1}, Lcn/mhook/cloud/CloudApi;->stressRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 329
    iget-boolean p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p1, :cond_0

    .line 332
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 330
    :cond_0
    new-instance p1, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p1, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static stressList(Landroid/content/Context;I)Lcom/alibaba/fastjson/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 320
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/api/stress?limit="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const/16 v1, 0x2710

    const-string v2, "GET"

    invoke-static {p0, v2, p1, v0, v1}, Lcn/mhook/cloud/CloudApi;->stressRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 321
    iget-boolean p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p1, :cond_0

    .line 324
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 322
    :cond_0
    new-instance p1, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p1, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static stressRequest(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p3, :cond_0

    move-object v6, v0

    goto :goto_0

    .line 221
    :cond_0
    invoke-virtual {p3}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object p3

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p3

    move-object v6, p3

    :goto_0
    if-nez v6, :cond_1

    goto :goto_1

    .line 222
    :cond_1
    const-string v0, "application/json"

    :goto_1
    move-object v4, v0

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v5, p4

    .line 223
    invoke-static/range {v1 .. v7}, Lcn/mhook/cloud/CloudApi;->request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/util/Map;)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 224
    iget p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    const/16 p2, 0x191

    if-ne p1, p2, :cond_4

    invoke-static {v1}, Lcn/mhook/cloud/CloudApi;->sid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-static {v1}, Lcn/mhook/cloud/CloudApi;->sid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    .line 225
    invoke-static {v1}, Lcn/mhook/cloud/CloudApi;->bearer(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v7

    invoke-static/range {v1 .. v7}, Lcn/mhook/cloud/CloudApi;->request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;Ljava/util/Map;)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p1

    .line 226
    iget-boolean p3, p1, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-nez p3, :cond_3

    iget p3, p1, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    if-eq p3, p2, :cond_2

    goto :goto_2

    .line 229
    :cond_2
    invoke-static {v1, v3, p0, p1}, Lcn/mhook/cloud/CloudApi;->dumpAuthDiag(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/cloud/CloudApi$Resp;Lcn/mhook/cloud/CloudApi$Resp;)V

    :cond_3
    :goto_2
    return-object p1

    :cond_4
    return-object p0
.end method

.method public static task(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 507
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/api/tasks/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x3a98

    invoke-static {p0, p1, v0}, Lcn/mhook/cloud/CloudApi;->get(Landroid/content/Context;Ljava/lang/String;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 508
    iget-boolean p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p1, :cond_0

    .line 511
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 509
    :cond_0
    new-instance p1, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p1, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static tasks(Landroid/content/Context;I)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 499
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/api/tasks?limit="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x4e20

    invoke-static {p0, p1, v0}, Lcn/mhook/cloud/CloudApi;->get(Landroid/content/Context;Ljava/lang/String;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 500
    iget-boolean p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p1, :cond_0

    .line 503
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 501
    :cond_0
    new-instance p1, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p1, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static unpackPrice(Landroid/content/Context;)I
    .locals 2

    .line 73
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string/jumbo v0, "unpack_price"

    const/16 v1, 0x64

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static uploadAbort(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 680
    :try_start_0
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 681
    const-string/jumbo v1, "upload_id"

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 682
    const-string p1, "/api/upload/abort"

    const/16 v1, 0x1f40

    invoke-static {p0, p1, v0, v1}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static uploadChunk(Landroid/content/Context;Ljava/lang/String;I[BII)Lcom/alibaba/fastjson/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 655
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/api/upload/chunk?upload_id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 656
    invoke-static {p1}, Lcn/mhook/cloud/CloudApi;->url(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "&index="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Lcn/mhook/cloud/CloudApi$Slice;

    invoke-direct {v5, p3, p4, p5}, Lcn/mhook/cloud/CloudApi$Slice;-><init>([BII)V

    .line 655
    const-string v1, "POST"

    const-string v3, "application/octet-stream"

    const v4, 0x9c40

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcn/mhook/cloud/CloudApi;->request(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 658
    iget p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    const/16 p2, 0x1ad

    if-ne p1, p2, :cond_1

    .line 659
    iget-object p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    :goto_0
    const/4 p2, 0x1

    .line 660
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    const-string p3, "queued"

    invoke-virtual {p1, p3, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 661
    iget p2, p0, Lcn/mhook/cloud/CloudApi$Resp;->headerAhead:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "ahead"

    invoke-virtual {p1, p3, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 662
    iget p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->headerEta:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    const-string p2, "eta"

    invoke-virtual {p1, p2, p0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1

    .line 665
    :cond_1
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0
.end method

.method public static uploadClaim(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 646
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 647
    const-string/jumbo v1, "upload_id"

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 648
    const-string p1, "/api/upload/claim"

    const/16 v1, 0x3a98

    invoke-static {p0, p1, v0, v1}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 649
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0
.end method

.method public static uploadFind(Landroid/content/Context;Ljava/lang/String;J)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 626
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/api/upload/find?name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcn/mhook/cloud/CloudApi;->url(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "&size="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x3a98

    invoke-static {p0, p1, p2}, Lcn/mhook/cloud/CloudApi;->get(Landroid/content/Context;Ljava/lang/String;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 627
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0
.end method

.method public static uploadFinish(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 669
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 670
    const-string/jumbo v1, "upload_id"

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 671
    const-string p1, "/api/upload/finish"

    const/16 v1, 0x7530

    invoke-static {p0, p1, v0, v1}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 672
    iget-boolean p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p1, :cond_0

    .line 675
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 673
    :cond_0
    new-instance p1, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p1, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static uploadInit(Landroid/content/Context;Ljava/lang/String;JII)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 632
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    .line 633
    const-string v1, "name"

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 634
    const-string/jumbo p1, "size"

    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 635
    const-string p1, "chunks"

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 636
    const-string p1, "chunk_size"

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 637
    const-string p1, "/api/upload/init"

    const/16 p2, 0x61a8

    invoke-static {p0, p1, v0, p2}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p0

    .line 638
    iget-boolean p1, p0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz p1, :cond_0

    .line 641
    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 639
    :cond_0
    new-instance p1, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p0, p0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p1, p0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static url(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 841
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method public static userName(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 65
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "name"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static vipActive(Landroid/content/Context;)Z
    .locals 2

    .line 352
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string/jumbo v0, "vip_active"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static vipDays(Landroid/content/Context;)I
    .locals 2

    .line 361
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string/jumbo v0, "vip_days"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static vipForever(Landroid/content/Context;)Z
    .locals 2

    .line 365
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string/jumbo v0, "vip_forever"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public static vipLabel(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 356
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->sp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string/jumbo v0, "vip_label"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v1

    :cond_0
    return-object p0
.end method

.method public static vipMine(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 406
    const-string v0, "/api/vip"

    const/16 v1, 0x2710

    invoke-static {p0, v0, v1}, Lcn/mhook/cloud/CloudApi;->get(Landroid/content/Context;Ljava/lang/String;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object v0

    .line 407
    iget-boolean v1, v0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz v1, :cond_0

    .line 410
    iget-object v1, v0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v2, "vip"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-static {p0, v1}, Lcn/mhook/cloud/CloudApi;->saveVip(Landroid/content/Context;Lcom/alibaba/fastjson/JSONObject;)V

    .line 411
    iget-object p0, v0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 408
    :cond_0
    new-instance p0, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object v0, v0, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static vipRedeem(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 416
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    if-nez p1, :cond_0

    .line 417
    const-string p1, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string v1, "code"

    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 418
    const-string p1, "/api/vip/redeem"

    const/16 v1, 0x3a98

    invoke-static {p0, p1, v0, v1}, Lcn/mhook/cloud/CloudApi;->post(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;I)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object p1

    .line 419
    iget-boolean v0, p1, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz v0, :cond_1

    .line 422
    iget-object v0, p1, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v1, "vip"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/cloud/CloudApi;->saveVip(Landroid/content/Context;Lcom/alibaba/fastjson/JSONObject;)V

    .line 423
    iget-object p0, p1, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    return-object p0

    .line 420
    :cond_1
    new-instance p0, Lcn/mhook/cloud/CloudApi$CloudException;

    iget-object p1, p1, Lcn/mhook/cloud/CloudApi$Resp;->error:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcn/mhook/cloud/CloudApi$CloudException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static vipText(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 370
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->vipActive(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 371
    const-string p0, ""

    return-object p0

    .line 373
    :cond_0
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->vipForever(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 374
    const-string/jumbo p0, "\u6c38\u4e45\u4f1a\u5458"

    return-object p0

    .line 376
    :cond_1
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->vipLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 377
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 378
    const-string/jumbo v0, "\u4f1a\u5458"

    .line 380
    :cond_2
    invoke-static {p0}, Lcn/mhook/cloud/CloudApi;->vipDays(Landroid/content/Context;)I

    move-result p0

    if-lez p0, :cond_3

    .line 381
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 \u5269 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " \u5929"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    return-object v0
.end method
