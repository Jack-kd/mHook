.class public Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;
.super Lio/noties/markwon/image/ImageItem;
.source "ImageItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/noties/markwon/image/ImageItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WithDecodingNeeded"
.end annotation


# instance fields
.field private final contentType:Ljava/lang/String;

.field private final inputStream:Ljava/io/InputStream;


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/io/InputStream;)V
    .locals 1

    const/4 v0, 0x0

    .line 118
    invoke-direct {p0, v0}, Lio/noties/markwon/image/ImageItem;-><init>(Lio/noties/markwon/image/ImageItem$1;)V

    .line 119
    iput-object p1, p0, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;->contentType:Ljava/lang/String;

    .line 120
    iput-object p2, p0, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;->inputStream:Ljava/io/InputStream;

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Ljava/io/InputStream;Lio/noties/markwon/image/ImageItem$1;)V
    .locals 0

    .line 111
    invoke-direct {p0, p1, p2}, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;-><init>(Ljava/lang/String;Ljava/io/InputStream;)V

    return-void
.end method


# virtual methods
.method public contentType()Ljava/lang/String;
    .locals 1

    .line 125
    iget-object v0, p0, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;->contentType:Ljava/lang/String;

    return-object v0
.end method

.method public getAsWithDecodingNeeded()Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;
    .locals 0

    return-object p0
.end method

.method public getAsWithResult()Lio/noties/markwon/image/ImageItem$WithResult;
    .locals 1

    .line 146
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public hasDecodingNeeded()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public hasResult()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public inputStream()Ljava/io/InputStream;
    .locals 1

    .line 130
    iget-object v0, p0, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;->inputStream:Ljava/io/InputStream;

    return-object v0
.end method
