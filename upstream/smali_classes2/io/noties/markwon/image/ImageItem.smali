.class public abstract Lio/noties/markwon/image/ImageItem;
.super Ljava/lang/Object;
.source "ImageItem.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;,
        Lio/noties/markwon/image/ImageItem$WithResult;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/noties/markwon/image/ImageItem$1;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Lio/noties/markwon/image/ImageItem;-><init>()V

    return-void
.end method

.method public static withDecodingNeeded(Ljava/lang/String;Ljava/io/InputStream;)Lio/noties/markwon/image/ImageItem;
    .locals 2

    .line 38
    new-instance v0, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;-><init>(Ljava/lang/String;Ljava/io/InputStream;Lio/noties/markwon/image/ImageItem$1;)V

    return-object v0
.end method

.method public static withResult(Landroid/graphics/drawable/Drawable;)Lio/noties/markwon/image/ImageItem;
    .locals 2

    .line 24
    new-instance v0, Lio/noties/markwon/image/ImageItem$WithResult;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lio/noties/markwon/image/ImageItem$WithResult;-><init>(Landroid/graphics/drawable/Drawable;Lio/noties/markwon/image/ImageItem$1;)V

    return-object v0
.end method


# virtual methods
.method public abstract getAsWithDecodingNeeded()Lio/noties/markwon/image/ImageItem$WithDecodingNeeded;
.end method

.method public abstract getAsWithResult()Lio/noties/markwon/image/ImageItem$WithResult;
.end method

.method public abstract hasDecodingNeeded()Z
.end method

.method public abstract hasResult()Z
.end method
