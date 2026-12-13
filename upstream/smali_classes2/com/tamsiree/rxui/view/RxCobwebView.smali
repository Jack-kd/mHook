.class public Lcom/tamsiree/rxui/view/RxCobwebView;
.super Landroid/view/View;
.source "RxCobwebView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;
    }
.end annotation


# instance fields
.field private center:I

.field private center_paint:Landroid/graphics/Paint;

.field private defalutSize:I

.field private distance:F

.field private levelPaintList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;

.field private mDetector:Landroid/view/GestureDetector;

.field private mFlingPoint:F

.field private mPerimeter:D

.field private mPointCenter:Landroid/graphics/PointF;

.field private mRotateAngle:D

.field private mRotateOrientation:D

.field private mScroller:Landroid/widget/Scroller;

.field private mSpiderColor:I

.field private mSpiderLevelColor:I

.field private mSpiderLevelStroke:Z

.field private mSpiderLevelStrokeColor:I

.field private mSpiderLevelStrokeWidth:F

.field private mSpiderLevels:[F

.field private mSpiderList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tamsiree/rxkit/model/ModelSpider;",
            ">;"
        }
    .end annotation
.end field

.field private mSpiderMaxLevel:I

.field private mSpiderNamePaint:Landroid/graphics/Paint;

.field private mSpiderNameSize:I

.field private mSpiderNames:[Ljava/lang/String;

.field private mSpiderNumber:I

.field private mSpiderRadiusColor:I

.field private mSpiderRotate:Z

.field private one_radius:F

.field private rank_Paint:Landroid/graphics/Paint;

.field private str_rect:Landroid/graphics/Rect;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 91
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/RxCobwebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 95
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/RxCobwebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 99
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0x12c

    .line 42
    iput p3, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->defalutSize:I

    .line 58
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderList:Ljava/util/List;

    const-wide/16 v0, 0x0

    .line 85
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mPerimeter:D

    .line 100
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mContext:Landroid/content/Context;

    .line 101
    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/RxCobwebView;->initAttrs(Landroid/util/AttributeSet;)V

    .line 102
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->initEvent()V

    return-void
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/RxCobwebView;)Landroid/widget/Scroller;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mScroller:Landroid/widget/Scroller;

    return-object p0
.end method

.method static synthetic access$202(Lcom/tamsiree/rxui/view/RxCobwebView;F)F
    .locals 0

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mFlingPoint:F

    return p1
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/RxCobwebView;)D
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mPerimeter:D

    return-wide v0
.end method

.method static synthetic access$400(Lcom/tamsiree/rxui/view/RxCobwebView;)D
    .locals 2

    .line 30
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateAngle:D

    return-wide v0
.end method

.method static synthetic access$500(Lcom/tamsiree/rxui/view/RxCobwebView;)Landroid/graphics/PointF;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mPointCenter:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$600(Lcom/tamsiree/rxui/view/RxCobwebView;D)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxCobwebView;->handleRotate(D)V

    return-void
.end method

.method static synthetic access$702(Lcom/tamsiree/rxui/view/RxCobwebView;D)D
    .locals 0

    .line 30
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateOrientation:D

    return-wide p1
.end method

.method private drawCobweb(Landroid/graphics/Canvas;I)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 331
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 338
    iget v3, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNumber:I

    const/16 v4, 0x168

    div-int/2addr v4, v3

    int-to-float v4, v4

    const/4 v5, 0x0

    cmpl-float v6, v4, v5

    if-lez v6, :cond_0

    .line 339
    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_0

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v4, v3

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    const/4 v6, 0x0

    .line 340
    :goto_1
    iget v7, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNumber:I

    if-ge v6, v7, :cond_2

    add-int/lit8 v7, p2, 0x1

    int-to-float v7, v7

    .line 341
    iget v8, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->one_radius:F

    mul-float/2addr v7, v8

    iget v8, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderMaxLevel:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    int-to-float v8, v6

    mul-float/2addr v8, v4

    add-float/2addr v8, v3

    float-to-double v8, v8

    .line 343
    invoke-static {v8, v9}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    double-to-float v8, v8

    .line 344
    iget v9, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->center:I

    int-to-double v9, v9

    float-to-double v11, v8

    iget-wide v13, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateAngle:D

    sub-double v13, v11, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    float-to-double v7, v7

    mul-double/2addr v13, v7

    add-double/2addr v9, v13

    double-to-float v9, v9

    .line 345
    iget v10, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->center:I

    int-to-double v13, v10

    move v10, v5

    move v15, v6

    iget-wide v5, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateAngle:D

    sub-double/2addr v11, v5

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v5, v7

    sub-double/2addr v13, v5

    double-to-float v5, v13

    if-nez v15, :cond_1

    .line 348
    invoke-virtual {v2, v9, v5}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2

    .line 350
    :cond_1
    invoke-virtual {v2, v9, v5}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_2
    add-int/lit8 v6, v15, 0x1

    move v5, v10

    goto :goto_1

    :cond_2
    move v10, v5

    .line 354
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 355
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->levelPaintList:Ljava/util/List;

    iget v4, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderMaxLevel:I

    sub-int v4, v4, p2

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 360
    iget-boolean v3, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStroke:Z

    if-eqz v3, :cond_4

    .line 362
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 363
    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->levelPaintList:Ljava/util/List;

    iget v6, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderMaxLevel:I

    sub-int/2addr v6, v5

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getColor()I

    move-result v4

    const/16 v6, 0x32

    invoke-static {v4, v6}, Lcom/tamsiree/rxkit/RxImageTool;->changeColorAlpha(II)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 364
    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 365
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 366
    iget v4, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStrokeWidth:F

    cmpl-float v5, v4, v10

    if-lez v5, :cond_3

    .line 367
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 370
    :cond_3
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_4
    return-void
.end method

.method private drawSpiderLevel(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 239
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 246
    iget v3, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNumber:I

    const/16 v4, 0x168

    div-int/2addr v4, v3

    int-to-float v4, v4

    const/4 v5, 0x0

    cmpl-float v6, v4, v5

    if-lez v6, :cond_0

    .line 247
    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_0

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, v4, v3

    goto :goto_0

    :cond_0
    move v3, v5

    :goto_0
    const/4 v6, 0x0

    .line 248
    :goto_1
    iget v7, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNumber:I

    if-ge v6, v7, :cond_3

    .line 249
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderList:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/tamsiree/rxkit/model/ModelSpider;

    invoke-virtual {v7}, Lcom/tamsiree/rxkit/model/ModelSpider;->getSpiderLevel()F

    move-result v7

    iget v8, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderMaxLevel:I

    int-to-float v8, v8

    div-float/2addr v7, v8

    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v9, v7, v8

    if-ltz v9, :cond_1

    move v7, v8

    .line 253
    :cond_1
    iget v8, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->one_radius:F

    mul-float/2addr v7, v8

    int-to-float v8, v6

    mul-float/2addr v8, v4

    add-float/2addr v8, v3

    float-to-double v8, v8

    .line 255
    invoke-static {v8, v9}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v8

    double-to-float v8, v8

    .line 256
    iget v9, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->center:I

    int-to-double v9, v9

    float-to-double v11, v8

    iget-wide v13, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateAngle:D

    sub-double v13, v11, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    float-to-double v7, v7

    mul-double/2addr v13, v7

    add-double/2addr v9, v13

    double-to-float v9, v9

    .line 257
    iget v10, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->center:I

    int-to-double v13, v10

    move v10, v5

    move v15, v6

    iget-wide v5, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateAngle:D

    sub-double/2addr v11, v5

    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v5, v7

    sub-double/2addr v13, v5

    double-to-float v5, v13

    if-nez v15, :cond_2

    .line 260
    invoke-virtual {v2, v9, v5}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2

    .line 262
    :cond_2
    invoke-virtual {v2, v9, v5}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_2
    add-int/lit8 v6, v15, 0x1

    move v5, v10

    goto :goto_1

    :cond_3
    move v10, v5

    .line 266
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 267
    iget v4, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelColor:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 268
    sget-object v4, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v4, 0x1

    .line 269
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 271
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 272
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 277
    iget-boolean v3, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStroke:Z

    if-eqz v3, :cond_5

    .line 279
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 280
    iget v5, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStrokeColor:I

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 281
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 282
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 283
    iget v4, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStrokeWidth:F

    cmpl-float v5, v4, v10

    if-lez v5, :cond_4

    .line 284
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 287
    :cond_4
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_5
    return-void
.end method

.method private drawSpiderName(Landroid/graphics/Canvas;)V
    .locals 17

    move-object/from16 v0, p0

    .line 302
    iget v1, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNumber:I

    const/16 v2, 0x168

    div-int/2addr v2, v1

    int-to-float v2, v2

    const/4 v3, 0x0

    cmpl-float v4, v2, v3

    const/high16 v5, 0x40000000    # 2.0f

    if-lez v4, :cond_0

    .line 303
    rem-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_0

    div-float v3, v2, v5

    :cond_0
    const/4 v1, 0x0

    .line 304
    :goto_0
    iget v4, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNumber:I

    if-ge v1, v4, :cond_1

    .line 305
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxCobwebView;->getPaddingTop()I

    move-result v4

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->str_rect:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v6

    add-int/2addr v4, v6

    int-to-float v4, v4

    iget v6, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->one_radius:F

    add-float/2addr v4, v6

    int-to-float v6, v1

    mul-float/2addr v6, v2

    add-float/2addr v6, v3

    float-to-double v6, v6

    .line 307
    invoke-static {v6, v7}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v6

    double-to-float v6, v6

    .line 309
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderList:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/tamsiree/rxkit/model/ModelSpider;

    invoke-virtual {v7}, Lcom/tamsiree/rxkit/model/ModelSpider;->getSpiderName()Ljava/lang/String;

    move-result-object v7

    .line 310
    iget-object v8, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNamePaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v7}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    .line 311
    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNamePaint:Landroid/graphics/Paint;

    invoke-virtual {v9}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v9

    .line 312
    iget v10, v9, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v9, v9, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v10, v9

    .line 314
    iget v9, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->center:I

    int-to-double v11, v9

    float-to-double v13, v6

    move v9, v5

    iget-wide v5, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateAngle:D

    sub-double v5, v13, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    move/from16 v16, v9

    move v15, v10

    float-to-double v9, v4

    mul-double/2addr v5, v9

    add-double/2addr v11, v5

    div-float v8, v8, v16

    float-to-double v4, v8

    sub-double/2addr v11, v4

    double-to-float v4, v11

    .line 315
    iget v5, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->center:I

    int-to-double v5, v5

    iget-wide v11, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateAngle:D

    sub-double/2addr v13, v11

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v11

    mul-double/2addr v11, v9

    sub-double/2addr v5, v11

    const/high16 v8, 0x40800000    # 4.0f

    div-float v10, v15, v8

    float-to-double v8, v10

    add-double/2addr v5, v8

    double-to-float v5, v5

    .line 317
    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNamePaint:Landroid/graphics/Paint;

    move-object/from16 v8, p1

    invoke-virtual {v8, v7, v4, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    move/from16 v5, v16

    goto :goto_0

    .line 322
    :cond_1
    iget v1, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->one_radius:F

    float-to-double v1, v1

    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v1, v3

    iput-wide v1, v0, Lcom/tamsiree/rxui/view/RxCobwebView;->mPerimeter:D

    return-void
.end method

.method private drawSpiderRadiusLine(Landroid/graphics/Canvas;)V
    .locals 14

    .line 384
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNumber:I

    const/16 v1, 0x168

    div-int/2addr v1, v0

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpl-float v3, v1, v2

    if-lez v3, :cond_0

    .line 385
    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_0

    const/high16 v0, 0x40000000    # 2.0f

    div-float v2, v1, v0

    :cond_0
    const/4 v0, 0x0

    .line 386
    :goto_0
    iget v3, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNumber:I

    if-ge v0, v3, :cond_1

    int-to-float v3, v0

    mul-float/2addr v3, v1

    add-float/2addr v3, v2

    float-to-double v3, v3

    .line 388
    invoke-static {v3, v4}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 389
    iget v4, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->center:I

    int-to-double v4, v4

    float-to-double v6, v3

    iget-wide v8, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateAngle:D

    sub-double v8, v6, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    iget v3, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->one_radius:F

    float-to-double v10, v3

    mul-double/2addr v8, v10

    add-double/2addr v4, v8

    double-to-float v11, v4

    .line 390
    iget v3, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->center:I

    int-to-double v3, v3

    iget-wide v8, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateAngle:D

    sub-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    iget v7, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->one_radius:F

    float-to-double v7, v7

    mul-double/2addr v5, v7

    sub-double/2addr v3, v5

    double-to-float v12, v3

    .line 392
    iget v3, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->center:I

    int-to-float v9, v3

    int-to-float v10, v3

    iget-object v13, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->center_paint:Landroid/graphics/Paint;

    move-object v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private handleRotate(D)V
    .locals 0

    .line 178
    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/RxRotateTool;->getNormalizedAngle(D)D

    move-result-wide p1

    .line 179
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateAngle:D

    .line 180
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->invalidate()V

    return-void
.end method

.method private initAttrs(Landroid/util/AttributeSet;)V
    .locals 3

    .line 185
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->RxCobwebView:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 187
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxCobwebView_spiderColor:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$color;->teal:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderColor:I

    .line 189
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxCobwebView_spiderRadiusColor:I

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderRadiusColor:I

    .line 191
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxCobwebView_spiderLevelColor:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$color;->custom_progress_orange_progress:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStrokeColor:I

    const/16 v1, 0x7f

    .line 193
    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->changeColorAlpha(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelColor:I

    .line 195
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxCobwebView_spiderLevelStroke:I

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStroke:Z

    .line 197
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxCobwebView_spiderRotate:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderRotate:Z

    .line 199
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxCobwebView_spiderLevelStrokeWidth:I

    const/high16 v1, 0x40400000    # 3.0f

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStrokeWidth:F

    .line 201
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxCobwebView_spiderMaxLevel:I

    const/4 v1, 0x4

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderMaxLevel:I

    .line 203
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxCobwebView_spiderNameSize:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mContext:Landroid/content/Context;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v1, v2}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNameSize:I

    .line 204
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private initEvent()V
    .locals 7

    .line 106
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mContext:Landroid/content/Context;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->defalutSize:I

    int-to-float v1, v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->defalutSize:I

    const/4 v0, 0x6

    .line 108
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "\u91d1\u94b1"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "\u80fd\u529b"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/4 v2, 0x2

    const-string v5, "\u7f8e\u8c8c"

    aput-object v5, v1, v2

    const/4 v2, 0x3

    const-string v5, "\u667a\u6167"

    aput-object v5, v1, v2

    const/4 v2, 0x4

    const-string v5, "\u4ea4\u9645"

    aput-object v5, v1, v2

    const/4 v2, 0x5

    const-string v5, "\u53e3\u624d"

    aput-object v5, v1, v2

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNames:[Ljava/lang/String;

    .line 109
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevels:[F

    .line 110
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    move v0, v3

    .line 111
    :goto_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNames:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    .line 112
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderList:Ljava/util/List;

    new-instance v2, Lcom/tamsiree/rxkit/model/ModelSpider;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNames:[Ljava/lang/String;

    aget-object v5, v5, v0

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevels:[F

    aget v6, v6, v0

    invoke-direct {v2, v5, v6}, Lcom/tamsiree/rxkit/model/ModelSpider;-><init>(Ljava/lang/String;F)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNumber:I

    .line 117
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNamePaint:Landroid/graphics/Paint;

    .line 118
    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 119
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNamePaint:Landroid/graphics/Paint;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 120
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNamePaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNameSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 121
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->str_rect:Landroid/graphics/Rect;

    .line 122
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNamePaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderList:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxkit/model/ModelSpider;

    invoke-virtual {v1}, Lcom/tamsiree/rxkit/model/ModelSpider;->getSpiderName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderList:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxkit/model/ModelSpider;

    invoke-virtual {v2}, Lcom/tamsiree/rxkit/model/ModelSpider;->getSpiderName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->str_rect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v3, v2, v5}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 125
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->rank_Paint:Landroid/graphics/Paint;

    .line 126
    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 127
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->rank_Paint:Landroid/graphics/Paint;

    const/high16 v1, -0x10000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 128
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->rank_Paint:Landroid/graphics/Paint;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 130
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->rank_Paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 132
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->initLevelPoints()V

    .line 135
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->center_paint:Landroid/graphics/Paint;

    .line 136
    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 137
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->center_paint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderRadiusColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 139
    new-instance v0, Landroid/widget/Scroller;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mScroller:Landroid/widget/Scroller;

    .line 140
    new-instance v0, Landroid/view/GestureDetector;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mContext:Landroid/content/Context;

    new-instance v2, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;

    const/4 v4, 0x0

    invoke-direct {v2, p0, v4}, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;-><init>(Lcom/tamsiree/rxui/view/RxCobwebView;Lcom/tamsiree/rxui/view/RxCobwebView$1;)V

    invoke-direct {v0, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mDetector:Landroid/view/GestureDetector;

    .line 141
    invoke-virtual {v0, v3}, Landroid/view/GestureDetector;->setIsLongpressEnabled(Z)V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private initLevelPoints()V
    .locals 8

    .line 208
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->levelPaintList:Ljava/util/List;

    .line 211
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderMaxLevel:I

    :goto_0
    if-lez v0, :cond_1

    .line 212
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    const/4 v2, 0x1

    .line 213
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 214
    iget v3, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderMaxLevel:I

    mul-int/lit8 v4, v3, 0xa

    div-int/lit8 v4, v4, 0xb

    if-ge v4, v2, :cond_0

    move v4, v2

    .line 218
    :cond_0
    iget v5, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderColor:I

    add-int/lit8 v6, v3, 0x1

    const/16 v7, 0xff

    div-int v6, v7, v6

    sub-int/2addr v3, v0

    sub-int/2addr v3, v2

    mul-int/2addr v6, v3

    div-int v2, v7, v4

    add-int/2addr v6, v2

    rem-int/2addr v6, v7

    invoke-static {v5, v6}, Lcom/tamsiree/rxkit/RxImageTool;->changeColorAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 220
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 221
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->levelPaintList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public computeScroll()V
    .locals 10

    .line 154
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 155
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrX()I

    move-result v0

    .line 156
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mScroller:Landroid/widget/Scroller;

    invoke-virtual {v1}, Landroid/widget/Scroller;->getCurrY()I

    move-result v1

    .line 157
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    .line 158
    iget v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mFlingPoint:F

    sub-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    float-to-double v1, v1

    iget-wide v3, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mPerimeter:D

    div-double/2addr v1, v3

    const-wide v3, 0x401921fb54442d18L    # 6.283185307179586

    mul-double/2addr v1, v3

    .line 159
    iget-wide v3, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateAngle:D

    .line 160
    iget-wide v5, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mRotateOrientation:D

    const-wide/16 v7, 0x0

    cmpl-double v9, v5, v7

    if-lez v9, :cond_0

    add-double/2addr v3, v1

    goto :goto_0

    :cond_0
    cmpg-double v5, v5, v7

    if-gez v5, :cond_1

    sub-double/2addr v3, v1

    .line 165
    :cond_1
    :goto_0
    invoke-direct {p0, v3, v4}, Lcom/tamsiree/rxui/view/RxCobwebView;->handleRotate(D)V

    .line 166
    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mFlingPoint:F

    .line 167
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->invalidate()V

    :cond_2
    return-void
.end method

.method public getSpiderColor()I
    .locals 1

    .line 444
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderColor:I

    return v0
.end method

.method public getSpiderLevelColor()I
    .locals 1

    .line 463
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStrokeColor:I

    return v0
.end method

.method public getSpiderLevelStrokeWidth()F
    .locals 1

    .line 482
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStrokeWidth:F

    return v0
.end method

.method public getSpiderList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxkit/model/ModelSpider;",
            ">;"
        }
    .end annotation

    .line 434
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderList:Ljava/util/List;

    return-object v0
.end method

.method public getSpiderMaxLevel()I
    .locals 1

    .line 424
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderMaxLevel:I

    return v0
.end method

.method public getSpiderNameSize()I
    .locals 1

    .line 491
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNameSize:I

    return v0
.end method

.method public getSpiderRadiusColor()I
    .locals 1

    .line 454
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderRadiusColor:I

    return v0
.end method

.method public isSpiderLevelStroke()Z
    .locals 1

    .line 473
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStroke:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 227
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxCobwebView;->drawSpiderName(Landroid/graphics/Canvas;)V

    const/4 v0, 0x0

    .line 228
    :goto_0
    iget v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderMaxLevel:I

    if-ge v0, v1, :cond_0

    .line 229
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/RxCobwebView;->drawCobweb(Landroid/graphics/Canvas;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 231
    :cond_0
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxCobwebView;->drawSpiderRadiusLine(Landroid/graphics/Canvas;)V

    .line 232
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxCobwebView;->drawSpiderLevel(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 398
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 399
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 400
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 401
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 402
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v2, 0x40000000    # 2.0f

    if-ne v0, v2, :cond_0

    goto :goto_0

    .line 407
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->defalutSize:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_0
    if-ne v1, v2, :cond_1

    goto :goto_1

    .line 413
    :cond_1
    iget v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->defalutSize:I

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 416
    :goto_1
    div-int/lit8 v0, p1, 0x2

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->center:I

    .line 417
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->str_rect:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->one_radius:F

    .line 418
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxCobwebView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 173
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 174
    new-instance p3, Landroid/graphics/PointF;

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    invoke-direct {p3, p1, p2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mPointCenter:Landroid/graphics/PointF;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderRotate:Z

    if-nez v0, :cond_0

    .line 147
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setSpiderColor(I)V
    .locals 0

    .line 448
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderColor:I

    .line 449
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->initLevelPoints()V

    .line 450
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->invalidate()V

    return-void
.end method

.method public setSpiderLevelColor(I)V
    .locals 1

    .line 467
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStrokeColor:I

    const/16 v0, 0x7f

    .line 468
    invoke-static {p1, v0}, Lcom/tamsiree/rxkit/RxImageTool;->changeColorAlpha(II)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelColor:I

    .line 469
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->invalidate()V

    return-void
.end method

.method public setSpiderLevelStroke(Z)V
    .locals 0

    .line 477
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStroke:Z

    .line 478
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->invalidate()V

    return-void
.end method

.method public setSpiderLevelStrokeWidth(F)V
    .locals 0

    .line 486
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderLevelStrokeWidth:F

    .line 487
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->invalidate()V

    return-void
.end method

.method public setSpiderList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxkit/model/ModelSpider;",
            ">;)V"
        }
    .end annotation

    .line 438
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderList:Ljava/util/List;

    .line 439
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNumber:I

    .line 440
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->invalidate()V

    return-void
.end method

.method public setSpiderMaxLevel(I)V
    .locals 0

    .line 428
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderMaxLevel:I

    .line 429
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->initLevelPoints()V

    .line 430
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->invalidate()V

    return-void
.end method

.method public setSpiderNameSize(I)V
    .locals 0

    .line 495
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderNameSize:I

    .line 496
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->invalidate()V

    return-void
.end method

.method public setSpiderRadiusColor(I)V
    .locals 0

    .line 458
    iput p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView;->mSpiderRadiusColor:I

    .line 459
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxCobwebView;->invalidate()V

    return-void
.end method
