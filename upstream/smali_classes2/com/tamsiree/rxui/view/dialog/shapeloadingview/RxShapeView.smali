.class public Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;
.super Landroid/view/View;
.source "RxShapeView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;
    }
.end annotation


# static fields
.field private static final genhao3:F = 1.7320508f

.field private static final mTriangle2Circle:F = 0.25555554f


# instance fields
.field private mAnimPercent:F

.field private mArgbEvaluator:Landroid/animation/ArgbEvaluator;

.field private mCircleColor:I

.field private mControlX:F

.field private mControlY:F

.field private mInterpolator:Landroid/view/animation/Interpolator;

.field public mIsLoading:Z

.field private mMagicNumber:F

.field private mPaint:Landroid/graphics/Paint;

.field private mRectColor:I

.field private mShape:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

.field private mTriangleColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 42
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 28
    sget-object p1, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->SHAPE_CIRCLE:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mShape:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    .line 29
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mInterpolator:Landroid/view/animation/Interpolator;

    .line 30
    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    const p1, 0x3f0d6289

    .line 39
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mMagicNumber:F

    const/4 p1, 0x0

    .line 72
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mIsLoading:Z

    const/4 p1, 0x0

    .line 74
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlX:F

    .line 75
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlY:F

    .line 43
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 28
    sget-object p1, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->SHAPE_CIRCLE:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mShape:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    .line 29
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mInterpolator:Landroid/view/animation/Interpolator;

    .line 30
    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    const p1, 0x3f0d6289

    .line 39
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mMagicNumber:F

    const/4 p1, 0x0

    .line 72
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mIsLoading:Z

    const/4 p1, 0x0

    .line 74
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlX:F

    .line 75
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlY:F

    .line 48
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 52
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 28
    sget-object p1, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->SHAPE_CIRCLE:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mShape:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    .line 29
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mInterpolator:Landroid/view/animation/Interpolator;

    .line 30
    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    const p1, 0x3f0d6289

    .line 39
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mMagicNumber:F

    const/4 p1, 0x0

    .line 72
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mIsLoading:Z

    const/4 p1, 0x0

    .line 74
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlX:F

    .line 75
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlY:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 28
    sget-object p1, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->SHAPE_CIRCLE:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mShape:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    .line 29
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mInterpolator:Landroid/view/animation/Interpolator;

    .line 30
    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    const p1, 0x3f0d6289

    .line 39
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mMagicNumber:F

    const/4 p1, 0x0

    .line 72
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mIsLoading:Z

    const/4 p1, 0x0

    .line 74
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlX:F

    .line 75
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlY:F

    .line 58
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->init()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 62
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    .line 63
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$color;->triangle:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 64
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 65
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 66
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$color;->transparent:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->setBackgroundColor(I)V

    .line 67
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$color;->triangle:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mTriangleColor:I

    .line 68
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$color;->circle:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mCircleColor:I

    .line 69
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$color;->triangle:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mRectColor:I

    return-void
.end method

.method private relativeXFromView(F)F
    .locals 1

    .line 248
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    return v0
.end method

.method private relativeYFromView(F)F
    .locals 1

    .line 252
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method public changeShape()V
    .locals 1

    const/4 v0, 0x1

    .line 257
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mIsLoading:Z

    .line 260
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->invalidate()V

    return-void
.end method

.method public getShape()Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;
    .locals 1

    .line 278
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mShape:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 81
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 83
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-ne v2, v3, :cond_0

    goto :goto_0

    .line 87
    :cond_0
    sget-object v2, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$1;->$SwitchMap$com$tamsiree$rxui$view$dialog$shapeloadingview$RxShapeView$Shape:[I

    iget-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mShape:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x1

    const v4, 0x3d8930a4

    const/4 v5, 0x0

    const/high16 v6, 0x40000000    # 2.0f

    const/high16 v7, 0x3f400000    # 0.75f

    const/high16 v8, 0x3f000000    # 0.5f

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    if-eq v2, v3, :cond_7

    const/4 v3, 0x2

    if-eq v2, v3, :cond_4

    const/4 v3, 0x3

    if-eq v2, v3, :cond_1

    :goto_0
    return-void

    .line 196
    :cond_1
    iget-boolean v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mIsLoading:Z

    if-eqz v2, :cond_3

    .line 199
    iget v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    float-to-double v2, v2

    const-wide v6, 0x3fc3333333333333L    # 0.15

    add-double/2addr v2, v6

    double-to-float v2, v2

    iput v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    cmpl-float v2, v2, v9

    if-ltz v2, :cond_2

    .line 201
    sget-object v2, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->SHAPE_TRIANGLE:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    iput-object v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mShape:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    .line 202
    iput-boolean v5, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mIsLoading:Z

    .line 203
    iput v9, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    .line 205
    :cond_2
    iget-object v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    iget v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    iget v4, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mRectColor:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget v5, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mTriangleColor:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 206
    iget-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 207
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 208
    iget v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    mul-float/2addr v3, v8

    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    invoke-virtual {v2, v3, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 209
    iget v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    mul-float/2addr v3, v8

    sub-float v3, v9, v3

    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v3

    invoke-virtual {v2, v3, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 210
    iget v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlX:F

    iget v4, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    mul-float/2addr v3, v4

    .line 211
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v4

    iget v5, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlY:F

    sub-float/2addr v4, v5

    iget v5, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    mul-float/2addr v4, v5

    .line 213
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v5

    sub-float/2addr v5, v3

    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v6

    sub-float/2addr v6, v4

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 214
    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v5

    add-float/2addr v5, v3

    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v3

    sub-float/2addr v3, v4

    invoke-virtual {v2, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 216
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 219
    iget-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 220
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->invalidate()V

    return-void

    .line 223
    :cond_3
    iget-object v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v5, Lcom/tamsiree/rxui/R$color;->rect:I

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 224
    invoke-direct {v0, v4}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v2

    iput v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlX:F

    .line 225
    invoke-direct {v0, v7}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v2

    iput v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlY:F

    .line 226
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 227
    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 228
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 229
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 230
    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 231
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 232
    iput v10, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    .line 233
    iget-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    .line 131
    :cond_4
    iget-boolean v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mIsLoading:Z

    if-eqz v2, :cond_6

    .line 132
    iget v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mMagicNumber:F

    iget v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    add-float/2addr v2, v3

    float-to-double v3, v3

    const-wide v11, 0x3fbeb851eb851eb8L    # 0.12

    add-double/2addr v3, v11

    double-to-float v3, v3

    .line 133
    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    add-float/2addr v3, v2

    const v4, 0x3ff33333    # 1.9f

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_5

    .line 135
    sget-object v3, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->SHAPE_RECT:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    iput-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mShape:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    .line 136
    iput-boolean v5, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mIsLoading:Z

    .line 138
    :cond_5
    iget-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    iget v4, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    iget v5, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mCircleColor:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v7, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mRectColor:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v3, v4, v5, v7}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 139
    iget-object v4, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 141
    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    .line 143
    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v4

    invoke-virtual {v11, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    div-float/2addr v2, v6

    add-float v3, v2, v8

    .line 144
    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v12

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v13

    .line 145
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v14

    sub-float v2, v8, v2

    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v15

    .line 146
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v16

    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v17

    .line 144
    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 148
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v12

    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v13

    .line 149
    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v14

    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v15

    .line 150
    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v16

    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v17

    .line 147
    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 151
    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v12

    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v13

    .line 152
    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v14

    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v15

    .line 153
    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v16

    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v17

    .line 151
    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 154
    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v12

    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v13

    .line 155
    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v14

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v15

    .line 156
    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v16

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v17

    .line 154
    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 159
    invoke-virtual {v11}, Landroid/graphics/Path;->close()V

    .line 160
    iget-object v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 163
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->invalidate()V

    return-void

    .line 166
    :cond_6
    iget-object v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/tamsiree/rxui/R$color;->circle:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 167
    new-instance v11, Landroid/graphics/Path;

    invoke-direct {v11}, Landroid/graphics/Path;-><init>()V

    .line 169
    iget v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mMagicNumber:F

    .line 170
    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v4

    invoke-virtual {v11, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    div-float/2addr v2, v6

    add-float v3, v2, v8

    .line 171
    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v12

    .line 172
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v14

    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v15

    .line 173
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v16

    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v17

    const/4 v13, 0x0

    .line 171
    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 175
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v12

    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v13

    .line 176
    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v14

    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v15

    .line 177
    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v16

    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v17

    .line 174
    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    sub-float v2, v8, v2

    .line 178
    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v12

    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v13

    .line 179
    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v14

    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v15

    .line 180
    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v16

    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v17

    .line 178
    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 181
    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v12

    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v13

    .line 182
    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v14

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v15

    .line 183
    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v16

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v17

    .line 181
    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 184
    iput v10, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    .line 186
    invoke-virtual {v11}, Landroid/graphics/Path;->close()V

    .line 187
    iget-object v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    .line 90
    :cond_7
    iget-boolean v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mIsLoading:Z

    if-eqz v2, :cond_9

    .line 91
    iget v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    float-to-double v2, v2

    const-wide v11, 0x3fc49f4b8a420dc2L    # 0.1611113

    add-double/2addr v2, v11

    double-to-float v2, v2

    iput v2, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    .line 92
    iget-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mArgbEvaluator:Landroid/animation/ArgbEvaluator;

    iget v11, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mTriangleColor:I

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iget v12, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mCircleColor:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v3, v2, v11, v12}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 93
    iget-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 95
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 96
    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v11

    invoke-virtual {v2, v3, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 98
    iget v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    cmpl-float v3, v3, v9

    if-ltz v3, :cond_8

    .line 99
    sget-object v3, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;->SHAPE_CIRCLE:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    iput-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mShape:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView$Shape;

    .line 100
    iput-boolean v5, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mIsLoading:Z

    .line 101
    iput v9, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    .line 103
    :cond_8
    iget v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlX:F

    iget v5, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    const v11, 0x3e82d82d

    mul-float/2addr v5, v11

    invoke-direct {v0, v5}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v5

    const v12, 0x3fddb3d7

    mul-float/2addr v5, v12

    sub-float/2addr v3, v5

    .line 105
    iget v5, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlY:F

    iget v12, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    mul-float/2addr v12, v11

    invoke-direct {v0, v12}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v12

    sub-float/2addr v5, v12

    .line 106
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v9

    sub-float/2addr v9, v3

    const v12, 0x3f6ed9ec

    invoke-direct {v0, v12}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v12

    invoke-direct {v0, v7}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v13

    invoke-virtual {v2, v9, v5, v12, v13}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 107
    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v9

    iget v12, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    mul-float/2addr v12, v6

    mul-float/2addr v12, v11

    add-float/2addr v12, v7

    invoke-direct {v0, v12}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v6

    invoke-direct {v0, v4}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v4

    invoke-direct {v0, v7}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v7

    invoke-virtual {v2, v9, v6, v4, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 108
    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v4

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v6

    invoke-virtual {v2, v3, v5, v4, v6}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 109
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 110
    iget-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 112
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->invalidate()V

    return-void

    .line 115
    :cond_9
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    .line 116
    iget-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcom/tamsiree/rxui/R$color;->triangle:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 117
    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 118
    invoke-direct {v0, v9}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    const v4, 0x3f5db3d7

    invoke-direct {v0, v4}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v5

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 119
    invoke-direct {v0, v10}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    invoke-direct {v0, v4}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    const v3, 0x3e912614

    .line 120
    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeXFromView(F)F

    move-result v3

    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlX:F

    const/high16 v3, 0x3ec00000    # 0.375f

    .line 121
    invoke-direct {v0, v3}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->relativeYFromView(F)F

    move-result v3

    iput v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mControlY:F

    .line 122
    iput v10, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mAnimPercent:F

    .line 123
    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 124
    iget-object v3, v0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public setVisibility(I)V
    .locals 0

    .line 270
    invoke-super {p0, p1}, Landroid/view/View;->setVisibility(I)V

    if-nez p1, :cond_0

    .line 273
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->invalidate()V

    :cond_0
    return-void
.end method
