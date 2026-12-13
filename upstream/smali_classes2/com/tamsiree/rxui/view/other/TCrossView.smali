.class public Lcom/tamsiree/rxui/view/other/TCrossView;
.super Landroid/view/View;
.source "TCrossView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;
    }
.end annotation


# static fields
.field private static final ANIMATION_DURATION_MS:J = 0x12cL

.field private static final ARC_BOTTOM_ANGLE:F = 45.0f

.field private static final ARC_BOTTOM_START:F = 45.0f

.field private static final ARC_LEFT_ANGLE:F = -135.0f

.field private static final ARC_LEFT_START:F = 315.0f

.field private static final ARC_RIGHT_ANGLE:F = -135.0f

.field private static final ARC_RIGHT_START:F = 135.0f

.field private static final ARC_TOP_ANGLE:F = 45.0f

.field private static final ARC_TOP_START:F = 225.0f

.field private static final DEFAULT_COLOR:I = -0x1000000

.field private static final DEFAULT_STROKE_WIDTH:F = 4.0f

.field public static final FLAG_STATE_CROSS:I = 0x1

.field public static final FLAG_STATE_PLUS:I


# instance fields
.field private mArcBottom:Landroid/graphics/Path;

.field private mArcLeft:Landroid/graphics/Path;

.field private mArcLengthBottom:F

.field private mArcLengthLeft:F

.field private mArcLengthRight:F

.field private mArcLengthTop:F

.field private mArcRight:Landroid/graphics/Path;

.field private mArcTop:Landroid/graphics/Path;

.field private mColor:I

.field private mFromXY:[F

.field private mPaint:Landroid/graphics/Paint;

.field private mPathMeasure:Landroid/graphics/PathMeasure;

.field private mPercent:F

.field private mRect:Landroid/graphics/RectF;

.field private mState:I

.field private mToXY:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 p1, -0x1000000

    .line 62
    iput p1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mColor:I

    const/4 p1, 0x0

    .line 75
    iput p1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    const/high16 p1, 0x3f800000    # 1.0f

    .line 81
    iput p1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPercent:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 89
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 v0, -0x1000000

    .line 62
    iput v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mColor:I

    const/4 v0, 0x0

    .line 75
    iput v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 81
    iput v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPercent:F

    .line 90
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/other/TCrossView;->readXmlAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p3, -0x1000000

    .line 62
    iput p3, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mColor:I

    const/4 p3, 0x0

    .line 75
    iput p3, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    const/high16 p3, 0x3f800000    # 1.0f

    .line 81
    iput p3, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPercent:F

    .line 95
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/other/TCrossView;->readXmlAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/other/TCrossView;F)V
    .locals 0

    .line 24
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/other/TCrossView;->setPercent(F)V

    return-void
.end method

.method private init()V
    .locals 5

    .line 263
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPaint:Landroid/graphics/Paint;

    .line 264
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mRect:Landroid/graphics/RectF;

    .line 265
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->getPaddingLeft()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 266
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mRect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 267
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mRect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->getPaddingTop()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 268
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mRect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 270
    new-instance v0, Landroid/graphics/PathMeasure;

    invoke-direct {v0}, Landroid/graphics/PathMeasure;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPathMeasure:Landroid/graphics/PathMeasure;

    .line 272
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcTop:Landroid/graphics/Path;

    .line 273
    iget-object v1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mRect:Landroid/graphics/RectF;

    const/high16 v2, 0x43610000    # 225.0f

    const/high16 v3, 0x42340000    # 45.0f

    invoke-virtual {v0, v1, v2, v3}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 274
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcTop:Landroid/graphics/Path;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 275
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {v0}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcLengthTop:F

    .line 277
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcBottom:Landroid/graphics/Path;

    .line 278
    iget-object v1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mRect:Landroid/graphics/RectF;

    invoke-virtual {v0, v1, v3, v3}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 279
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcBottom:Landroid/graphics/Path;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 280
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {v0}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcLengthBottom:F

    .line 282
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcLeft:Landroid/graphics/Path;

    .line 283
    iget-object v1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mRect:Landroid/graphics/RectF;

    const v3, 0x439d8000    # 315.0f

    const/high16 v4, -0x3cf90000    # -135.0f

    invoke-virtual {v0, v1, v3, v4}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 284
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcLeft:Landroid/graphics/Path;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 285
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {v0}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcLengthLeft:F

    .line 287
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcRight:Landroid/graphics/Path;

    .line 288
    iget-object v1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mRect:Landroid/graphics/RectF;

    const/high16 v3, 0x43070000    # 135.0f

    invoke-virtual {v0, v1, v3, v4}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 289
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcRight:Landroid/graphics/Path;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 290
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {v0}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcLengthRight:F

    .line 292
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 293
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 294
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 295
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 296
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v0, 0x2

    .line 298
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    iput-object v1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mFromXY:[F

    .line 299
    new-array v0, v0, [F

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mToXY:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method private readXmlAttributes(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 100
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->TCrossView:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 102
    :try_start_0
    sget p2, Lcom/tamsiree/rxui/R$styleable;->TCrossView_lineColor:I

    const/high16 v0, -0x1000000

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mColor:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 104
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    :catchall_0
    move-exception p2

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 105
    throw p2
.end method

.method private setPercent(F)V
    .locals 0

    .line 253
    iput p1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPercent:F

    .line 254
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->invalidate()V

    return-void
.end method

.method private setPointFromPercent(Landroid/graphics/Path;FF[F)V
    .locals 2

    .line 312
    iget v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p3, v0, p3

    .line 313
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPathMeasure:Landroid/graphics/PathMeasure;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 314
    iget-object p1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPathMeasure:Landroid/graphics/PathMeasure;

    mul-float/2addr p2, p3

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p4, p3}, Landroid/graphics/PathMeasure;->getPosTan(F[F[F)Z

    return-void
.end method


# virtual methods
.method public cross()V
    .locals 2

    const-wide/16 v0, 0x12c

    .line 220
    invoke-virtual {p0, v0, v1}, Lcom/tamsiree/rxui/view/other/TCrossView;->cross(J)V

    return-void
.end method

.method public cross(J)V
    .locals 2

    .line 229
    iget v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    .line 232
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/other/TCrossView;->toggle(J)I

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    .line 110
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 112
    iget-object v1, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcTop:Landroid/graphics/Path;

    iget v2, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcLengthTop:F

    iget v3, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPercent:F

    iget-object v4, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mFromXY:[F

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/tamsiree/rxui/view/other/TCrossView;->setPointFromPercent(Landroid/graphics/Path;FF[F)V

    .line 113
    iget-object v1, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcBottom:Landroid/graphics/Path;

    iget v2, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcLengthBottom:F

    iget v3, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPercent:F

    iget-object v4, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mToXY:[F

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/tamsiree/rxui/view/other/TCrossView;->setPointFromPercent(Landroid/graphics/Path;FF[F)V

    .line 115
    iget-object v1, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mFromXY:[F

    const/4 v2, 0x0

    aget v4, v1, v2

    const/4 v9, 0x1

    aget v5, v1, v9

    iget-object v1, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mToXY:[F

    aget v6, v1, v2

    aget v7, v1, v9

    iget-object v8, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 117
    iget-object v1, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcLeft:Landroid/graphics/Path;

    iget v3, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcLengthLeft:F

    iget v4, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPercent:F

    iget-object v5, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mFromXY:[F

    invoke-direct {v0, v1, v3, v4, v5}, Lcom/tamsiree/rxui/view/other/TCrossView;->setPointFromPercent(Landroid/graphics/Path;FF[F)V

    .line 118
    iget-object v1, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcRight:Landroid/graphics/Path;

    iget v3, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mArcLengthRight:F

    iget v4, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPercent:F

    iget-object v5, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mToXY:[F

    invoke-direct {v0, v1, v3, v4, v5}, Lcom/tamsiree/rxui/view/other/TCrossView;->setPointFromPercent(Landroid/graphics/Path;FF[F)V

    .line 120
    iget-object v1, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mFromXY:[F

    aget v11, v1, v2

    aget v12, v1, v9

    iget-object v1, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mToXY:[F

    aget v13, v1, v2

    aget v14, v1, v9

    iget-object v15, v0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPaint:Landroid/graphics/Paint;

    move-object/from16 v10, p1

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    if-eqz p1, :cond_0

    .line 126
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->init()V

    .line 127
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 2

    .line 145
    instance-of v0, p1, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;

    if-nez v0, :cond_0

    .line 146
    invoke-super {p0, p1}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 150
    :cond_0
    check-cast p1, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;

    .line 151
    invoke-static {p1}, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;->access$000(Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v0, 0x0

    .line 153
    iput v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    .line 156
    :cond_1
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;->getSuperState()Landroid/os/Parcelable;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 133
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    if-nez v0, :cond_0

    .line 135
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 138
    :cond_0
    new-instance v1, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;

    invoke-direct {v1, v0}, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;-><init>(Landroid/os/Parcelable;)V

    .line 139
    iget v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    invoke-static {v1, v0}, Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;->access$002(Lcom/tamsiree/rxui/view/other/TCrossView$CrossViewState;I)I

    return-object v1
.end method

.method public plus()V
    .locals 2

    const-wide/16 v0, 0x12c

    .line 239
    invoke-virtual {p0, v0, v1}, Lcom/tamsiree/rxui/view/other/TCrossView;->plus(J)V

    return-void
.end method

.method public plus(J)V
    .locals 1

    .line 246
    iget v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    if-nez v0, :cond_0

    return-void

    .line 249
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/other/TCrossView;->toggle(J)I

    return-void
.end method

.method public setColor(I)V
    .locals 1

    .line 173
    iput p1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mColor:I

    .line 174
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 175
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPaint:Landroid/graphics/Paint;

    .line 177
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 178
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->invalidate()V

    return-void
.end method

.method public setPadding(IIII)V
    .locals 0

    .line 161
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->setPadding(IIII)V

    .line 162
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->init()V

    return-void
.end method

.method public setPaddingRelative(IIII)V
    .locals 0

    .line 168
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->setPaddingRelative(IIII)V

    .line 169
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/other/TCrossView;->init()V

    return-void
.end method

.method public toggle()I
    .locals 2

    const-wide/16 v0, 0x12c

    .line 188
    invoke-virtual {p0, v0, v1}, Lcom/tamsiree/rxui/view/other/TCrossView;->toggle(J)I

    move-result v0

    return v0
.end method

.method public toggle(J)I
    .locals 5

    .line 199
    iget v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    iput v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    .line 201
    iget v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPercent:F

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v0, v3, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mPercent:F

    const/4 v4, 0x2

    .line 202
    new-array v4, v4, [F

    aput v0, v4, v2

    aput v3, v4, v1

    invoke-static {v4}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 203
    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 204
    invoke-virtual {v0, p1, p2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 205
    new-instance p1, Lcom/tamsiree/rxui/view/other/TCrossView$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/other/TCrossView$1;-><init>(Lcom/tamsiree/rxui/view/other/TCrossView;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 212
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 213
    iget p1, p0, Lcom/tamsiree/rxui/view/other/TCrossView;->mState:I

    return p1
.end method
