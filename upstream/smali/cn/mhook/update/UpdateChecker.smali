.class public Lcn/mhook/update/UpdateChecker;
.super Ljava/lang/Object;
.source "UpdateChecker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/update/UpdateChecker$ReleaseInfo;,
        Lcn/mhook/update/UpdateChecker$HttpError;
    }
.end annotation


# static fields
.field private static final API:Ljava/lang/String; = "https://api.github.com/repos/xiamiya/mHook/releases/latest"

.field private static final META_CDN:Ljava/lang/String; = "https://cdn.jsdelivr.net/gh/xiamiya/mHook@main/update.json"

.field private static final META_RAW:Ljava/lang/String; = "https://raw.githubusercontent.com/xiamiya/mHook/main/update.json"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static compareVersion(Ljava/lang/String;Ljava/lang/String;)I
    .locals 5

    .line 138
    invoke-static {p0}, Lcn/mhook/update/UpdateChecker;->parseSegments(Ljava/lang/String;)[I

    move-result-object p0

    invoke-static {p1}, Lcn/mhook/update/UpdateChecker;->parseSegments(Ljava/lang/String;)[I

    move-result-object p1

    .line 139
    array-length v0, p0

    array-length v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    .line 141
    array-length v3, p0

    if-ge v2, v3, :cond_0

    aget v3, p0, v2

    goto :goto_1

    :cond_0
    move v3, v1

    .line 142
    :goto_1
    array-length v4, p1

    if-ge v2, v4, :cond_1

    aget v4, p1, v2

    goto :goto_2

    :cond_1
    move v4, v1

    :goto_2
    if-eq v3, v4, :cond_2

    .line 143
    invoke-static {v3, v4}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method public static fetchLatest()Lcn/mhook/update/UpdateChecker$ReleaseInfo;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x2

    .line 47
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "https://raw.githubusercontent.com/xiamiya/mHook/main/update.json"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v2, 0x1

    const-string v4, "https://cdn.jsdelivr.net/gh/xiamiya/mHook@main/update.json"

    aput-object v4, v1, v2

    :goto_0
    if-ge v3, v0, :cond_1

    .line 48
    aget-object v2, v1, v3

    .line 50
    :try_start_0
    new-instance v4, Ljava/lang/String;

    .line 51
    invoke-static {v2}, Lcn/mhook/update/UpdateChecker;->get(Ljava/lang/String;)[B

    move-result-object v2

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v4, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 50
    invoke-static {v4}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lcn/mhook/update/UpdateChecker;->parseMeta(Lcom/alibaba/fastjson/JSONObject;)Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    return-object v2

    :catchall_0
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 59
    :cond_1
    :try_start_1
    new-instance v0, Ljava/lang/String;

    const-string v1, "https://api.github.com/repos/xiamiya/mHook/releases/latest"

    .line 60
    invoke-static {v1}, Lcn/mhook/update/UpdateChecker;->get(Ljava/lang/String;)[B

    move-result-object v1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 59
    invoke-static {v0}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/update/UpdateChecker;->parseApi(Lcom/alibaba/fastjson/JSONObject;)Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    move-result-object v0
    :try_end_1
    .catch Lcn/mhook/update/UpdateChecker$HttpError; {:try_start_1 .. :try_end_1} :catch_0

    return-object v0

    :catch_0
    move-exception v0

    .line 62
    iget v1, v0, Lcn/mhook/update/UpdateChecker$HttpError;->code:I

    const/16 v2, 0x193

    if-eq v1, v2, :cond_3

    .line 65
    iget v1, v0, Lcn/mhook/update/UpdateChecker$HttpError;->code:I

    const/16 v2, 0x194

    if-ne v1, v2, :cond_2

    .line 66
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u5c1a\u672a\u53d1\u5e03\u4efb\u4f55\u7248\u672c"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 68
    :cond_2
    new-instance v1, Ljava/lang/Exception;

    invoke-virtual {v0}, Lcn/mhook/update/UpdateChecker$HttpError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v1

    .line 63
    :cond_3
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u66f4\u65b0\u670d\u52a1\u7e41\u5fd9\uff08GitHub \u63a5\u53e3\u9650\u6d41\uff09\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static get(Ljava/lang/String;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    const/16 v0, 0x3a98

    .line 114
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 115
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v0, 0x1

    .line 116
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 117
    const-string v0, "User-Agent"

    const-string v1, "mHook-Android"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    const-string v0, "Accept"

    const-string v1, "application/json, text/plain, */*"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 119
    const-string v0, "Cache-Control"

    const-string v1, "no-cache"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_3

    .line 125
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 126
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    const/16 v2, 0x2000

    .line 127
    :try_start_0
    new-array v2, v2, [B

    .line 129
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    .line 130
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 131
    :cond_1
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 133
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    if-eqz v1, :cond_2

    .line 126
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_1
    throw p0

    .line 122
    :cond_3
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 123
    new-instance p0, Lcn/mhook/update/UpdateChecker$HttpError;

    invoke-direct {p0, v0}, Lcn/mhook/update/UpdateChecker$HttpError;-><init>(I)V

    throw p0
.end method

.method private static parseApi(Lcom/alibaba/fastjson/JSONObject;)Lcn/mhook/update/UpdateChecker$ReleaseInfo;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    if-eqz p0, :cond_3

    .line 91
    new-instance v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    invoke-direct {v0}, Lcn/mhook/update/UpdateChecker$ReleaseInfo;-><init>()V

    .line 92
    const-string/jumbo v1, "tag_name"

    invoke-virtual {p0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->tagName:Ljava/lang/String;

    .line 93
    const-string v1, "name"

    invoke-virtual {p0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->name:Ljava/lang/String;

    .line 94
    const-string v2, "body"

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->body:Ljava/lang/String;

    .line 95
    const-string v2, "published_at"

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->publishedAt:Ljava/lang/String;

    .line 96
    const-string v2, "assets"

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 98
    invoke-virtual {p0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 99
    check-cast v2, Lcom/alibaba/fastjson/JSONObject;

    .line 100
    invoke-virtual {v2, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 101
    const-string v4, ".apk"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 102
    const-string p0, "browser_download_url"

    invoke-virtual {v2, p0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->apkUrl:Ljava/lang/String;

    .line 103
    const-string/jumbo p0, "size"

    invoke-virtual {v2, p0}, Lcom/alibaba/fastjson/JSONObject;->getLongValue(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->size:J

    .line 108
    :cond_1
    iget-object p0, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->tagName:Ljava/lang/String;

    if-eqz p0, :cond_2

    iget-object p0, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->tagName:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_2

    return-object v0

    :cond_2
    new-instance p0, Ljava/lang/Exception;

    const-string/jumbo v0, "\u7248\u672c\u4fe1\u606f\u7f3a\u5931"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    .line 90
    :cond_3
    new-instance p0, Ljava/lang/Exception;

    const-string/jumbo v0, "\u8fd4\u56de\u6570\u636e\u4e3a\u7a7a"

    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static parseMeta(Lcom/alibaba/fastjson/JSONObject;)Lcn/mhook/update/UpdateChecker$ReleaseInfo;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 75
    :cond_0
    const-string/jumbo v1, "version"

    invoke-virtual {p0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 76
    const-string/jumbo v2, "url"

    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_6

    .line 77
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 78
    :cond_1
    new-instance v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;

    invoke-direct {v0}, Lcn/mhook/update/UpdateChecker$ReleaseInfo;-><init>()V

    .line 79
    const-string/jumbo v3, "v"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "V"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_3
    :goto_0
    iput-object v1, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->tagName:Ljava/lang/String;

    .line 80
    const-string v1, "name"

    invoke-virtual {p0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->name:Ljava/lang/String;

    .line 81
    iget-object v1, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->name:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_4
    iget-object v1, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->tagName:Ljava/lang/String;

    iput-object v1, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->name:Ljava/lang/String;

    .line 82
    :cond_5
    const-string v1, "notes"

    invoke-virtual {p0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->body:Ljava/lang/String;

    .line 83
    iput-object v2, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->apkUrl:Ljava/lang/String;

    .line 84
    const-string/jumbo v1, "size"

    invoke-virtual {p0, v1}, Lcom/alibaba/fastjson/JSONObject;->getLongValue(Ljava/lang/String;)J

    move-result-wide v1

    iput-wide v1, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->size:J

    .line 85
    const-string v1, "published_at"

    invoke-virtual {p0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcn/mhook/update/UpdateChecker$ReleaseInfo;->publishedAt:Ljava/lang/String;

    :cond_6
    :goto_1
    return-object v0
.end method

.method private static parseSegments(Ljava/lang/String;)[I
    .locals 4

    if-nez p0, :cond_0

    .line 149
    const-string p0, ""

    .line 150
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 151
    const-string/jumbo v0, "v"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "V"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 152
    :cond_2
    const-string v0, "[^0-9]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 153
    array-length v0, p0

    new-array v0, v0, [I

    const/4 v1, 0x0

    move v2, v1

    .line 154
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_3

    .line 156
    :try_start_0
    aget-object v3, p0, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    aput v3, v0, v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 158
    :catchall_0
    aput v1, v0, v2

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method
