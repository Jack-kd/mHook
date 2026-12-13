.class public Lcom/rance/library/Blur;
.super Ljava/lang/Object;
.source "Blur.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rance/library/Blur$Callback;
    }
.end annotation


# static fields
.field private static final PASSES:I = 0x3

.field private static final SCALE:F = 0.4f


# instance fields
.field private blurThread:Ljava/lang/Thread;

.field private callback:Lcom/rance/library/Blur$Callback;

.field private context:Landroid/content/Context;

.field private inBitmap:Landroid/graphics/Bitmap;

.field private radius:F


# direct methods
.method static bridge synthetic -$$Nest$fgetcallback(Lcom/rance/library/Blur;)Lcom/rance/library/Blur$Callback;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/Blur;->callback:Lcom/rance/library/Blur$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcontext(Lcom/rance/library/Blur;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/Blur;->context:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetinBitmap(Lcom/rance/library/Blur;)Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/Blur;->inBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetradius(Lcom/rance/library/Blur;)F
    .locals 0

    iget p0, p0, Lcom/rance/library/Blur;->radius:F

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetBlurBitmap(Lcom/rance/library/Blur;Landroid/content/Context;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/rance/library/Blur;->getBlurBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    invoke-direct {p0}, Lcom/rance/library/Blur;->initThread()V

    return-void
.end method

.method private static blurHorizontal([I[IIII)V
    .locals 11

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p3, :cond_4

    mul-int v2, v1, p2

    move v3, v0

    :goto_1
    if-ge v3, p2, :cond_3

    neg-int v4, p4

    move v5, v0

    move v6, v5

    move v7, v6

    move v8, v7

    :goto_2
    if-gt v4, p4, :cond_2

    add-int v9, v3, v4

    if-ltz v9, :cond_1

    if-lt v9, p2, :cond_0

    goto :goto_3

    :cond_0
    add-int/2addr v9, v2

    .line 106
    aget v9, p0, v9

    shr-int/lit8 v10, v9, 0x10

    and-int/lit16 v10, v10, 0xff

    add-int/2addr v5, v10

    shr-int/lit8 v10, v9, 0x8

    and-int/lit16 v10, v10, 0xff

    add-int/2addr v7, v10

    and-int/lit16 v9, v9, 0xff

    add-int/2addr v8, v9

    add-int/lit8 v6, v6, 0x1

    :cond_1
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_2
    add-int v4, v2, v3

    .line 112
    div-int/2addr v5, v6

    shl-int/lit8 v5, v5, 0x10

    const/high16 v9, -0x1000000

    or-int/2addr v5, v9

    div-int/2addr v7, v6

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v5, v7

    div-int/2addr v8, v6

    or-int/2addr v5, v8

    aput v5, p1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private static blurVertical([I[IIII)V
    .locals 10

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p2, :cond_4

    move v2, v0

    :goto_1
    if-ge v2, p3, :cond_3

    neg-int v3, p4

    move v4, v0

    move v5, v4

    move v6, v5

    move v7, v6

    :goto_2
    if-gt v3, p4, :cond_2

    add-int v8, v2, v3

    if-ltz v8, :cond_1

    if-lt v8, p3, :cond_0

    goto :goto_3

    :cond_0
    mul-int/2addr v8, p2

    add-int/2addr v8, v1

    .line 129
    aget v8, p0, v8

    shr-int/lit8 v9, v8, 0x10

    and-int/lit16 v9, v9, 0xff

    add-int/2addr v4, v9

    shr-int/lit8 v9, v8, 0x8

    and-int/lit16 v9, v9, 0xff

    add-int/2addr v6, v9

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v7, v8

    add-int/lit8 v5, v5, 0x1

    :cond_1
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_2
    mul-int v3, v2, p2

    add-int/2addr v3, v1

    .line 135
    div-int/2addr v4, v5

    shl-int/lit8 v4, v4, 0x10

    const/high16 v8, -0x1000000

    or-int/2addr v4, v8

    div-int/2addr v6, v5

    shl-int/lit8 v6, v6, 0x8

    or-int/2addr v4, v6

    div-int/2addr v7, v5

    or-int/2addr v4, v7

    aput v4, p1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private static boxBlur(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 9

    .line 78
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 79
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    mul-int v0, v3, v7

    .line 80
    new-array v1, v0, [I

    .line 81
    new-array v8, v0, [I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move v6, v3

    move-object v0, p0

    .line 82
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 p0, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge p0, v2, :cond_0

    .line 87
    invoke-static {v1, v8, v3, v7, p1}, Lcom/rance/library/Blur;->blurHorizontal([I[IIII)V

    .line 88
    invoke-static {v8, v1, v3, v7, p1}, Lcom/rance/library/Blur;->blurVertical([I[IIII)V

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 91
    :cond_0
    invoke-static {v0}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move v6, v3

    .line 92
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v0
.end method

.method private getBlurBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .locals 2

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 66
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    int-to-float p1, p1

    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 67
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x0

    .line 69
    invoke-static {p2, p1, v0, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v0, 0x1

    .line 70
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-static {p1, p3}, Lcom/rance/library/Blur;->boxBlur(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object p3

    if-eq p1, p3, :cond_0

    if-eq p1, p2, :cond_0

    .line 72
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    return-object p3

    .line 63
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "have not called setParams() before call execute()"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private initThread()V
    .locals 2

    .line 32
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/rance/library/Blur$1;

    invoke-direct {v1, p0}, Lcom/rance/library/Blur$1;-><init>(Lcom/rance/library/Blur;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/rance/library/Blur;->blurThread:Ljava/lang/Thread;

    return-void
.end method


# virtual methods
.method public execute()V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/rance/library/Blur;->blurThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->run()V

    return-void
.end method

.method public setParams(Lcom/rance/library/Blur$Callback;Landroid/content/Context;Landroid/graphics/Bitmap;F)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/rance/library/Blur;->callback:Lcom/rance/library/Blur$Callback;

    .line 51
    iput-object p2, p0, Lcom/rance/library/Blur;->context:Landroid/content/Context;

    .line 52
    iput-object p3, p0, Lcom/rance/library/Blur;->inBitmap:Landroid/graphics/Bitmap;

    .line 53
    iput p4, p0, Lcom/rance/library/Blur;->radius:F

    return-void
.end method
