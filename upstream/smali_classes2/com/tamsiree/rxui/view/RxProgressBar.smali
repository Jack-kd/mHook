.class public Lcom/tamsiree/rxui/view/RxProgressBar;
.super Landroid/view/View;
.source "RxProgressBar.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private DEFAULT_HEIGHT_DP:I

.field private bgPaint:Landroid/graphics/Paint;

.field private bgRectf:Landroid/graphics/RectF;

.field bitmapShader:Landroid/graphics/BitmapShader;

.field private borderWidth:I

.field private finishColor:I

.field private flickerLeft:F

.field private flikerBitmap:Landroid/graphics/Bitmap;

.field private isFinish:Z

.field private isStop:Z

.field private loadingColor:I

.field private maxProgress:F

.field private pauseColor:I

.field private pgBitmap:Landroid/graphics/Bitmap;

.field private pgCanvas:Landroid/graphics/Canvas;

.field private pgPaint:Landroid/graphics/Paint;

.field private progress:F

.field private progressColor:I

.field private progressText:Ljava/lang/String;

.field private radius:I

.field private stopColor:I

.field private textPaint:Landroid/graphics/Paint;

.field private textRect:Landroid/graphics/Rect;

.field private textSize:I

.field private thread:Ljava/lang/Thread;

.field private xfermode:Landroid/graphics/PorterDuffXfermode;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 112
    invoke-direct {p0, p1, v0, v1}, Lcom/tamsiree/rxui/view/RxProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 116
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/RxProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 120
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 32
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, p3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->xfermode:Landroid/graphics/PorterDuffXfermode;

    const/16 p1, 0x23

    .line 34
    iput p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->DEFAULT_HEIGHT_DP:I

    const/high16 p1, 0x42c80000    # 100.0f

    .line 38
    iput p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->maxProgress:F

    .line 121
    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/RxProgressBar;->initAttrs(Landroid/util/AttributeSet;)V

    return-void
.end method

.method private drawBackGround(Landroid/graphics/Canvas;)V
    .locals 4

    .line 222
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->bgPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 224
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->bgRectf:Landroid/graphics/RectF;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->radius:I

    int-to-float v2, v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawColorProgressText(Landroid/graphics/Canvas;)V
    .locals 5

    .line 275
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textPaint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 276
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 277
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    .line 278
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredWidth()I

    move-result v2

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    .line 279
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredHeight()I

    move-result v3

    add-int/2addr v3, v1

    div-int/lit8 v3, v3, 0x2

    int-to-float v1, v3

    .line 280
    iget v3, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progress:F

    iget v4, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->maxProgress:F

    div-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    cmpl-float v4, v3, v2

    if-lez v4, :cond_0

    .line 282
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    int-to-float v0, v0

    const v4, 0x3f8ccccd    # 1.1f

    mul-float/2addr v0, v4

    add-float/2addr v0, v2

    .line 283
    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 284
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    invoke-virtual {p1, v2, v4, v0, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 285
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressText:Ljava/lang/String;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 286
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_0
    return-void
.end method

.method private drawProgress(Landroid/graphics/Canvas;)V
    .locals 5

    .line 232
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 234
    iget v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progress:F

    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->maxProgress:F

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    .line 235
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 236
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v0, v2}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 237
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgCanvas:Landroid/graphics/Canvas;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 238
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V

    .line 240
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isStop:Z

    if-nez v0, :cond_0

    .line 241
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->xfermode:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 242
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgCanvas:Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->flikerBitmap:Landroid/graphics/Bitmap;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->flickerLeft:F

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 243
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 247
    :cond_0
    new-instance v0, Landroid/graphics/BitmapShader;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgBitmap:Landroid/graphics/Bitmap;

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v0, v1, v2, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->bitmapShader:Landroid/graphics/BitmapShader;

    .line 248
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 249
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->bgRectf:Landroid/graphics/RectF;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->radius:I

    int-to-float v2, v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawProgressText(Landroid/graphics/Canvas;)V
    .locals 5

    .line 258
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 259
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getProgressText()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressText:Ljava/lang/String;

    .line 260
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textRect:Landroid/graphics/Rect;

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4, v2, v3}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 261
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textRect:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 262
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textRect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    .line 263
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredWidth()I

    move-result v2

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x2

    int-to-float v0, v2

    .line 264
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredHeight()I

    move-result v2

    add-int/2addr v2, v1

    div-int/lit8 v2, v2, 0x2

    int-to-float v1, v2

    .line 265
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressText:Ljava/lang/String;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private getProgressText()Ljava/lang/String;
    .locals 2

    .line 389
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isFinish:Z

    if-nez v0, :cond_1

    .line 390
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isStop:Z

    if-nez v0, :cond_0

    .line 391
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u4e0b\u8f7d\u4e2d"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progress:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 393
    :cond_0
    const-string v0, "\u7ee7\u7eed"

    return-object v0

    .line 396
    :cond_1
    const-string v0, "\u4e0b\u8f7d\u5b8c\u6210"

    return-object v0
.end method

.method private init()V
    .locals 6

    .line 140
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x5

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->bgPaint:Landroid/graphics/Paint;

    .line 141
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 142
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->bgPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->borderWidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 144
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgPaint:Landroid/graphics/Paint;

    .line 145
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 147
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textPaint:Landroid/graphics/Paint;

    .line 148
    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 150
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textRect:Landroid/graphics/Rect;

    .line 151
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->borderWidth:I

    int-to-float v2, v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredWidth()I

    move-result v3

    iget v4, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->borderWidth:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredHeight()I

    move-result v4

    iget v5, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->borderWidth:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    invoke-direct {v0, v2, v1, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->bgRectf:Landroid/graphics/RectF;

    .line 153
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isStop:Z

    if-eqz v0, :cond_0

    .line 154
    iget v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pauseColor:I

    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressColor:I

    goto :goto_0

    .line 156
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->loadingColor:I

    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressColor:I

    .line 159
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$drawable;->flicker:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->flikerBitmap:Landroid/graphics/Bitmap;

    .line 160
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->flickerLeft:F

    .line 162
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->initPgBimap()V

    return-void
.end method

.method private initAttrs(Landroid/util/AttributeSet;)V
    .locals 2

    .line 126
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->FlikerProgressBar:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 128
    :try_start_0
    sget v0, Lcom/tamsiree/rxui/R$styleable;->FlikerProgressBar_textSize:I

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->textSize:I

    .line 129
    sget v0, Lcom/tamsiree/rxui/R$styleable;->FlikerProgressBar_loadingColor:I

    const-string v1, "#40c4ff"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->loadingColor:I

    .line 130
    sget v0, Lcom/tamsiree/rxui/R$styleable;->FlikerProgressBar_stopColor:I

    const-string v1, "#ff9800"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pauseColor:I

    .line 131
    sget v0, Lcom/tamsiree/rxui/R$styleable;->FlikerProgressBar_finishColor:I

    const-string v1, "#3CB371"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->finishColor:I

    .line 132
    sget v0, Lcom/tamsiree/rxui/R$styleable;->FlikerProgressBar_radius:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->radius:I

    .line 133
    sget v0, Lcom/tamsiree/rxui/R$styleable;->FlikerProgressBar_borderWidth:I

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->borderWidth:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 135
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 136
    throw v0
.end method

.method private initPgBimap()V
    .locals 3

    .line 166
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredWidth()I

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->borderWidth:I

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredHeight()I

    move-result v1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->borderWidth:I

    sub-int/2addr v1, v2

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgBitmap:Landroid/graphics/Bitmap;

    .line 167
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgCanvas:Landroid/graphics/Canvas;

    .line 168
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->thread:Ljava/lang/Thread;

    .line 169
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private setFinish(Z)V
    .locals 0

    .line 303
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isStop:Z

    if-eqz p1, :cond_0

    .line 305
    iget p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->finishColor:I

    iput p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressColor:I

    .line 306
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->thread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 308
    :cond_0
    iget p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->loadingColor:I

    iput p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressColor:I

    .line 309
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->thread:Ljava/lang/Thread;

    .line 310
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 312
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->invalidate()V

    return-void
.end method


# virtual methods
.method public finishLoad()V
    .locals 1

    const/4 v0, 0x1

    .line 329
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isFinish:Z

    .line 330
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/RxProgressBar;->setFinish(Z)V

    return-void
.end method

.method public getProgress()F
    .locals 1

    .line 376
    iget v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progress:F

    return v0
.end method

.method public isFinish()Z
    .locals 1

    .line 384
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isFinish:Z

    return v0
.end method

.method public isStop()Z
    .locals 1

    .line 380
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isStop:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 201
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 204
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxProgressBar;->drawBackGround(Landroid/graphics/Canvas;)V

    .line 207
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxProgressBar;->drawProgress(Landroid/graphics/Canvas;)V

    .line 210
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxProgressBar;->drawProgressText(Landroid/graphics/Canvas;)V

    .line 213
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxProgressBar;->drawColorProgressText(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 175
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 176
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 177
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 178
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v1, -0x80000000

    if-eq v0, v1, :cond_0

    if-eqz v0, :cond_1

    const/high16 v1, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    .line 182
    :cond_0
    iget p2, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->DEFAULT_HEIGHT_DP:I

    int-to-float p2, p2

    invoke-static {p2}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(F)I

    move-result p2

    .line 191
    :cond_1
    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxProgressBar;->setMeasuredDimension(II)V

    .line 193
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pgBitmap:Landroid/graphics/Bitmap;

    if-nez p1, :cond_2

    .line 194
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->init()V

    :cond_2
    return-void
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x1

    .line 365
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/RxProgressBar;->setStop(Z)V

    const/4 v0, 0x0

    .line 366
    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progress:F

    const/4 v0, 0x0

    .line 367
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isFinish:Z

    .line 368
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isStop:Z

    .line 369
    iget v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->loadingColor:I

    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressColor:I

    .line 370
    const-string v0, ""

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressText:Ljava/lang/String;

    .line 371
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->flikerBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->flickerLeft:F

    .line 372
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->initPgBimap()V

    return-void
.end method

.method public run()V
    .locals 3

    .line 345
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->flikerBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 347
    :goto_0
    :try_start_0
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isStop:Z

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->thread:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_1

    .line 348
    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->flickerLeft:F

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v2}, Lcom/tamsiree/rxkit/RxImageTool;->dip2px(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iput v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->flickerLeft:F

    .line 349
    iget v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progress:F

    iget v2, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->maxProgress:F

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    .line 350
    iget v2, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->flickerLeft:F

    cmpl-float v1, v2, v1

    if-ltz v1, :cond_0

    neg-int v1, v0

    int-to-float v1, v1

    .line 351
    iput v1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->flickerLeft:F

    .line 353
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->postInvalidate()V

    const-wide/16 v1, 0x14

    .line 354
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    return-void

    :catch_0
    move-exception v0

    .line 357
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    return-void
.end method

.method public setProgress(F)V
    .locals 2

    .line 291
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isStop:Z

    if-nez v0, :cond_1

    .line 292
    iget v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->maxProgress:F

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    .line 293
    iput p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progress:F

    goto :goto_0

    .line 295
    :cond_0
    iput v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progress:F

    .line 296
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->finishLoad()V

    .line 298
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->invalidate()V

    :cond_1
    return-void
.end method

.method public setStop(Z)V
    .locals 0

    .line 316
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isStop:Z

    if-eqz p1, :cond_0

    .line 318
    iget p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->pauseColor:I

    iput p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressColor:I

    .line 319
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->thread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 321
    :cond_0
    iget p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->loadingColor:I

    iput p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->progressColor:I

    .line 322
    new-instance p1, Ljava/lang/Thread;

    invoke-direct {p1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->thread:Ljava/lang/Thread;

    .line 323
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    .line 325
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxProgressBar;->invalidate()V

    return-void
.end method

.method public toggle()V
    .locals 1

    .line 334
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isFinish:Z

    if-nez v0, :cond_1

    .line 335
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxProgressBar;->isStop:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 336
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/RxProgressBar;->setStop(Z)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 338
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/RxProgressBar;->setStop(Z)V

    :cond_1
    return-void
.end method
