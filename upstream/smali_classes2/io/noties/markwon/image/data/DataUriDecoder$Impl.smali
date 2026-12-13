.class Lio/noties/markwon/image/data/DataUriDecoder$Impl;
.super Lio/noties/markwon/image/data/DataUriDecoder;
.source "DataUriDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/image/data/DataUriDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Impl"
.end annotation


# static fields
.field private static final CHARSET:Ljava/lang/String; = "UTF-8"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lio/noties/markwon/image/data/DataUriDecoder;-><init>()V

    return-void
.end method


# virtual methods
.method public decode(Lio/noties/markwon/image/data/DataUri;)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 26
    invoke-virtual {p1}, Lio/noties/markwon/image/data/DataUri;->data()Ljava/lang/String;

    move-result-object v0

    .line 28
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 29
    invoke-virtual {p1}, Lio/noties/markwon/image/data/DataUri;->base64()Z

    move-result p1

    const-string v1, "UTF-8"

    if-eqz p1, :cond_0

    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/util/Base64;->decode([BI)[B

    move-result-object p1

    return-object p1

    .line 32
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
