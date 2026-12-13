.class public Lio/noties/markwon/image/DefaultMediaDecoder;
.super Lio/noties/markwon/image/MediaDecoder;
.source "DefaultMediaDecoder.java"


# instance fields
.field private final resources:Landroid/content/res/Resources;


# direct methods
.method constructor <init>(Landroid/content/res/Resources;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lio/noties/markwon/image/MediaDecoder;-><init>()V

    .line 42
    iput-object p1, p0, Lio/noties/markwon/image/DefaultMediaDecoder;->resources:Landroid/content/res/Resources;

    return-void
.end method

.method public static create()Lio/noties/markwon/image/DefaultMediaDecoder;
    .locals 2

    .line 30
    new-instance v0, Lio/noties/markwon/image/DefaultMediaDecoder;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1}, Lio/noties/markwon/image/DefaultMediaDecoder;-><init>(Landroid/content/res/Resources;)V

    return-object v0
.end method

.method public static create(Landroid/content/res/Resources;)Lio/noties/markwon/image/DefaultMediaDecoder;
    .locals 1

    .line 35
    new-instance v0, Lio/noties/markwon/image/DefaultMediaDecoder;

    invoke-direct {v0, p0}, Lio/noties/markwon/image/DefaultMediaDecoder;-><init>(Landroid/content/res/Resources;)V

    return-object v0
.end method


# virtual methods
.method public decode(Ljava/lang/String;Ljava/io/InputStream;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 52
    :try_start_0
    invoke-static {p2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    new-instance p2, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v0, p0, Lio/noties/markwon/image/DefaultMediaDecoder;->resources:Landroid/content/res/Resources;

    invoke-direct {p2, v0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object p2

    :catchall_0
    move-exception p1

    .line 54
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "Exception decoding input-stream"

    invoke-direct {p2, v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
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

    .line 63
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
