.class public Lio/noties/markwon/image/svg/SvgMediaDecoder;
.super Lio/noties/markwon/image/MediaDecoder;
.source "SvgMediaDecoder.java"


# static fields
.field public static final CONTENT_TYPE:Ljava/lang/String; = "image/svg+xml"


# instance fields
.field private final resources:Landroid/content/res/Resources;


# direct methods
.method constructor <init>(Landroid/content/res/Resources;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lio/noties/markwon/image/MediaDecoder;-><init>()V

    .line 46
    iput-object p1, p0, Lio/noties/markwon/image/svg/SvgMediaDecoder;->resources:Landroid/content/res/Resources;

    .line 49
    invoke-static {}, Lio/noties/markwon/image/svg/SvgMediaDecoder;->validate()V

    return-void
.end method

.method public static create()Lio/noties/markwon/image/svg/SvgMediaDecoder;
    .locals 1

    .line 34
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0}, Lio/noties/markwon/image/svg/SvgMediaDecoder;->create(Landroid/content/res/Resources;)Lio/noties/markwon/image/svg/SvgMediaDecoder;

    move-result-object v0

    return-object v0
.end method

.method public static create(Landroid/content/res/Resources;)Lio/noties/markwon/image/svg/SvgMediaDecoder;
    .locals 1

    .line 39
    new-instance v0, Lio/noties/markwon/image/svg/SvgMediaDecoder;

    invoke-direct {v0, p0}, Lio/noties/markwon/image/svg/SvgMediaDecoder;-><init>(Landroid/content/res/Resources;)V

    return-object v0
.end method

.method private static validate()V
    .locals 2

    .line 85
    invoke-static {}, Lio/noties/markwon/image/svg/SvgSupport;->hasSvgSupport()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 86
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-static {}, Lio/noties/markwon/image/svg/SvgSupport;->missingMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public decode(Ljava/lang/String;Ljava/io/InputStream;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 58
    :try_start_0
    invoke-static {p2}, Lcom/caverock/androidsvg/SVG;->getFromInputStream(Ljava/io/InputStream;)Lcom/caverock/androidsvg/SVG;

    move-result-object p1
    :try_end_0
    .catch Lcom/caverock/androidsvg/SVGParseException; {:try_start_0 .. :try_end_0} :catch_0

    .line 63
    invoke-virtual {p1}, Lcom/caverock/androidsvg/SVG;->getDocumentWidth()F

    move-result p2

    .line 64
    invoke-virtual {p1}, Lcom/caverock/androidsvg/SVG;->getDocumentHeight()F

    move-result v0

    .line 65
    iget-object v1, p0, Lio/noties/markwon/image/svg/SvgMediaDecoder;->resources:Landroid/content/res/Resources;

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p2, v1

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr p2, v2

    float-to-int p2, p2

    mul-float/2addr v0, v1

    add-float/2addr v0, v2

    float-to-int v0, v0

    .line 70
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 71
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 72
    invoke-virtual {v0, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 73
    invoke-virtual {p1, v0}, Lcom/caverock/androidsvg/SVG;->renderToCanvas(Landroid/graphics/Canvas;)V

    .line 75
    new-instance p1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v0, p0, Lio/noties/markwon/image/svg/SvgMediaDecoder;->resources:Landroid/content/res/Resources;

    invoke-direct {p1, v0, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object p1

    :catch_0
    move-exception p1

    .line 60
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

    .line 81
    const-string v0, "image/svg+xml"

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
