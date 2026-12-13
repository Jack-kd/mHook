.class public Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;
.super Lio/noties/markwon/image/MediaDecoder;
.source "DefaultDownScalingMediaDecoder.java"


# instance fields
.field private final maxHeight:I

.field private final maxWidth:I

.field private final resources:Landroid/content/res/Resources;


# direct methods
.method private constructor <init>(Landroid/content/res/Resources;II)V
    .locals 0

    .line 57
    invoke-direct {p0}, Lio/noties/markwon/image/MediaDecoder;-><init>()V

    .line 58
    iput-object p1, p0, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->resources:Landroid/content/res/Resources;

    .line 59
    iput p2, p0, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->maxWidth:I

    .line 60
    iput p3, p0, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->maxHeight:I

    return-void
.end method

.method private static calculateInSampleSize(II)I
    .locals 2

    .line 176
    div-int/lit8 p0, p0, 0x2

    const/4 v0, 0x1

    .line 177
    :goto_0
    div-int v1, p0, v0

    if-le v1, p1, :cond_0

    mul-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    return v0
.end method

.method private static calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I
    .locals 4

    .line 152
    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 153
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez p1, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    if-lez p2, :cond_1

    move v1, v2

    :cond_1
    if-eqz v3, :cond_2

    if-eqz v1, :cond_2

    .line 161
    invoke-static {v0, p1}, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->calculateInSampleSize(II)I

    move-result p1

    invoke-static {p0, p2}, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->calculateInSampleSize(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_2
    if-eqz v3, :cond_3

    .line 163
    invoke-static {v0, p1}, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->calculateInSampleSize(II)I

    move-result p0

    return p0

    :cond_3
    if-eqz v1, :cond_4

    .line 165
    invoke-static {p0, p2}, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->calculateInSampleSize(II)I

    move-result p0

    return p0

    :cond_4
    return v2
.end method

.method public static create(II)Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;
    .locals 1

    .line 41
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, p0, p1}, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->create(Landroid/content/res/Resources;II)Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;

    move-result-object p0

    return-object p0
.end method

.method public static create(Landroid/content/res/Resources;II)Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;
    .locals 1

    .line 50
    new-instance v0, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;

    invoke-direct {v0, p0, p1, p2}, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;-><init>(Landroid/content/res/Resources;II)V

    return-object v0
.end method

.method private static decode(Ljava/io/File;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    .locals 1

    .line 127
    invoke-static {p0}, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->readFile(Ljava/io/File;)Ljava/io/InputStream;

    move-result-object p0

    const/4 v0, 0x0

    .line 130
    :try_start_0
    invoke-static {p0, v0, p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 133
    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    return-object p1

    :catchall_0
    move-exception p1

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 137
    :catch_1
    throw p1
.end method

.method private static readFile(Ljava/io/File;)Ljava/io/InputStream;
    .locals 2

    .line 144
    :try_start_0
    new-instance v0, Ljava/io/BufferedInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 146
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static writeToTempFile(Ljava/io/InputStream;)Ljava/io/File;
    .locals 5

    .line 94
    :try_start_0
    const-string v0, "markwon"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_4

    .line 101
    :try_start_1
    new-instance v1, Ljava/io/BufferedOutputStream;

    new-instance v2, Ljava/io/FileOutputStream;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-direct {v1, v2}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_3

    const/16 v2, 0x2000

    .line 106
    new-array v2, v2, [B

    .line 109
    :goto_0
    :try_start_2
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    .line 110
    invoke-virtual {v1, v2, v3, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 116
    :cond_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    return-object v0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    .line 113
    :try_start_4
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 116
    :goto_1
    :try_start_5
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    .line 120
    :catch_2
    throw p0

    :catch_3
    move-exception p0

    .line 103
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0

    :catch_4
    move-exception p0

    .line 96
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method


# virtual methods
.method public decode(Ljava/lang/String;Ljava/io/InputStream;)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 68
    invoke-static {p2}, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->writeToTempFile(Ljava/io/InputStream;)Ljava/io/File;

    move-result-object p1

    .line 71
    :try_start_0
    new-instance p2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x1

    .line 72
    iput-boolean v0, p2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 75
    invoke-static {p1, p2}, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->decode(Ljava/io/File;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 77
    iget v0, p0, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->maxWidth:I

    iget v1, p0, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->maxHeight:I

    invoke-static {p2, v0, v1}, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->calculateInSampleSize(Landroid/graphics/BitmapFactory$Options;II)I

    move-result v0

    iput v0, p2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p2, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 80
    invoke-static {p1, p2}, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->decode(Ljava/io/File;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 82
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v1, p0, Lio/noties/markwon/image/DefaultDownScalingMediaDecoder;->resources:Landroid/content/res/Resources;

    invoke-direct {v0, v1, p2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    return-object v0

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 87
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

    .line 186
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
