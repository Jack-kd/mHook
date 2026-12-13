.class public Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;
.super Lcom/tamsiree/rxui/view/colorpicker/renderer/AbsColorWheelRenderer;
.source "FlowerColorWheelRenderer.java"


# instance fields
.field private hsv:[F

.field private selectorFill:Landroid/graphics/Paint;

.field private sizeJitter:F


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

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->selectorFill:Landroid/graphics/Paint;

    const/4 v0, 0x3

    .line 16
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->hsv:[F

    const v0, 0x3f99999a    # 1.2f

    .line 17
    iput v0, p0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->sizeJitter:F

    return-void
.end method


# virtual methods
.method public draw()V
    .locals 27

    move-object/from16 v0, p0

    .line 21
    iget-object v1, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->colorCircleList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 23
    iget-object v2, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget-object v2, v2, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->targetCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v2}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    .line 24
    iget-object v4, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget v4, v4, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->density:I

    .line 25
    iget-object v5, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget v5, v5, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->strokeWidth:F

    .line 26
    iget-object v6, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget v6, v6, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->maxRadius:F

    .line 27
    iget-object v7, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget v7, v7, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->cSize:F

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_0
    if-ge v9, v4, :cond_3

    int-to-float v11, v9

    add-int/lit8 v12, v4, -0x1

    int-to-float v12, v12

    div-float v12, v11, v12

    int-to-float v13, v4

    div-float v14, v13, v3

    sub-float/2addr v11, v14

    div-float/2addr v11, v13

    mul-float/2addr v12, v6

    const/high16 v13, 0x3fc00000    # 1.5f

    add-float/2addr v13, v5

    if-nez v9, :cond_0

    const/4 v11, 0x0

    goto :goto_1

    .line 35
    :cond_0
    iget v14, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->sizeJitter:F

    mul-float/2addr v14, v7

    mul-float/2addr v11, v14

    :goto_1
    add-float/2addr v11, v7

    invoke-static {v13, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 36
    invoke-virtual {v0, v12, v11}, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->calcTotalCount(FF)I

    move-result v13

    mul-int/lit8 v14, v4, 0x2

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    const/4 v14, 0x0

    :goto_2
    if-ge v14, v13, :cond_2

    const-wide v15, 0x401921fb54442d18L    # 6.283185307179586

    move/from16 v17, v4

    int-to-double v3, v14

    mul-double/2addr v3, v15

    move/from16 v16, v9

    const/4 v15, 0x0

    int-to-double v8, v13

    div-double/2addr v3, v8

    const-wide v18, 0x400921fb54442d18L    # Math.PI

    div-double v8, v18, v8

    add-int/lit8 v20, v16, 0x1

    const/16 v21, 0x2

    move/from16 v22, v15

    .line 39
    rem-int/lit8 v15, v20, 0x2

    move/from16 v20, v2

    move-wide/from16 v23, v3

    int-to-double v2, v15

    mul-double/2addr v8, v2

    add-double v3, v23, v8

    float-to-double v8, v12

    .line 40
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v23

    move-wide/from16 v25, v3

    mul-double v2, v8, v23

    double-to-float v2, v2

    add-float v2, v20, v2

    .line 41
    invoke-static/range {v25 .. v26}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double/2addr v8, v3

    double-to-float v3, v8

    add-float v3, v20, v3

    .line 42
    iget-object v4, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->hsv:[F

    const-wide v8, 0x4066800000000000L    # 180.0

    mul-double v8, v8, v25

    div-double v8, v8, v18

    double-to-float v8, v8

    aput v8, v4, v22

    div-float v8, v12, v6

    const/4 v9, 0x1

    .line 43
    aput v8, v4, v9

    .line 44
    iget-object v8, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget v8, v8, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->lightness:F

    aput v8, v4, v21

    .line 45
    iget-object v4, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->selectorFill:Landroid/graphics/Paint;

    iget-object v8, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->hsv:[F

    invoke-static {v8}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 46
    iget-object v4, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->selectorFill:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->getAlphaValueAsInt()I

    move-result v8

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 48
    iget-object v4, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->colorWheelRenderOption:Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;

    iget-object v4, v4, Lcom/tamsiree/rxui/view/colorpicker/renderer/ColorWheelRenderOption;->targetCanvas:Landroid/graphics/Canvas;

    sub-float v8, v11, v5

    iget-object v9, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->selectorFill:Landroid/graphics/Paint;

    invoke-virtual {v4, v2, v3, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    if-lt v10, v1, :cond_1

    .line 51
    iget-object v4, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->colorCircleList:Ljava/util/List;

    new-instance v8, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    iget-object v9, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->hsv:[F

    invoke-direct {v8, v2, v3, v9}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;-><init>(FF[F)V

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 53
    :cond_1
    iget-object v4, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->colorCircleList:Ljava/util/List;

    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;

    iget-object v8, v0, Lcom/tamsiree/rxui/view/colorpicker/renderer/FlowerColorWheelRenderer;->hsv:[F

    invoke-virtual {v4, v2, v3, v8}, Lcom/tamsiree/rxui/view/colorpicker/ColorCircle;->set(FF[F)V

    :goto_3
    add-int/lit8 v10, v10, 0x1

    add-int/lit8 v14, v14, 0x1

    move/from16 v9, v16

    move/from16 v4, v17

    move/from16 v2, v20

    const/high16 v3, 0x40000000    # 2.0f

    goto/16 :goto_2

    :cond_2
    move/from16 v20, v2

    move/from16 v17, v4

    move/from16 v16, v9

    const/16 v22, 0x0

    add-int/lit8 v9, v16, 0x1

    const/high16 v3, 0x40000000    # 2.0f

    goto/16 :goto_0

    :cond_3
    return-void
.end method
