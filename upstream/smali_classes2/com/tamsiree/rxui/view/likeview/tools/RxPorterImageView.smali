.class public abstract Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "RxPorterImageView.java"


# static fields
.field private static final PORTER_DUFF_XFERMODE:Landroid/graphics/PorterDuffXfermode;

.field private static final TAG:Ljava/lang/String; = "RxPorterImageView"


# instance fields
.field private drawableBitmap:Landroid/graphics/Bitmap;

.field private drawableCanvas:Landroid/graphics/Canvas;

.field private drawablePaint:Landroid/graphics/Paint;

.field private invalidated:Z

.field private maskBitmap:Landroid/graphics/Bitmap;

.field private maskCanvas:Landroid/graphics/Canvas;

.field private maskPaint:Landroid/graphics/Paint;

.field paintColor:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 24
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v1}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->PORTER_DUFF_XFERMODE:Landroid/graphics/PorterDuffXfermode;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 35
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;)V

    const v0, -0x777778

    .line 25
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->paintColor:I

    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->invalidated:Z

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 36
    invoke-direct {p0, p1, v0, v1}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->setup(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 40
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const v0, -0x777778

    .line 25
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->paintColor:I

    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->invalidated:Z

    const/4 v0, 0x0

    .line 41
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->setup(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 45
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const v0, -0x777778

    .line 25
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->paintColor:I

    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->invalidated:Z

    .line 46
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->setup(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private createMaskCanvas(IIII)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, p3, :cond_1

    if-eq p2, p4, :cond_0

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    move p3, v0

    :goto_1
    if-lez p1, :cond_4

    if-lez p2, :cond_4

    .line 81
    iget-object p4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->maskCanvas:Landroid/graphics/Canvas;

    if-eqz p4, :cond_3

    if-eqz p3, :cond_2

    goto :goto_2

    :cond_2
    return-void

    .line 82
    :cond_3
    :goto_2
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3}, Landroid/graphics/Canvas;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->maskCanvas:Landroid/graphics/Canvas;

    .line 83
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p3

    iput-object p3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->maskBitmap:Landroid/graphics/Bitmap;

    .line 84
    iget-object p4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->maskCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p4, p3}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 86
    iget-object p3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->maskPaint:Landroid/graphics/Paint;

    invoke-virtual {p3}, Landroid/graphics/Paint;->reset()V

    .line 87
    iget-object p3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->maskCanvas:Landroid/graphics/Canvas;

    iget-object p4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->maskPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, p3, p4, p1, p2}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->paintMaskCanvas(Landroid/graphics/Canvas;Landroid/graphics/Paint;II)V

    .line 89
    new-instance p3, Landroid/graphics/Canvas;

    invoke-direct {p3}, Landroid/graphics/Canvas;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawableCanvas:Landroid/graphics/Canvas;

    .line 90
    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawableBitmap:Landroid/graphics/Bitmap;

    .line 91
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawableCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p2, p1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 92
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawablePaint:Landroid/graphics/Paint;

    .line 93
    iget p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->paintColor:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 94
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->invalidated:Z

    :cond_4
    return-void
.end method

.method private setup(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 50
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->getScaleType()Landroid/widget/ImageView$ScaleType;

    move-result-object p1

    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    if-ne p1, p2, :cond_0

    .line 51
    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 54
    :cond_0
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->maskPaint:Landroid/graphics/Paint;

    const/high16 p2, -0x1000000

    .line 55
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public invalidate()V
    .locals 1

    const/4 v0, 0x1

    .line 68
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->invalidated:Z

    .line 69
    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatImageView;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    const-string v1, "Exception occured while drawing "

    .line 102
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_3

    .line 103
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->getWidth()I

    move-result v0

    int-to-float v5, v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->getHeight()I

    move-result v0

    int-to-float v6, v0

    const/4 v7, 0x0

    const/16 v8, 0x1f

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;I)I

    move-result p1

    .line 105
    :try_start_0
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->invalidated:Z

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 106
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v4, 0x0

    .line 108
    iput-boolean v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->invalidated:Z

    .line 109
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object v5

    if-nez v5, :cond_0

    .line 111
    iget-object v5, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawableCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 113
    :cond_0
    iget-object v6, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawableCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v6}, Landroid/graphics/Canvas;->getSaveCount()I

    move-result v6

    .line 114
    iget-object v7, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawableCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v7}, Landroid/graphics/Canvas;->save()I

    .line 115
    iget-object v7, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawableCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v7, v5}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 116
    iget-object v5, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawableCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v5}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 117
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawableCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v6}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 120
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawablePaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->reset()V

    .line 121
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawablePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 122
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawablePaint:Landroid/graphics/Paint;

    sget-object v4, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->PORTER_DUFF_XFERMODE:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 123
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawableCanvas:Landroid/graphics/Canvas;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->maskBitmap:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawablePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v4, v3, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 127
    :cond_1
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->invalidated:Z

    if-nez v0, :cond_2

    .line 128
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawablePaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 129
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawableBitmap:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawablePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v3, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 135
    :cond_2
    :goto_1
    invoke-virtual {v2, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    .line 132
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->getId()I

    move-result v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 133
    sget-object v3, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->TAG:Ljava/lang/String;

    invoke-static {v3, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :goto_2
    return-void

    .line 135
    :goto_3
    invoke-virtual {v2, p1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 136
    throw v0

    :cond_3
    move-object v2, p1

    .line 138
    invoke-super {p0, v2}, Landroidx/appcompat/widget/AppCompatImageView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    const/16 v0, 0x32

    if-nez p1, :cond_0

    move p1, v0

    :cond_0
    if-nez p2, :cond_1

    move p2, v0

    .line 150
    :cond_1
    invoke-super {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatImageView;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 74
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/appcompat/widget/AppCompatImageView;->onSizeChanged(IIII)V

    .line 75
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->createMaskCanvas(IIII)V

    return-void
.end method

.method protected abstract paintMaskCanvas(Landroid/graphics/Canvas;Landroid/graphics/Paint;II)V
.end method

.method public setSrcColor(I)V
    .locals 1

    .line 59
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->paintColor:I

    .line 60
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, p1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 61
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->drawablePaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 63
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterImageView;->invalidate()V

    :cond_0
    return-void
.end method
