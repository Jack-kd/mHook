.class public Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;
.super Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;
.source "AlphaSlider.java"


# instance fields
.field private alphaPatternPaint:Landroid/graphics/Paint;

.field private barPaint:Landroid/graphics/Paint;

.field private clearingStroke:Landroid/graphics/Paint;

.field public color:I

.field private colorPicker:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

.field private solid:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 28
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;-><init>(Landroid/content/Context;)V

    .line 20
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->alphaPatternPaint:Landroid/graphics/Paint;

    .line 21
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->barPaint:Landroid/graphics/Paint;

    .line 22
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->solid:Landroid/graphics/Paint;

    .line 23
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->xPerMode(Landroid/graphics/PorterDuff$Mode;)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->clearingStroke:Landroid/graphics/Paint;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 20
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->alphaPatternPaint:Landroid/graphics/Paint;

    .line 21
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->barPaint:Landroid/graphics/Paint;

    .line 22
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->solid:Landroid/graphics/Paint;

    .line 23
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->xPerMode(Landroid/graphics/PorterDuff$Mode;)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->clearingStroke:Landroid/graphics/Paint;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 20
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->alphaPatternPaint:Landroid/graphics/Paint;

    .line 21
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->barPaint:Landroid/graphics/Paint;

    .line 22
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->solid:Landroid/graphics/Paint;

    .line 23
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->color(I)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    sget-object p2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->xPerMode(Landroid/graphics/PorterDuff$Mode;)Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->clearingStroke:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method protected createBitmaps()V
    .locals 2

    .line 41
    invoke-super {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AbsCustomSlider;->createBitmaps()V

    .line 42
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->alphaPatternPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->barHeight:I

    div-int/lit8 v1, v1, 0x2

    invoke-static {v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->createAlphaPatternShader(I)Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method protected drawBar(Landroid/graphics/Canvas;)V
    .locals 12

    .line 47
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    .line 48
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    int-to-float v5, v0

    int-to-float v6, v1

    .line 50
    iget-object v7, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->alphaPatternPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 51
    div-int/lit16 p1, v0, 0x100

    const/4 v1, 0x2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 v1, 0x0

    :goto_0
    if-gt v1, v0, :cond_0

    int-to-float v7, v1

    add-int/lit8 v3, v0, -0x1

    int-to-float v3, v3

    div-float v3, v7, v3

    .line 54
    iget-object v4, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->barPaint:Landroid/graphics/Paint;

    iget v5, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->color:I

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 55
    iget-object v4, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->barPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x437f0000    # 255.0f

    mul-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    add-int/2addr v1, p1

    int-to-float v9, v1

    .line 56
    iget-object v11, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->barPaint:Landroid/graphics/Paint;

    const/4 v8, 0x0

    move v10, v6

    move-object v6, v2

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v6, v10

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected drawHandle(Landroid/graphics/Canvas;FF)V
    .locals 3

    .line 69
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->solid:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->color:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 70
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->solid:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->value:F

    const/high16 v2, 0x437f0000    # 255.0f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 71
    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->handleRadius:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->clearingStroke:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 72
    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->value:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    const/high16 v1, 0x3f400000    # 0.75f

    if-gez v0, :cond_0

    .line 73
    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->handleRadius:I

    int-to-float v0, v0

    mul-float/2addr v0, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->alphaPatternPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 75
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->handleRadius:I

    int-to-float v0, v0

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->solid:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, v0, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onValueChanged(F)V
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->colorPicker:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    if-eqz v0, :cond_0

    .line 63
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;->setAlphaValue(F)V

    :cond_0
    return-void
.end method

.method public setColor(I)V
    .locals 0

    .line 83
    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->color:I

    .line 84
    invoke-static {p1}, Lcom/tamsiree/rxkit/RxImageTool;->getAlphaPercent(I)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->value:F

    .line 85
    iget-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->bar:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_0

    .line 86
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->updateBar()V

    .line 87
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->invalidate()V

    :cond_0
    return-void
.end method

.method public setColorPicker(Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/tamsiree/rxui/view/colorpicker/slider/AlphaSlider;->colorPicker:Lcom/tamsiree/rxui/view/colorpicker/ColorPickerView;

    return-void
.end method
