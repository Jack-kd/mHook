.class public Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;
.super Ljava/lang/Object;
.source "PaintBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static createAlphaBackgroundPattern(I)Landroid/graphics/Bitmap;
    .locals 12

    .line 27
    invoke-static {}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;->build()Landroid/graphics/Paint;

    move-result-object v6

    .line 28
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p0, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 29
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float p0, p0

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p0, v2

    .line 30
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    const/4 v9, 0x2

    if-ge v8, v9, :cond_2

    move v2, v7

    :goto_1
    if-ge v2, v9, :cond_1

    add-int v3, v8, v2

    .line 33
    rem-int/2addr v3, v9

    if-nez v3, :cond_0

    const/4 v3, -0x1

    .line 34
    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_2

    :cond_0
    const v3, -0x2f2f30

    .line 36
    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    :goto_2
    mul-int v3, v8, p0

    int-to-float v3, v3

    mul-int v4, v2, p0

    int-to-float v4, v4

    add-int/lit8 v5, v8, 0x1

    mul-int/2addr v5, p0

    int-to-float v5, v5

    add-int/lit8 v10, v2, 0x1

    mul-int v2, v10, p0

    int-to-float v2, v2

    move v11, v5

    move v5, v2

    move v2, v3

    move v3, v4

    move v4, v11

    .line 38
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v2, v10

    goto :goto_1

    :cond_1
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method public static createAlphaPatternShader(I)Landroid/graphics/Shader;
    .locals 3

    .line 21
    div-int/lit8 p0, p0, 0x2

    const/16 v0, 0x8

    mul-int/lit8 p0, p0, 0x2

    .line 22
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 23
    new-instance v0, Landroid/graphics/BitmapShader;

    invoke-static {p0}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder;->createAlphaBackgroundPattern(I)Landroid/graphics/Bitmap;

    move-result-object p0

    sget-object v1, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v2, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, p0, v1, v2}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    return-object v0
.end method

.method public static newPaint()Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;
    .locals 2

    .line 17
    new-instance v0, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$PaintHolder;-><init>(Lcom/tamsiree/rxui/view/colorpicker/builder/PaintBuilder$1;)V

    return-object v0
.end method
