.class public Lio/noties/markwon/image/svg/SvgPictureMediaDecoder;
.super Lio/noties/markwon/image/MediaDecoder;
.source "SvgPictureMediaDecoder.java"


# static fields
.field public static final CONTENT_TYPE:Ljava/lang/String; = "image/svg+xml"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Lio/noties/markwon/image/MediaDecoder;-><init>()V

    return-void
.end method

.method public static create()Lio/noties/markwon/image/svg/SvgPictureMediaDecoder;
    .locals 1

    .line 28
    new-instance v0, Lio/noties/markwon/image/svg/SvgPictureMediaDecoder;

    invoke-direct {v0}, Lio/noties/markwon/image/svg/SvgPictureMediaDecoder;-><init>()V

    return-object v0
.end method


# virtual methods
.method public decode(Ljava/lang/String;Ljava/io/InputStream;)Landroid/graphics/drawable/Drawable;
    .locals 1

    .line 37
    :try_start_0
    invoke-static {p2}, Lcom/caverock/androidsvg/SVG;->getFromInputStream(Ljava/io/InputStream;)Lcom/caverock/androidsvg/SVG;

    move-result-object p1
    :try_end_0
    .catch Lcom/caverock/androidsvg/SVGParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    invoke-virtual {p1}, Lcom/caverock/androidsvg/SVG;->renderToPicture()Landroid/graphics/Picture;

    move-result-object p1

    .line 43
    new-instance p2, Landroid/graphics/drawable/PictureDrawable;

    invoke-direct {p2, p1}, Landroid/graphics/drawable/PictureDrawable;-><init>(Landroid/graphics/Picture;)V

    return-object p2

    :catch_0
    move-exception p1

    .line 39
    new-instance p2, Ljava/lang/IllegalStateException;

    const-string v0, "Exception decoding SVG"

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

    .line 49
    const-string v0, "image/svg+xml"

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
