.class public Lcom/tamsiree/rxui/view/RxArcProgress;
.super Landroid/view/View;
.source "RxArcProgress.java"


# static fields
.field public static final STROKE:I


# instance fields
.field private max:D

.field private moneyDPaint:Landroid/graphics/Paint;

.field private moneyPaint:Landroid/graphics/Paint;

.field private paint:Landroid/graphics/Paint;

.field private progress:D

.field private roundColor:I

.field private roundProgressColor:I

.field private roundWidth:F

.field private style:I

.field private textColor:I

.field private textIsDisplayable:Z

.field private textPaint:Landroid/graphics/Paint;

.field private textSize:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/RxArcProgress;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 75
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/RxArcProgress;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 79
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 82
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    .line 84
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->textPaint:Landroid/graphics/Paint;

    .line 86
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyPaint:Landroid/graphics/Paint;

    .line 88
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyDPaint:Landroid/graphics/Paint;

    .line 89
    sget-object p3, Lcom/tamsiree/rxui/R$styleable;->RxArcProgress:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 93
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxArcProgress_roundColor:I

    const/4 p3, -0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundColor:I

    .line 94
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxArcProgress_roundProgressColor:I

    const-string p3, "#F6B141"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundProgressColor:I

    .line 95
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxArcProgress_textColor:I

    const p3, -0xff0100

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->textColor:I

    .line 96
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxArcProgress_textSize1:I

    const/high16 p3, 0x41700000    # 15.0f

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->textSize:F

    .line 97
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxArcProgress_roundWidth:I

    const/high16 p3, 0x41a00000    # 20.0f

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundWidth:F

    .line 98
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxArcProgress_max:I

    const/16 p3, 0x64

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    int-to-double p2, p2

    iput-wide p2, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->max:D

    .line 99
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxArcProgress_textIsDisplayable:I

    const/4 p3, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->textIsDisplayable:Z

    .line 100
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxArcProgress_style:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->style:I

    .line 102
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public getCricleColor()I
    .locals 1

    .line 242
    iget v0, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundColor:I

    return v0
.end method

.method public getCricleProgressColor()I
    .locals 1

    .line 250
    iget v0, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundProgressColor:I

    return v0
.end method

.method public declared-synchronized getMax()D
    .locals 2

    monitor-enter p0

    .line 195
    :try_start_0
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->max:D
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized getProgress()D
    .locals 2

    monitor-enter p0

    .line 216
    :try_start_0
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->progress:D
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-wide v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public getRoundWidth()F
    .locals 1

    .line 274
    iget v0, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundWidth:F

    return v0
.end method

.method public getTextColor()I
    .locals 1

    .line 258
    iget v0, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->textColor:I

    return v0
.end method

.method public getTextSize()F
    .locals 1

    .line 266
    iget v0, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->textSize:F

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 108
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 114
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxArcProgress;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/lit8 v3, v2, -0x5a

    int-to-float v4, v3

    .line 116
    iget v5, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundWidth:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    float-to-int v4, v4

    .line 119
    new-instance v5, Landroid/graphics/RectF;

    sub-int v7, v3, v4

    add-int/lit8 v7, v7, 0x5a

    int-to-float v7, v7

    add-int/2addr v3, v4

    add-int/lit8 v3, v3, 0x5a

    int-to-float v3, v3

    invoke-direct {v5, v7, v7, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 121
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    iget v7, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundColor:I

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 123
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 125
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    iget v7, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundWidth:F

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 127
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 129
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 131
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->textPaint:Landroid/graphics/Paint;

    iget v8, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundColor:I

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 132
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 133
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->textPaint:Landroid/graphics/Paint;

    const/high16 v8, 0x42100000    # 36.0f

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 134
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyPaint:Landroid/graphics/Paint;

    iget v8, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundColor:I

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 135
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 136
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyPaint:Landroid/graphics/Paint;

    const/high16 v8, 0x42820000    # 65.0f

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 137
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyDPaint:Landroid/graphics/Paint;

    iget v8, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundColor:I

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 138
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyDPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 139
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyDPaint:Landroid/graphics/Paint;

    const/high16 v7, 0x42400000    # 48.0f

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    mul-int/lit8 v3, v4, 0x2

    int-to-double v7, v3

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    .line 141
    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v11

    int-to-float v3, v4

    const/high16 v13, 0x40800000    # 4.0f

    div-float/2addr v3, v13

    float-to-double v13, v3

    mul-double/2addr v11, v13

    sub-double/2addr v7, v11

    const-wide v11, 0x4060400000000000L    # 130.0

    add-double/2addr v7, v11

    int-to-double v11, v4

    .line 142
    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    div-int/lit8 v4, v4, 0x2

    int-to-double v3, v4

    mul-double/2addr v13, v3

    sub-double v13, v11, v13

    const-wide/high16 v15, 0x4024000000000000L    # 10.0

    add-double/2addr v13, v15

    double-to-float v13, v13

    double-to-float v7, v7

    iget-object v8, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->textPaint:Landroid/graphics/Paint;

    const-string v14, "0\u5143"

    invoke-virtual {v1, v14, v13, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 144
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxArcProgress;->getMax()D

    move-result-wide v13

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v13, "\u5143"

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    mul-double/2addr v9, v3

    add-double/2addr v11, v9

    const-wide v3, 0x4061400000000000L    # 138.0

    add-double/2addr v11, v3

    double-to-float v3, v11

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v3, v7, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 150
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxArcProgress;->getProgress()D

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/tamsiree/rxkit/RxDataTool;->format2Decimals(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    int-to-float v7, v2

    iget-object v8, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyPaint:Landroid/graphics/Paint;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxArcProgress;->getProgress()D

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/tamsiree/rxkit/RxDataTool;->format2Decimals(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    div-float/2addr v8, v6

    sub-float v8, v7, v8

    const/high16 v9, 0x41700000    # 15.0f

    sub-float/2addr v8, v9

    add-int/lit8 v2, v2, 0xf

    int-to-float v2, v2

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v2, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 153
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyPaint:Landroid/graphics/Paint;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxArcProgress;->getProgress()D

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/tamsiree/rxkit/RxDataTool;->format2Decimals(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    div-float/2addr v3, v6

    add-float/2addr v7, v3

    const/high16 v3, 0x41200000    # 10.0f

    sub-float/2addr v7, v3

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->moneyDPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v7, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move-object v2, v5

    const/4 v5, 0x0

    .line 155
    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x43070000    # 135.0f

    const/high16 v4, 0x43870000    # 270.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 160
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 161
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    iget v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->textColor:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 162
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    iget v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->textSize:F

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 164
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 166
    iget-wide v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->progress:D

    double-to-float v1, v3

    iget-wide v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->max:D

    double-to-float v3, v3

    div-float/2addr v1, v3

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 168
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "%"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    .line 178
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    iget v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundWidth:F

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 179
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    iget v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundProgressColor:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 181
    iget v1, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->style:I

    if-eqz v1, :cond_0

    goto :goto_0

    .line 183
    :cond_0
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 184
    iget-wide v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->progress:D

    const-wide/16 v5, 0x0

    cmpl-double v1, v3, v5

    if-ltz v1, :cond_1

    double-to-float v1, v3

    .line 185
    iget-wide v3, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->max:D

    double-to-float v3, v3

    div-float/2addr v1, v3

    const/high16 v3, 0x43870000    # 270.0f

    mul-float v4, v1, v3

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxArcProgress;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x43070000    # 135.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public setCricleColor(I)V
    .locals 0

    .line 246
    iput p1, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundColor:I

    return-void
.end method

.method public setCricleProgressColor(I)V
    .locals 0

    .line 254
    iput p1, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundProgressColor:I

    return-void
.end method

.method public declared-synchronized setMax(D)V
    .locals 2

    monitor-enter p0

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_0

    .line 207
    :try_start_0
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->max:D
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 208
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    goto :goto_0

    .line 205
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "max not less than 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :goto_0
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized setProgress(D)V
    .locals 3

    monitor-enter p0

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-gez v0, :cond_0

    .line 227
    :try_start_0
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->progress:D

    .line 230
    :cond_0
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->max:D

    cmpl-double v2, p1, v0

    if-lez v2, :cond_1

    move-wide p1, v0

    :cond_1
    cmpg-double v0, p1, v0

    if-gtz v0, :cond_2

    .line 234
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->progress:D

    .line 235
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxArcProgress;->postInvalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 238
    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public setRoundWidth(F)V
    .locals 0

    .line 278
    iput p1, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->roundWidth:F

    return-void
.end method

.method public setTextColor(I)V
    .locals 0

    .line 262
    iput p1, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->textColor:I

    return-void
.end method

.method public setTextSize(F)V
    .locals 0

    .line 270
    iput p1, p0, Lcom/tamsiree/rxui/view/RxArcProgress;->textSize:F

    return-void
.end method
