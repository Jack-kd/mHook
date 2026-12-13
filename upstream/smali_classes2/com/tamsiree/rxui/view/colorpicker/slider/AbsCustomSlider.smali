.class public abstract Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;
.super Landroid/view/View;
.source "AbsCustomSlider.java"


# instance fields
.field protected bar:Landroid/graphics/Bitmap;

.field protected barCanvas:Landroid/graphics/Canvas;

.field protected barHeight:I

.field protected barOffsetX:I

.field protected bitmap:Landroid/graphics/Bitmap;

.field protected bitmapCanvas:Landroid/graphics/Canvas;

.field protected handleRadius:I

.field protected onValueChangedListener:Lcom/tamsiree/rxui/view/colorpicker/slider/OnValueChangedListener;

.field protected value:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x14

    .line 27
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->handleRadius:I

    const/4 p1, 0x5

    .line 28
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->barHeight:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->value:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0x14

    .line 27
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->handleRadius:I

    const/4 p1, 0x5

    .line 28
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->barHeight:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->value:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p1, 0x14

    .line 27
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->handleRadius:I

    const/4 p1, 0x5

    .line 28
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->barHeight:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->value:F

    return-void
.end method


# virtual methods
.method protected createBitmaps()V
    .locals 5

    .line 56
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->getWidth()I

    move-result v0

    .line 57
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->getHeight()I

    move-result v1

    .line 58
    iget v2, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->barOffsetX:I

    mul-int/lit8 v2, v2, 0x2

    sub-int v2, v0, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->barHeight:I

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bar:Landroid/graphics/Bitmap;

    .line 59
    new-instance v2, Landroid/graphics/Canvas;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bar:Landroid/graphics/Bitmap;

    invoke-direct {v2, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->barCanvas:Landroid/graphics/Canvas;

    .line 61
    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-ne v2, v0, :cond_1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-eq v2, v1, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 62
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bitmap:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_2

    .line 63
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    .line 65
    :cond_2
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bitmap:Landroid/graphics/Bitmap;

    .line 66
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bitmapCanvas:Landroid/graphics/Canvas;

    return-void
.end method

.method protected abstract drawBar(Landroid/graphics/Canvas;)V
.end method

.method protected abstract drawHandle(Landroid/graphics/Canvas;FF)V
.end method

.method protected getDimension(I)I
    .locals 1

    .line 161
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    return p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 72
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 73
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bar:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bitmapCanvas:Landroid/graphics/Canvas;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 74
    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 75
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bitmapCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bar:Landroid/graphics/Bitmap;

    iget v2, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->barOffsetX:I

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->getHeight()I

    move-result v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bar:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 77
    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->handleRadius:I

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->value:F

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->getWidth()I

    move-result v2

    iget v3, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->handleRadius:I

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 78
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    .line 79
    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bitmapCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p0, v2, v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->drawHandle(Landroid/graphics/Canvas;FF)V

    .line 80
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v1, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 98
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 99
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    const/4 v2, 0x0

    const/high16 v3, -0x80000000

    if-eq v0, v3, :cond_1

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_0

    move p1, v2

    goto :goto_0

    .line 109
    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    goto :goto_0

    .line 106
    :cond_1
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 115
    :cond_2
    :goto_0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    if-eq v0, v3, :cond_4

    if-eqz v0, :cond_5

    if-eq v0, v1, :cond_3

    move p2, v2

    goto :goto_1

    .line 125
    :cond_3
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    goto :goto_1

    .line 122
    :cond_4
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 131
    :cond_5
    :goto_1
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 92
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 93
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->updateBar()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 136
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    if-eq v0, v1, :cond_0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    goto :goto_0

    .line 148
    :cond_0
    iget p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->value:F

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->onValueChanged(F)V

    .line 149
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->onValueChangedListener:Lcom/tamsiree/rxui/view/colorpicker/slider/OnValueChangedListener;

    if-eqz p1, :cond_1

    .line 150
    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->value:F

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/colorpicker/slider/OnValueChangedListener;->onValueChanged(F)V

    .line 152
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->invalidate()V

    goto :goto_0

    .line 139
    :cond_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bar:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_3

    .line 140
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->barOffsetX:I

    int-to-float v0, v0

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bar:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->value:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 141
    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->value:F

    .line 142
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->onValueChanged(F)V

    .line 143
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->invalidate()V

    :cond_3
    :goto_0
    return v1
.end method

.method protected abstract onValueChanged(F)V
.end method

.method public setOnValueChangedListener(Lcom/tamsiree/rxui/view/colorpicker/slider/OnValueChangedListener;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->onValueChangedListener:Lcom/tamsiree/rxui/view/colorpicker/slider/OnValueChangedListener;

    return-void
.end method

.method protected updateBar()V
    .locals 1

    .line 44
    sget v0, Lcom/tamsiree/rxui/R$dimen;->default_slider_handler_radius:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->getDimension(I)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->handleRadius:I

    .line 45
    sget v0, Lcom/tamsiree/rxui/R$dimen;->default_slider_bar_height:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->getDimension(I)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->barHeight:I

    .line 46
    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->handleRadius:I

    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->barOffsetX:I

    .line 48
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->bar:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 49
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->createBitmaps()V

    .line 51
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->barCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->drawBar(Landroid/graphics/Canvas;)V

    .line 52
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->invalidate()V

    return-void
.end method
