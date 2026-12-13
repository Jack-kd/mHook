.class public Lcom/tamsiree/rxui/view/ticker/RxTickerView;
.super Landroid/view/View;
.source "RxTickerView.java"


# static fields
.field private static final DEFAULT_ANIMATION_DURATION:I = 0x15e

.field private static final DEFAULT_ANIMATION_INTERPOLATOR:Landroid/view/animation/Interpolator;

.field private static final DEFAULT_GRAVITY:I = 0x800003

.field private static final DEFAULT_TEXT_COLOR:I = -0x1000000

.field private static final DEFAULT_TEXT_SIZE:I = 0xc


# instance fields
.field private animateMeasurementChange:Z

.field private animationDurationInMillis:J

.field private animationInterpolator:Landroid/view/animation/Interpolator;

.field private final animator:Landroid/animation/ValueAnimator;

.field private final columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

.field private gravity:I

.field private lastMeasuredDesiredHeight:I

.field private lastMeasuredDesiredWidth:I

.field private final metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

.field private textColor:I

.field protected final textPaint:Landroid/graphics/Paint;

.field private textSize:F

.field private final viewBounds:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 48
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    sput-object v0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->DEFAULT_ANIMATION_INTERPOLATOR:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 72
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 52
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textPaint:Landroid/graphics/Paint;

    .line 54
    new-instance v2, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    invoke-direct {v2, v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;-><init>(Landroid/graphics/Paint;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    .line 55
    new-instance v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;-><init>(Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    .line 56
    new-array v0, v1, [F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    .line 59
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->viewBounds:Landroid/graphics/Rect;

    const/4 v0, 0x0

    .line 73
    invoke-virtual {p0, p1, v0, v1, v1}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 77
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 52
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textPaint:Landroid/graphics/Paint;

    .line 54
    new-instance v2, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    invoke-direct {v2, v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;-><init>(Landroid/graphics/Paint;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    .line 55
    new-instance v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;-><init>(Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    .line 56
    new-array v0, v1, [F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    .line 59
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->viewBounds:Landroid/graphics/Rect;

    .line 78
    invoke-virtual {p0, p1, p2, v1, v1}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 82
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 52
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textPaint:Landroid/graphics/Paint;

    .line 54
    new-instance v2, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    invoke-direct {v2, v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;-><init>(Landroid/graphics/Paint;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    .line 55
    new-instance v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;-><init>(Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    .line 56
    new-array v0, v1, [F

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    aput v2, v0, v1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    .line 59
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->viewBounds:Landroid/graphics/Rect;

    .line 83
    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 3

    .line 88
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 52
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textPaint:Landroid/graphics/Paint;

    .line 54
    new-instance v2, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    invoke-direct {v2, v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;-><init>(Landroid/graphics/Paint;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    .line 55
    new-instance v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;-><init>(Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    .line 56
    new-array v0, v1, [F

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    aput v1, v0, v2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    .line 59
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->viewBounds:Landroid/graphics/Rect;

    .line 89
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/ticker/RxTickerView;)Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/ticker/RxTickerView;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->checkForRelayout()V

    return-void
.end method

.method private checkForRelayout()V
    .locals 5

    .line 419
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->lastMeasuredDesiredWidth:I

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->computeDesiredWidth()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v3

    .line 420
    :goto_0
    iget v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->lastMeasuredDesiredHeight:I

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->computeDesiredHeight()I

    move-result v4

    if-eq v1, v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    if-nez v0, :cond_3

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    return-void

    .line 423
    :cond_3
    :goto_2
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->requestLayout()V

    return-void
.end method

.method private computeDesiredHeight()I
    .locals 2

    .line 434
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;->getCharHeight()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private computeDesiredWidth()I
    .locals 2

    .line 428
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animateMeasurementChange:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    .line 429
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->getCurrentWidth()F

    move-result v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->getMinimumRequiredWidth()F

    move-result v0

    :goto_0
    float-to-int v0, v0

    .line 430
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->getPaddingLeft()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->getPaddingRight()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private onTextPaintMeasurementChanged()V
    .locals 1

    .line 441
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;->invalidate()V

    .line 442
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->checkForRelayout()V

    .line 443
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->invalidate()V

    return-void
.end method

.method private realignAndClipCanvasForGravity(Landroid/graphics/Canvas;)V
    .locals 4

    .line 509
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->getCurrentWidth()F

    move-result v0

    .line 510
    iget-object v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;->getCharHeight()F

    move-result v1

    .line 511
    iget v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->gravity:I

    iget-object v3, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->viewBounds:Landroid/graphics/Rect;

    invoke-static {p1, v2, v3, v0, v1}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->realignAndClipCanvasForGravity(Landroid/graphics/Canvas;ILandroid/graphics/Rect;FF)V

    return-void
.end method

.method static realignAndClipCanvasForGravity(Landroid/graphics/Canvas;ILandroid/graphics/Rect;FF)V
    .locals 7

    .line 517
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 518
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v1

    and-int/lit8 v2, p1, 0x10

    const/high16 v3, 0x40000000    # 2.0f

    const/4 v4, 0x0

    const/16 v5, 0x10

    if-ne v2, v5, :cond_0

    .line 523
    iget v2, p2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    int-to-float v5, v1

    sub-float/2addr v5, p4

    div-float/2addr v5, v3

    add-float/2addr v2, v5

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    and-int/lit8 v5, p1, 0x1

    const/4 v6, 0x1

    if-ne v5, v6, :cond_1

    .line 526
    iget v5, p2, Landroid/graphics/Rect;->left:I

    int-to-float v5, v5

    int-to-float v6, v0

    sub-float/2addr v6, p3

    div-float/2addr v6, v3

    add-float/2addr v5, v6

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    and-int/lit8 v3, p1, 0x30

    const/16 v6, 0x30

    if-ne v3, v6, :cond_2

    move v2, v4

    :cond_2
    and-int/lit8 v3, p1, 0x50

    const/16 v6, 0x50

    if-ne v3, v6, :cond_3

    .line 532
    iget v2, p2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    int-to-float v1, v1

    sub-float/2addr v1, p4

    add-float/2addr v2, v1

    :cond_3
    const v1, 0x800003

    and-int v3, p1, v1

    if-ne v3, v1, :cond_4

    move v5, v4

    :cond_4
    const v1, 0x800005

    and-int/2addr p1, v1

    if-ne p1, v1, :cond_5

    .line 538
    iget p1, p2, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    int-to-float p2, v0

    sub-float/2addr p2, p3

    add-float v5, p1, p2

    .line 541
    :cond_5
    invoke-virtual {p0, v5, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 542
    invoke-virtual {p0, v4, v4, p3, p4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    return-void
.end method


# virtual methods
.method public addAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    .line 397
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public getAnimateMeasurementChange()Z
    .locals 1

    .line 387
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animateMeasurementChange:Z

    return v0
.end method

.method public getAnimationDuration()J
    .locals 2

    .line 314
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animationDurationInMillis:J

    return-wide v0
.end method

.method public getAnimationInterpolator()Landroid/view/animation/Interpolator;
    .locals 1

    .line 331
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animationInterpolator:Landroid/view/animation/Interpolator;

    return-object v0
.end method

.method public getGravity()I
    .locals 1

    .line 349
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->gravity:I

    return v0
.end method

.method public getTextColor()I
    .locals 1

    .line 255
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textColor:I

    return v0
.end method

.method public getTextSize()F
    .locals 1

    .line 276
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textSize:F

    return v0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
    .locals 1

    .line 297
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    return-object v0
.end method

.method protected init(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 4

    .line 105
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    .line 109
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x2

    .line 108
    invoke-static {v2, v1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    .line 113
    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->ticker_TickerView:[I

    invoke-virtual {p1, p2, v1, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 116
    sget p3, Lcom/tamsiree/rxui/R$styleable;->ticker_TickerView_android_textAppearance:I

    const/4 p4, -0x1

    invoke-virtual {p2, p3, p4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    const/4 v1, 0x0

    const/high16 v2, -0x1000000

    if-eq p3, p4, :cond_0

    const p4, 0x1010095

    const v3, 0x1010098

    .line 121
    filled-new-array {p4, v3}, [I

    move-result-object p4

    invoke-virtual {p1, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(I[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 129
    invoke-virtual {p1, v1, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    const/4 p3, 0x1

    .line 130
    invoke-virtual {p1, p3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    .line 132
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 136
    :cond_0
    sget p1, Lcom/tamsiree/rxui/R$styleable;->ticker_TickerView_android_gravity:I

    const p3, 0x800003

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    .line 137
    sget p3, Lcom/tamsiree/rxui/R$styleable;->ticker_TickerView_android_textColor:I

    invoke-virtual {p2, p3, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    .line 138
    sget p4, Lcom/tamsiree/rxui/R$styleable;->ticker_TickerView_android_textSize:I

    invoke-virtual {p2, p4, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p4

    .line 141
    sget-object v0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->DEFAULT_ANIMATION_INTERPOLATOR:Landroid/view/animation/Interpolator;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animationInterpolator:Landroid/view/animation/Interpolator;

    .line 142
    sget v0, Lcom/tamsiree/rxui/R$styleable;->ticker_TickerView_ticker_animationDuration:I

    const/16 v2, 0x15e

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    int-to-long v2, v0

    iput-wide v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animationDurationInMillis:J

    .line 144
    sget v0, Lcom/tamsiree/rxui/R$styleable;->ticker_TickerView_ticker_animateMeasurementChange:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animateMeasurementChange:Z

    .line 146
    iput p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->gravity:I

    .line 147
    invoke-virtual {p0, p3}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->setTextColor(I)V

    .line 148
    invoke-virtual {p0, p4}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->setTextSize(F)V

    .line 150
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 152
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/tamsiree/rxui/view/ticker/RxTickerView$1;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView$1;-><init>(Lcom/tamsiree/rxui/view/ticker/RxTickerView;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 160
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/tamsiree/rxui/view/ticker/RxTickerView$2;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView$2;-><init>(Lcom/tamsiree/rxui/view/ticker/RxTickerView;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 494
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 496
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 498
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->realignAndClipCanvasForGravity(Landroid/graphics/Canvas;)V

    .line 501
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;->getCharBaseline()F

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 503
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 505
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 3

    .line 448
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 449
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 450
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 451
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    .line 453
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->computeDesiredWidth()I

    move-result v2

    iput v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->lastMeasuredDesiredWidth:I

    .line 454
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->computeDesiredHeight()I

    move-result v2

    iput v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->lastMeasuredDesiredHeight:I

    const/high16 v2, -0x80000000

    if-eq v0, v2, :cond_1

    if-eqz v0, :cond_0

    goto :goto_0

    .line 463
    :cond_0
    iget p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->lastMeasuredDesiredWidth:I

    goto :goto_0

    .line 460
    :cond_1
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->lastMeasuredDesiredWidth:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_0
    if-eq v1, v2, :cond_3

    if-eqz v1, :cond_2

    goto :goto_1

    .line 476
    :cond_2
    iget p2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->lastMeasuredDesiredHeight:I

    goto :goto_1

    .line 473
    :cond_3
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->lastMeasuredDesiredHeight:I

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 482
    :goto_1
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2

    .line 487
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 488
    iget-object p3, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->viewBounds:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->getPaddingLeft()I

    move-result p4

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->getPaddingRight()I

    move-result v1

    sub-int/2addr p1, v1

    .line 489
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->getPaddingBottom()I

    move-result v1

    sub-int/2addr p2, v1

    .line 488
    invoke-virtual {p3, p4, v0, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public removeAnimatorListener(Landroid/animation/Animator$AnimatorListener;)V
    .locals 1

    .line 407
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->removeListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public setAnimateMeasurementChange(Z)V
    .locals 0

    .line 380
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animateMeasurementChange:Z

    return-void
.end method

.method public setAnimationDuration(J)V
    .locals 0

    .line 324
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animationDurationInMillis:J

    return-void
.end method

.method public setAnimationInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 0

    .line 341
    iput-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animationInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public setCharacterList([C)V
    .locals 3

    .line 192
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-char v2, p1, v1

    if-nez v2, :cond_0

    .line 203
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->setCharacterList([C)V

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 200
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Missing RxTickerUtils#EMPTY_CHAR in character list"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setGravity(I)V
    .locals 1

    .line 359
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->gravity:I

    if-eq v0, p1, :cond_0

    .line 360
    iput p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->gravity:I

    .line 361
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 2

    .line 214
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->getCurrentWidth()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->setText(Ljava/lang/String;Z)V

    return-void
.end method

.method public declared-synchronized setText(Ljava/lang/String;Z)V
    .locals 2

    monitor-enter p0

    if-nez p1, :cond_0

    const/4 v0, 0x0

    .line 225
    :try_start_0
    new-array v0, v0, [C

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    .line 227
    :goto_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    invoke-virtual {v1, v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->shouldDebounceText([C)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 228
    monitor-exit p0

    return-void

    .line 231
    :cond_1
    :try_start_1
    iget-object v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    invoke-virtual {v1, v0}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->setText([C)V

    .line 232
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->setContentDescription(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_3

    .line 236
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 237
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->cancel()V

    .line 240
    :cond_2
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    iget-wide v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animationDurationInMillis:J

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 241
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animationInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 242
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->animator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_1

    .line 244
    :cond_3
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->setAnimationProgress(F)V

    .line 245
    iget-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->columnManager:Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumnManager;->onAnimationEnd()V

    .line 246
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->checkForRelayout()V

    .line 247
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->invalidate()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 249
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p1
.end method

.method public setTextColor(I)V
    .locals 1

    .line 265
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textColor:I

    if-eq v0, p1, :cond_0

    .line 266
    iput p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textColor:I

    .line 267
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 268
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setTextSize(F)V
    .locals 1

    .line 286
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textSize:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 287
    iput p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textSize:F

    .line 288
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 289
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->onTextPaintMeasurementChanged()V

    :cond_0
    return-void
.end method

.method public setTypeface(Landroid/graphics/Typeface;)V
    .locals 1

    .line 306
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 307
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerView;->onTextPaintMeasurementChanged()V

    return-void
.end method
