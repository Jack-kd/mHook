.class public Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;
.super Lcom/tamsiree/rxui/view/colorpicker/renderer/AbsColorWheelRenderer;
.source "SimpleColorWheelRenderer.java"


# instance fields
.field private hsv:[F

.field private selectorFill:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/colorpicker/renderer/AbsColorWheelRenderer;-><init>()V

    .line 15
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->selectorFill:Landroid/graphics/Paint;

    const/4 v0, 0x3

    .line 16
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->hsv:[F

    return-void
.end method


# virtual methods
.method public draw()V
    .locals 22

    move-object/from16 v0, p0

    .line 20
    iget-object v1, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->colorCircleList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 22
    iget-object v2, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget-object v2, v2, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->targetCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v2}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 23
    iget-object v3, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget v3, v3, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->density:I

    .line 24
    iget-object v4, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget v4, v4, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->maxRadius:F

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_0
    if-ge v6, v3, :cond_2

    int-to-float v8, v6

    add-int/lit8 v9, v3, -0x1

    int-to-float v9, v9

    div-float/2addr v8, v9

    mul-float/2addr v8, v4

    .line 30
    iget-object v9, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget v9, v9, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->cSize:F

    .line 31
    invoke-virtual {v0, v8, v9}, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->calcTotalCount(FF)I

    move-result v10

    const/4 v11, 0x0

    :goto_1
    if-ge v11, v10, :cond_1

    const-wide v12, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v14, v11

    mul-double/2addr v14, v12

    int-to-double v12, v10

    div-double/2addr v14, v12

    const-wide v16, 0x400921fb54442d18L    # Math.PI

    div-double v12, v16, v12

    add-int/lit8 v18, v6, 0x1

    const/16 v19, 0x2

    const/16 v20, 0x0

    .line 34
    rem-int/lit8 v5, v18, 0x2

    move/from16 v18, v2

    move/from16 v21, v3

    int-to-double v2, v5

    mul-double/2addr v12, v2

    add-double/2addr v14, v12

    float-to-double v2, v8

    .line 35
    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    mul-double/2addr v12, v2

    double-to-float v5, v12

    add-float v5, v18, v5

    .line 36
    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    mul-double/2addr v2, v12

    double-to-float v2, v2

    add-float v2, v18, v2

    .line 37
    iget-object v3, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->hsv:[F

    const-wide v12, 0x4066800000000000L    # 180.0

    mul-double/2addr v14, v12

    div-double v14, v14, v16

    double-to-float v12, v14

    aput v12, v3, v20

    div-float v12, v8, v4

    const/4 v13, 0x1

    .line 38
    aput v12, v3, v13

    .line 39
    iget-object v12, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget v12, v12, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->lightness:F

    aput v12, v3, v19

    .line 40
    iget-object v3, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->selectorFill:Landroid/graphics/Paint;

    iget-object v12, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->hsv:[F

    invoke-static {v12}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v12

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 41
    iget-object v3, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->selectorFill:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->getAlphaValueAsInt()I

    move-result v12

    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 43
    iget-object v3, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget-object v3, v3, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->targetCanvas:Landroid/graphics/Canvas;

    iget-object v12, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget v12, v12, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->strokeWidth:F

    sub-float v12, v9, v12

    iget-object v13, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->selectorFill:Landroid/graphics/Paint;

    invoke-virtual {v3, v5, v2, v12, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    if-lt v7, v1, :cond_0

    .line 46
    iget-object v3, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->colorCircleList:Ljava/util/List;

    new-instance v12, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    iget-object v13, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->hsv:[F

    invoke-direct {v12, v5, v2, v13}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;-><init>(FF[F)V

    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 48
    :cond_0
    iget-object v3, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->colorCircleList:Ljava/util/List;

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    iget-object v12, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/SimpleColorWheelRenderer;->hsv:[F

    invoke-virtual {v3, v5, v2, v12}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->set(FF[F)V

    :goto_2
    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v11, v11, 0x1

    move/from16 v2, v18

    move/from16 v3, v21

    goto/16 :goto_1

    :cond_1
    move/from16 v18, v2

    move/from16 v21, v3

    const/16 v20, 0x0

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method
