.class public final Lcom/tamsiree/rxkit/photomagic/Engine;
.super Ljava/lang/Object;
.source "Engine.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEngine.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Engine.kt\ncom/tamsiree/rxkit/photomagic/Engine\n*L\n1#1,95:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0000\u0018\u00002\u00020\u0001B\u0015\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0006\u0010\u000c\u001a\u00020\u0005J\u0008\u0010\r\u001a\u00020\nH\u0002J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000fH\u0002R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/photomagic/Engine;",
        "",
        "srcImg",
        "",
        "tagImg",
        "Ljava/io/File;",
        "(Ljava/lang/String;Ljava/io/File;)V",
        "srcExif",
        "Landroidx/exifinterface/media/ExifInterface;",
        "srcHeight",
        "",
        "srcWidth",
        "compress",
        "computeSize",
        "rotatingImage",
        "Landroid/graphics/Bitmap;",
        "bitmap",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private srcExif:Landroidx/exifinterface/media/ExifInterface;

.field private srcHeight:I

.field private final srcImg:Ljava/lang/String;

.field private srcWidth:I

.field private final tagImg:Ljava/io/File;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/io/File;)V
    .locals 1

    const-string v0, "srcImg"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tagImg"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    invoke-static {p1}, Lcom/tamsiree/rxkit/photomagic/Checker;->isJPG(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    new-instance v0, Landroidx/exifinterface/media/ExifInterface;

    invoke-direct {v0, p1}, Landroidx/exifinterface/media/ExifInterface;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcExif:Landroidx/exifinterface/media/ExifInterface;

    .line 86
    :cond_0
    iput-object p2, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->tagImg:Ljava/io/File;

    .line 87
    iput-object p1, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcImg:Ljava/lang/String;

    .line 88
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x1

    .line 89
    iput-boolean v0, p2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 90
    iput v0, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 91
    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 92
    iget p1, p2, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iput p1, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcWidth:I

    .line 93
    iget p1, p2, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iput p1, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcHeight:I

    return-void
.end method

.method private final computeSize()I
    .locals 9

    .line 26
    iget v0, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcWidth:I

    rem-int/lit8 v1, v0, 0x2

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    iput v0, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcWidth:I

    .line 27
    iget v1, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcHeight:I

    rem-int/lit8 v3, v1, 0x2

    if-ne v3, v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    :cond_1
    iput v1, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcHeight:I

    .line 28
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 29
    iget v1, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcWidth:I

    iget v3, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcHeight:I

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    int-to-float v3, v0

    div-float/2addr v1, v3

    int-to-float v3, v2

    cmpg-float v3, v1, v3

    const-wide/high16 v4, 0x3fe2000000000000L    # 0.5625

    const/4 v6, 0x2

    if-gtz v3, :cond_8

    float-to-double v7, v1

    cmpl-double v3, v7, v4

    if-lez v3, :cond_8

    const/16 v1, 0x680

    if-ge v0, v1, :cond_2

    return v6

    :cond_2
    if-le v1, v0, :cond_3

    goto :goto_0

    :cond_3
    const/16 v1, 0x137d

    if-lt v1, v0, :cond_4

    const/4 v0, 0x4

    return v0

    :cond_4
    :goto_0
    const/16 v1, 0x137f

    if-le v1, v0, :cond_5

    goto :goto_1

    :cond_5
    const/16 v1, 0x27ff

    if-lt v1, v0, :cond_6

    const/16 v0, 0x8

    return v0

    .line 39
    :cond_6
    :goto_1
    div-int/lit16 v0, v0, 0x500

    if-nez v0, :cond_7

    return v6

    :cond_7
    add-int/2addr v0, v2

    return v0

    :cond_8
    float-to-double v7, v1

    cmpg-double v1, v7, v4

    if-gtz v1, :cond_a

    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    cmpl-double v1, v7, v3

    if-lez v1, :cond_a

    .line 42
    div-int/lit16 v0, v0, 0x500

    if-nez v0, :cond_9

    return v6

    :cond_9
    add-int/2addr v0, v2

    return v0

    :cond_a
    int-to-double v0, v0

    const-wide/high16 v3, 0x4094000000000000L    # 1280.0

    div-double/2addr v3, v7

    div-double/2addr v0, v3

    .line 44
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    add-int/2addr v0, v2

    return v0
.end method

.method private final rotatingImage(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 8

    .line 49
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcExif:Landroidx/exifinterface/media/ExifInterface;

    if-nez v0, :cond_0

    return-object p1

    .line 52
    :cond_0
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    .line 54
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcExif:Landroidx/exifinterface/media/ExifInterface;

    if-nez v0, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    const-string v1, "Orientation"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroidx/exifinterface/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4

    const/4 v1, 0x6

    if-eq v0, v1, :cond_3

    const/16 v1, 0x8

    if-eq v0, v1, :cond_2

    const/4 v0, 0x0

    goto :goto_0

    :cond_2
    const/16 v0, 0x10e

    goto :goto_0

    :cond_3
    const/16 v0, 0x5a

    goto :goto_0

    :cond_4
    const/16 v0, 0xb4

    :goto_0
    int-to-float v0, v0

    .line 61
    invoke-virtual {v6, v0}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 62
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v7, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v7}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    const-string v0, "Bitmap.createBitmap(bitm\u2026map.height, matrix, true)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public final compress()Ljava/io/File;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 67
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 68
    invoke-direct {p0}, Lcom/tamsiree/rxkit/photomagic/Engine;->computeSize()I

    move-result v1

    iput v1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 69
    iget-object v1, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->srcImg:Ljava/lang/String;

    invoke-static {v1, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 70
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 71
    const-string v2, "tagBitmap"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/tamsiree/rxkit/photomagic/Engine;->rotatingImage(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 72
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x23

    move-object v4, v1

    check-cast v4, Ljava/io/OutputStream;

    invoke-virtual {v0, v2, v3, v4}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 73
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    .line 74
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->tagImg:Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 75
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/FileOutputStream;->write([B)V

    .line 76
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 77
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 78
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 79
    iget-object v0, p0, Lcom/tamsiree/rxkit/photomagic/Engine;->tagImg:Ljava/io/File;

    return-object v0
.end method
