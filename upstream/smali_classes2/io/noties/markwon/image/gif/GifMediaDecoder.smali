.class public Lio/noties/markwon/image/gif/GifMediaDecoder;
.super Lio/noties/markwon/image/MediaDecoder;
.source "GifMediaDecoder.java"


# static fields
.field public static final CONTENT_TYPE:Ljava/lang/String; = "image/gif"


# instance fields
.field private final autoPlayGif:Z


# direct methods
.method protected constructor <init>(Z)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lio/noties/markwon/image/MediaDecoder;-><init>()V

    .line 43
    iput-boolean p1, p0, Lio/noties/markwon/image/gif/GifMediaDecoder;->autoPlayGif:Z

    .line 46
    invoke-static {}, Lio/noties/markwon/image/gif/GifMediaDecoder;->validate()V

    return-void
.end method

.method public static create()Lio/noties/markwon/image/gif/GifMediaDecoder;
    .locals 1

    const/4 v0, 0x1

    .line 32
    invoke-static {v0}, Lio/noties/markwon/image/gif/GifMediaDecoder;->create(Z)Lio/noties/markwon/image/gif/GifMediaDecoder;

    move-result-object v0

    return-object v0
.end method

.method public static create(Z)Lio/noties/markwon/image/gif/GifMediaDecoder;
    .locals 1

    .line 37
    new-instance v0, Lio/noties/markwon/image/gif/GifMediaDecoder;

    invoke-direct {v0, p0}, Lio/noties/markwon/image/gif/GifMediaDecoder;-><init>(Z)V

    return-object v0
.end method

.method protected static readBytes(Ljava/io/InputStream;)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 87
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 89
    new-array v2, v1, [B

    :goto_0
    const/4 v3, 0x0

    .line 91
    invoke-virtual {p0, v2, v3, v1}, Ljava/io/InputStream;->read([BII)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_0

    .line 92
    invoke-virtual {v0, v2, v3, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 94
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static validate()V
    .locals 2

    .line 98
    invoke-static {}, Lio/noties/markwon/image/gif/GifSupport;->hasGifSupport()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 99
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {}, Lio/noties/markwon/image/gif/GifSupport;->missingMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public decode(Ljava/lang/String;Ljava/io/InputStream;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 55
    :try_start_0
    invoke-static {p2}, Lio/noties/markwon/image/gif/GifMediaDecoder;->readBytes(Ljava/io/InputStream;)[B

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 62
    :try_start_1
    invoke-virtual {p0, p1}, Lio/noties/markwon/image/gif/GifMediaDecoder;->newGifDrawable([B)Lpl/droidsonroids/gif/GifDrawable;

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 67
    iget-boolean p2, p0, Lio/noties/markwon/image/gif/GifMediaDecoder;->autoPlayGif:Z

    if-nez p2, :cond_0

    .line 68
    invoke-virtual {p1}, Lpl/droidsonroids/gif/GifDrawable;->pause()V

    :cond_0
    return-object p1

    :catch_0
    move-exception p1

    .line 64
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "Exception creating GifDrawable"

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    :catch_1
    move-exception p1

    .line 57
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot read GIF input-stream"

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method

.method protected newGifDrawable([B)Lpl/droidsonroids/gif/GifDrawable;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 82
    new-instance v0, Lpl/droidsonroids/gif/GifDrawable;

    invoke-direct {v0, p1}, Lpl/droidsonroids/gif/GifDrawable;-><init>([B)V

    return-object v0
.end method

.method public supportedTypes()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 77
    const-string v0, "image/gif"

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
