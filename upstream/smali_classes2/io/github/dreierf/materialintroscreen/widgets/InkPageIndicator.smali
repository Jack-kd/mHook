.class public Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;
.super Landroid/view/View;
.source "InkPageIndicator.java"

# interfaces
.implements Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$LeftwardStartPredicate;,
        Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$RightwardStartPredicate;,
        Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;,
        Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;,
        Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;,
        Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingStartAnimator;,
        Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;
    }
.end annotation


# static fields
.field private static final DEFAULT_ANIM_DURATION:I = 0x190

.field private static final DEFAULT_DOT_SIZE:I = 0x8

.field private static final DEFAULT_GAP:I = 0xc

.field private static final DEFAULT_SELECTED_COLOUR:I = -0x1

.field private static final DEFAULT_UNSELECTED_COLOUR:I = -0x7f000001

.field private static final INVALID_FRACTION:F = -1.0f

.field private static final MINIMAL_REVEAL:F = 1.0E-5f


# instance fields
.field private animDuration:J

.field private animHalfDuration:J

.field private combinedUnselectedPath:Landroid/graphics/Path;

.field controlX1:F

.field controlX2:F

.field controlY1:F

.field controlY2:F

.field private currentPage:I

.field private dotBottomY:F

.field private dotCenterX:[F

.field private dotCenterY:F

.field private dotDiameter:I

.field private dotRadius:F

.field private dotRevealFractions:[F

.field private dotTopY:F

.field endX1:F

.field endX2:F

.field endY1:F

.field endY2:F

.field private gap:I

.field private halfDotRadius:F

.field private final interpolator:Landroid/view/animation/Interpolator;

.field private isAttachedToWindow:Z

.field private joiningFractions:[F

.field private moveAnimation:Landroid/animation/ValueAnimator;

.field private pageChanging:Z

.field private pageCount:I

.field private previousPage:I

.field private final rectF:Landroid/graphics/RectF;

.field private retreatAnimation:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

.field private retreatingJoinX1:F

.field private retreatingJoinX2:F

.field private revealAnimations:[Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

.field private selectedDotInPosition:Z

.field private selectedDotX:F

.field private final selectedPaint:Landroid/graphics/Paint;

.field private unselectedColour:I

.field private final unselectedDotLeftPath:Landroid/graphics/Path;

.field private final unselectedDotPath:Landroid/graphics/Path;

.field private final unselectedDotRightPath:Landroid/graphics/Path;

.field private unselectedPaint:Landroid/graphics/Paint;

.field private viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 79
    invoke-direct {p0, p1, v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 83
    invoke-direct {p0, p1, p2, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4

    .line 87
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 89
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    float-to-int p1, p1

    .line 91
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lio/github/dreierf/materialintroscreen/R$styleable;->InkPageIndicator:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v1, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 94
    sget p3, Lio/github/dreierf/materialintroscreen/R$styleable;->InkPageIndicator_dotDiameter:I

    mul-int/lit8 v0, p1, 0x8

    invoke-virtual {p2, p3, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p3

    iput p3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotDiameter:I

    .line 95
    div-int/lit8 p3, p3, 0x2

    int-to-float p3, p3

    iput p3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p3, v0

    .line 96
    iput p3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->halfDotRadius:F

    .line 97
    sget p3, Lio/github/dreierf/materialintroscreen/R$styleable;->InkPageIndicator_dotGap:I

    mul-int/lit8 p1, p1, 0xc

    invoke-virtual {p2, p3, p1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->gap:I

    .line 98
    sget p1, Lio/github/dreierf/materialintroscreen/R$styleable;->InkPageIndicator_animationDuration:I

    const/16 p3, 0x190

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p1

    int-to-long v0, p1

    iput-wide v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->animDuration:J

    const-wide/16 v2, 0x2

    .line 99
    div-long/2addr v0, v2

    iput-wide v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->animHalfDuration:J

    .line 100
    sget p1, Lio/github/dreierf/materialintroscreen/R$styleable;->InkPageIndicator_pageIndicatorColor:I

    const p3, -0x7f000001

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedColour:I

    .line 101
    sget p1, Lio/github/dreierf/materialintroscreen/R$styleable;->InkPageIndicator_currentPageIndicatorColor:I

    const/4 p3, -0x1

    invoke-virtual {p2, p1, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    .line 102
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 104
    new-instance p2, Landroid/graphics/Paint;

    const/4 p3, 0x1

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedPaint:Landroid/graphics/Paint;

    .line 105
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedColour:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 106
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedPaint:Landroid/graphics/Paint;

    .line 107
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 108
    new-instance p1, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;

    invoke-direct {p1}, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->interpolator:Landroid/view/animation/Interpolator;

    .line 110
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->combinedUnselectedPath:Landroid/graphics/Path;

    .line 111
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    .line 112
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotLeftPath:Landroid/graphics/Path;

    .line 113
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotRightPath:Landroid/graphics/Path;

    .line 114
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    .line 116
    invoke-virtual {p0, p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method static synthetic access$000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)I
    .locals 0

    .line 26
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getCount()I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;I)V
    .locals 0

    .line 26
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setPageCount(I)V

    return-void
.end method

.method static synthetic access$1000(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[F
    .locals 0

    .line 26
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterX:[F

    return-object p0
.end method

.method static synthetic access$1100(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F
    .locals 0

    .line 26
    iget p0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    return p0
.end method

.method static synthetic access$1200(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)[Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;
    .locals 0

    .line 26
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->revealAnimations:[Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    return-object p0
.end method

.method static synthetic access$1202(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;[Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;)[Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;
    .locals 0

    .line 26
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->revealAnimations:[Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRevealAnimator;

    return-object p1
.end method

.method static synthetic access$1300(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F
    .locals 0

    .line 26
    iget p0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX1:F

    return p0
.end method

.method static synthetic access$1302(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)F
    .locals 0

    .line 26
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX1:F

    return p1
.end method

.method static synthetic access$1400(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F
    .locals 0

    .line 26
    iget p0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX2:F

    return p0
.end method

.method static synthetic access$1402(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)F
    .locals 0

    .line 26
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX2:F

    return p1
.end method

.method static synthetic access$1500(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;IF)V
    .locals 0

    .line 26
    invoke-direct {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setDotRevealFraction(IF)V

    return-void
.end method

.method static synthetic access$200(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->resetState()V

    return-void
.end method

.method static synthetic access$302(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;Z)Z
    .locals 0

    .line 26
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageChanging:Z

    return p1
.end method

.method static synthetic access$400(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)F
    .locals 0

    .line 26
    iget p0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedDotX:F

    return p0
.end method

.method static synthetic access$402(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)F
    .locals 0

    .line 26
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedDotX:F

    return p1
.end method

.method static synthetic access$500(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;
    .locals 0

    .line 26
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatAnimation:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    return-object p0
.end method

.method static synthetic access$602(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;Z)Z
    .locals 0

    .line 26
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedDotInPosition:Z

    return p1
.end method

.method static synthetic access$800(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)J
    .locals 2

    .line 26
    iget-wide v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->animHalfDuration:J

    return-wide v0
.end method

.method static synthetic access$900(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)Landroid/view/animation/Interpolator;
    .locals 0

    .line 26
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->interpolator:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method private calculateDotPositions(I)V
    .locals 5

    .line 178
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getPaddingLeft()I

    move-result v0

    .line 179
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getPaddingTop()I

    move-result v1

    .line 180
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getPaddingRight()I

    move-result v2

    sub-int/2addr p1, v2

    .line 182
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getRequiredWidth()I

    move-result v2

    sub-int/2addr p1, v0

    sub-int/2addr p1, v2

    .line 183
    div-int/lit8 p1, p1, 0x2

    add-int/2addr v0, p1

    int-to-float p1, v0

    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    add-float/2addr p1, v0

    .line 185
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageCount:I

    new-array v0, v0, [F

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterX:[F

    const/4 v0, 0x0

    .line 186
    :goto_0
    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageCount:I

    if-ge v0, v2, :cond_0

    .line 187
    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterX:[F

    iget v3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotDiameter:I

    iget v4, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->gap:I

    add-int/2addr v3, v4

    mul-int/2addr v3, v0

    int-to-float v3, v3

    add-float/2addr v3, p1

    aput v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    int-to-float p1, v1

    .line 189
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotTopY:F

    .line 190
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    add-float/2addr p1, v0

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterY:F

    .line 191
    iget p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotDiameter:I

    add-int/2addr v1, p1

    int-to-float p1, v1

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    .line 193
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setCurrentPageImmediate()V

    return-void
.end method

.method private createMoveSelectedAnimator(FIII)Landroid/animation/ValueAnimator;
    .locals 7

    .line 489
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedDotX:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x1

    aput p1, v1, v0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 491
    new-instance v1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    const/high16 v2, 0x3e800000    # 0.25f

    if-le p3, p2, :cond_0

    new-instance v3, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$RightwardStartPredicate;

    iget v4, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedDotX:F

    sub-float v4, p1, v4

    mul-float/2addr v4, v2

    sub-float/2addr p1, v4

    invoke-direct {v3, p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$RightwardStartPredicate;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)V

    goto :goto_0

    :cond_0
    new-instance v3, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$LeftwardStartPredicate;

    iget v4, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedDotX:F

    sub-float/2addr v4, p1

    mul-float/2addr v4, v2

    add-float/2addr p1, v4

    invoke-direct {v3, p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$LeftwardStartPredicate;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;F)V

    :goto_0
    move-object v2, p0

    move v4, p3

    move v5, p4

    move-object v6, v3

    move v3, p2

    invoke-direct/range {v1 .. v6}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;IIILio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$StartPredicate;)V

    iput-object v1, v2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatAnimation:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;

    .line 495
    new-instance p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$2;

    invoke-direct {p1, p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$2;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V

    invoke-virtual {v1, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$PendingRetreatAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 502
    new-instance p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$3;

    invoke-direct {p1, p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$3;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 510
    new-instance p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$4;

    invoke-direct {p1, p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$4;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 522
    iget-boolean p1, v2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedDotInPosition:Z

    const-wide/16 p2, 0x4

    if-eqz p1, :cond_1

    iget-wide v3, v2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->animDuration:J

    div-long/2addr v3, p2

    goto :goto_1

    :cond_1
    const-wide/16 v3, 0x0

    :goto_1
    invoke-virtual {v0, v3, v4}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 523
    iget-wide v3, v2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->animDuration:J

    const-wide/16 v5, 0x3

    mul-long/2addr v3, v5

    div-long/2addr v3, p2

    invoke-virtual {v0, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 524
    iget-object p1, v2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->interpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object v0
.end method

.method private drawSelected(Landroid/graphics/Canvas;)V
    .locals 4

    .line 458
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedDotX:F

    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterY:F

    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawUnselected(Landroid/graphics/Canvas;)V
    .locals 8

    .line 285
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->combinedUnselectedPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    const/4 v0, 0x0

    :goto_0
    move v2, v0

    .line 287
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageCount:I

    const/high16 v1, -0x40800000    # -1.0f

    if-ge v2, v0, :cond_2

    add-int/lit8 v3, v0, -0x1

    if-ne v2, v3, :cond_0

    move v3, v2

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v2, 0x1

    .line 296
    :goto_1
    iget-object v4, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterX:[F

    move v5, v3

    aget v3, v4, v2

    aget v4, v4, v5

    add-int/lit8 v0, v0, -0x1

    if-ne v2, v0, :cond_1

    goto :goto_2

    :cond_1
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->joiningFractions:[F

    aget v1, v0, v2

    :goto_2
    move v5, v1

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRevealFractions:[F

    aget v6, v0, v2

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getUnselectedPath(IFFFF)Landroid/graphics/Path;

    move-result-object v0

    move v7, v2

    move-object v2, v1

    move v1, v7

    .line 302
    iget-object v3, v2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->combinedUnselectedPath:Landroid/graphics/Path;

    invoke-virtual {v0, v3}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 303
    iget-object v3, v2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->combinedUnselectedPath:Landroid/graphics/Path;

    invoke-virtual {v3, v0}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    add-int/lit8 v0, v1, 0x1

    goto :goto_0

    :cond_2
    move-object v2, p0

    .line 306
    iget v0, v2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX1:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_3

    .line 307
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getRetreatingJoinPath()Landroid/graphics/Path;

    move-result-object v0

    .line 308
    iget-object v1, v2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->combinedUnselectedPath:Landroid/graphics/Path;

    invoke-virtual {v1, v0}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 311
    :cond_3
    iget-object v0, v2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->combinedUnselectedPath:Landroid/graphics/Path;

    iget-object v1, v2, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private getCount()I
    .locals 1

    .line 120
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getAdapter()Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getCount()I

    move-result v0

    return v0
.end method

.method private getDesiredHeight()I
    .locals 2

    .line 256
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getPaddingTop()I

    move-result v0

    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotDiameter:I

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private getDesiredWidth()I
    .locals 2

    .line 264
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getPaddingLeft()I

    move-result v0

    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getRequiredWidth()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getPaddingRight()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private getRequiredWidth()I
    .locals 3

    .line 260
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageCount:I

    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotDiameter:I

    mul-int/2addr v1, v0

    add-int/lit8 v0, v0, -0x1

    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->gap:I

    mul-int/2addr v0, v2

    add-int/2addr v1, v0

    return v1
.end method

.method private getRetreatingJoinPath()Landroid/graphics/Path;
    .locals 5

    .line 451
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 452
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX1:F

    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotTopY:F

    iget v3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX2:F

    iget v4, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 453
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v2, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 454
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    return-object v0
.end method

.method private getUnselectedPath(IFFFF)Landroid/graphics/Path;
    .locals 24

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v6, p2

    move/from16 v8, p3

    move/from16 v9, p4

    move/from16 v10, p5

    .line 315
    iget-object v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->rewind()V

    .line 317
    invoke-direct {v0, v1, v9, v10}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->isDotNotJoining(IFF)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 318
    iget-object v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    iget-object v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterX:[F

    aget v1, v3, v1

    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterY:F

    iget v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    sget-object v5, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v1, v3, v4, v5}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 321
    :cond_0
    invoke-direct {v0, v9}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->isDotJoining(F)Z

    move-result v1

    const/high16 v11, 0x43340000    # 180.0f

    const/high16 v12, 0x42b40000    # 90.0f

    const/4 v13, 0x1

    if-eqz v1, :cond_1

    .line 323
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotLeftPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->rewind()V

    .line 324
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotLeftPath:Landroid/graphics/Path;

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    invoke-virtual {v1, v6, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 325
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    sub-float v3, v6, v2

    iget v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotTopY:F

    add-float/2addr v2, v6

    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 326
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotLeftPath:Landroid/graphics/Path;

    iget-object v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v12, v11, v13}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 328
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    add-float/2addr v1, v6

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->gap:I

    int-to-float v2, v2

    mul-float/2addr v2, v9

    add-float/2addr v1, v2

    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX1:F

    .line 329
    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterY:F

    iput v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY1:F

    .line 330
    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->halfDotRadius:F

    add-float v15, v6, v3

    iput v15, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX1:F

    .line 331
    iget v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotTopY:F

    iput v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY1:F

    .line 332
    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX2:F

    sub-float v3, v2, v3

    .line 333
    iput v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY2:F

    .line 334
    iget-object v14, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotLeftPath:Landroid/graphics/Path;

    move/from16 v19, v1

    move/from16 v17, v1

    move/from16 v20, v2

    move/from16 v18, v3

    move/from16 v16, v4

    invoke-virtual/range {v14 .. v20}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 338
    iput v6, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX2:F

    .line 339
    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY2:F

    .line 340
    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX1:F

    iput v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX1:F

    .line 341
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY1:F

    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->halfDotRadius:F

    add-float/2addr v1, v3

    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY1:F

    add-float v4, v6, v3

    .line 342
    iput v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX2:F

    .line 343
    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY2:F

    move v3, v1

    .line 344
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotLeftPath:Landroid/graphics/Path;

    move v7, v5

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v14, v6

    .line 348
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    iget-object v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotLeftPath:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 350
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotRightPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->rewind()V

    .line 351
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotRightPath:Landroid/graphics/Path;

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    invoke-virtual {v1, v8, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 353
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    sub-float v3, v8, v2

    iget v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotTopY:F

    add-float/2addr v2, v8

    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 354
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotRightPath:Landroid/graphics/Path;

    iget-object v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    const/high16 v3, -0x3ccc0000    # -180.0f

    invoke-virtual {v1, v2, v12, v3, v13}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 356
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    sub-float v1, v8, v1

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->gap:I

    int-to-float v2, v2

    mul-float/2addr v2, v9

    sub-float/2addr v1, v2

    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX1:F

    .line 357
    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterY:F

    iput v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY1:F

    .line 358
    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->halfDotRadius:F

    sub-float v4, v8, v3

    iput v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX1:F

    .line 359
    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotTopY:F

    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY1:F

    .line 360
    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX2:F

    sub-float v3, v2, v3

    .line 361
    iput v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY2:F

    .line 362
    iget-object v15, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotRightPath:Landroid/graphics/Path;

    move/from16 v20, v1

    move/from16 v18, v1

    move/from16 v21, v2

    move/from16 v19, v3

    move/from16 v16, v4

    move/from16 v17, v5

    invoke-virtual/range {v15 .. v21}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 366
    iput v8, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX2:F

    .line 367
    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY2:F

    .line 368
    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX1:F

    iput v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX1:F

    .line 369
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY1:F

    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->halfDotRadius:F

    add-float/2addr v1, v3

    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY1:F

    sub-float v4, v8, v3

    .line 370
    iput v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX2:F

    .line 371
    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY2:F

    move v3, v1

    .line 372
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotRightPath:Landroid/graphics/Path;

    move v7, v5

    move v6, v8

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 375
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    iget-object v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotRightPath:Landroid/graphics/Path;

    invoke-virtual {v1, v2}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    goto :goto_0

    :cond_1
    move v14, v6

    move v6, v8

    :goto_0
    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v1, v9, v1

    const/high16 v8, -0x40800000    # -1.0f

    const/high16 v15, 0x3f800000    # 1.0f

    if-lez v1, :cond_2

    cmpg-float v1, v9, v15

    if-gez v1, :cond_2

    .line 378
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX1:F

    cmpl-float v1, v1, v8

    if-nez v1, :cond_2

    const v1, 0x3e4ccccd    # 0.2f

    sub-float v1, v9, v1

    const/high16 v2, 0x3fa00000    # 1.25f

    mul-float v16, v1, v2

    .line 381
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    invoke-virtual {v1, v14, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 382
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    sub-float v3, v14, v2

    iget v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotTopY:F

    add-float/2addr v2, v14

    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 383
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    iget-object v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    invoke-virtual {v1, v2, v12, v11, v13}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 385
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    add-float v2, v14, v1

    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->gap:I

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    add-float/2addr v2, v3

    iput v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX1:F

    .line 386
    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterY:F

    mul-float v4, v16, v1

    sub-float/2addr v3, v4

    iput v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY1:F

    mul-float v4, v16, v1

    sub-float v4, v2, v4

    .line 387
    iput v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX1:F

    .line 388
    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotTopY:F

    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY1:F

    sub-float v12, v15, v16

    mul-float/2addr v1, v12

    sub-float v1, v2, v1

    .line 389
    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX2:F

    .line 390
    iput v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY2:F

    .line 391
    iget-object v7, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    move/from16 v23, v3

    move/from16 v20, v1

    move/from16 v22, v2

    move/from16 v21, v3

    move/from16 v18, v4

    move/from16 v19, v5

    move-object/from16 v17, v7

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 395
    iput v6, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX2:F

    .line 396
    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotTopY:F

    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY2:F

    .line 397
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX1:F

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    mul-float v3, v12, v2

    add-float/2addr v3, v1

    iput v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX1:F

    move v4, v2

    move v2, v3

    .line 398
    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY1:F

    iput v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY1:F

    mul-float v4, v4, v16

    add-float/2addr v4, v1

    .line 399
    iput v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX2:F

    .line 400
    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY2:F

    .line 401
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    move v7, v5

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 405
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    sub-float v3, p3, v2

    iget v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotTopY:F

    add-float v2, p3, v2

    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 406
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    iget-object v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    const/high16 v3, 0x43870000    # 270.0f

    invoke-virtual {v1, v2, v3, v11, v13}, Landroid/graphics/Path;->arcTo(Landroid/graphics/RectF;FFZ)V

    .line 408
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterY:F

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    mul-float v3, v16, v2

    add-float/2addr v1, v3

    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY1:F

    .line 409
    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX1:F

    mul-float v4, v16, v2

    add-float/2addr v4, v3

    iput v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX1:F

    .line 410
    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY1:F

    mul-float/2addr v2, v12

    add-float/2addr v2, v3

    .line 411
    iput v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX2:F

    .line 412
    iput v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY2:F

    .line 413
    iget-object v6, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    move/from16 v23, v1

    move/from16 v21, v1

    move/from16 v20, v2

    move/from16 v22, v3

    move/from16 v18, v4

    move/from16 v19, v5

    move-object/from16 v17, v6

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 417
    iput v14, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX2:F

    .line 418
    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY2:F

    .line 419
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endX1:F

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    mul-float/2addr v12, v2

    sub-float v3, v1, v12

    iput v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX1:F

    move v4, v2

    move v2, v3

    .line 420
    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->endY1:F

    iput v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY1:F

    mul-float v16, v16, v4

    sub-float v4, v1, v16

    .line 421
    iput v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlX2:F

    .line 422
    iput v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->controlY2:F

    .line 423
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    move v7, v5

    move v6, v14

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    goto :goto_1

    :cond_2
    move v6, v14

    :goto_1
    cmpl-float v1, v9, v15

    if-nez v1, :cond_3

    .line 427
    iget v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX1:F

    cmpl-float v1, v1, v8

    if-nez v1, :cond_3

    .line 428
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    sub-float v3, v6, v2

    iget v4, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotTopY:F

    add-float v2, p3, v2

    iget v5, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotBottomY:F

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 429
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    iget-object v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->rectF:Landroid/graphics/RectF;

    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    :cond_3
    const v1, 0x3727c5ac    # 1.0E-5f

    cmpl-float v1, v10, v1

    if-lez v1, :cond_4

    .line 433
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    iget v2, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterY:F

    iget v3, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRadius:F

    mul-float/2addr v3, v10

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v6, v2, v3, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 437
    :cond_4
    iget-object v1, v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedDotPath:Landroid/graphics/Path;

    return-object v1
.end method

.method private isDotAnimationStarted()Z
    .locals 1

    .line 208
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterX:[F

    if-eqz v0, :cond_1

    array-length v0, v0

    if-lez v0, :cond_1

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->moveAnimation:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private isDotJoining(F)Z
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    const/high16 v0, 0x3f000000    # 0.5f

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_0

    .line 441
    iget p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX1:F

    const/high16 v0, -0x40800000    # -1.0f

    cmpl-float p1, p1, v0

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private isDotNotJoining(IFF)Z
    .locals 2

    const/4 v0, 0x0

    cmpl-float v1, p2, v0

    if-eqz v1, :cond_0

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float p2, p2, v1

    if-nez p2, :cond_2

    :cond_0
    cmpl-float p2, p3, v0

    if-nez p2, :cond_2

    .line 445
    iget p2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->currentPage:I

    if-ne p1, p2, :cond_1

    iget-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedDotInPosition:Z

    if-nez p1, :cond_2

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private resetState()V
    .locals 3

    .line 212
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageCount:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    new-array v0, v0, [F

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->joiningFractions:[F

    const/4 v2, 0x0

    .line 213
    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([FF)V

    .line 214
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageCount:I

    new-array v0, v0, [F

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRevealFractions:[F

    .line 215
    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([FF)V

    const/high16 v0, -0x40800000    # -1.0f

    .line 216
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX1:F

    .line 217
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->retreatingJoinX2:F

    .line 218
    iput-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedDotInPosition:Z

    return-void
.end method

.method private setCurrentPageImmediate()V
    .locals 2

    .line 197
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    if-eqz v0, :cond_0

    .line 198
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v0

    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->currentPage:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 200
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->currentPage:I

    .line 202
    :goto_0
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->isDotAnimationStarted()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 203
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterX:[F

    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->currentPage:I

    aget v0, v0, v1

    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->selectedDotX:F

    :cond_1
    return-void
.end method

.method private setDotRevealFraction(IF)V
    .locals 2

    .line 543
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotRevealFractions:[F

    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 544
    aput p2, v0, p1

    .line 546
    :cond_0
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method

.method private setJoiningFraction(IF)V
    .locals 2

    .line 529
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->joiningFractions:[F

    if-eqz v0, :cond_0

    .line 530
    array-length v1, v0

    if-ge p1, v1, :cond_0

    .line 531
    aput p2, v0, p1

    .line 532
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method private setPageCount(I)V
    .locals 0

    if-lez p1, :cond_0

    .line 171
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageCount:I

    .line 172
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->resetState()V

    .line 173
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->requestLayout()V

    :cond_0
    return-void
.end method

.method private setSelectedPage(I)V
    .locals 4

    .line 462
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->currentPage:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x1

    .line 466
    iput-boolean v1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageChanging:Z

    .line 467
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->previousPage:I

    .line 468
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->currentPage:I

    sub-int v0, p1, v0

    .line 469
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-le v0, v1, :cond_2

    .line 472
    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->previousPage:I

    const/high16 v2, 0x3f800000    # 1.0f

    if-le p1, v1, :cond_1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 474
    iget v3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->previousPage:I

    add-int/2addr v3, v1

    invoke-direct {p0, v3, v2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setJoiningFraction(IF)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_1
    neg-int v3, v0

    if-le v1, v3, :cond_2

    .line 478
    iget v3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->previousPage:I

    add-int/2addr v3, v1

    invoke-direct {p0, v3, v2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setJoiningFraction(IF)V

    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    .line 483
    :cond_2
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->dotCenterX:[F

    aget v1, v1, p1

    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->previousPage:I

    invoke-direct {p0, v1, v2, p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->createMoveSelectedAnimator(FIII)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->moveAnimation:Landroid/animation/ValueAnimator;

    .line 484
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method public clearJoiningFractions()V
    .locals 2

    .line 538
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->joiningFractions:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    .line 539
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 279
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    if-eqz v0, :cond_1

    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageCount:I

    if-nez v0, :cond_0

    goto :goto_0

    .line 280
    :cond_0
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->drawUnselected(Landroid/graphics/Canvas;)V

    .line 281
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->drawSelected(Landroid/graphics/Canvas;)V

    :cond_1
    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 224
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getDesiredHeight()I

    move-result v0

    .line 226
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v3, -0x80000000

    if-eq v1, v3, :cond_1

    if-eq v1, v2, :cond_0

    goto :goto_0

    .line 228
    :cond_0
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    goto :goto_0

    .line 231
    :cond_1
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 238
    :goto_0
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getDesiredWidth()I

    move-result p2

    .line 240
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    if-eq v1, v3, :cond_3

    if-eq v1, v2, :cond_2

    goto :goto_1

    .line 242
    :cond_2
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    goto :goto_1

    .line 245
    :cond_3
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 251
    :goto_1
    invoke-virtual {p0, p2, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setMeasuredDimension(II)V

    .line 252
    invoke-direct {p0, p2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->calculateDotPositions(I)V

    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 1

    .line 138
    iget-boolean p3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->isAttachedToWindow:Z

    if-eqz p3, :cond_2

    .line 140
    iget-boolean p3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageChanging:Z

    if-eqz p3, :cond_0

    iget p3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->previousPage:I

    goto :goto_0

    :cond_0
    iget p3, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->currentPage:I

    :goto_0
    if-eq p3, p1, :cond_1

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p2, v0, p2

    cmpl-float v0, p2, v0

    if-nez v0, :cond_1

    .line 147
    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 150
    :cond_1
    invoke-direct {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setJoiningFraction(IF)V

    :cond_2
    return-void
.end method

.method public onPageSelected(I)V
    .locals 1

    .line 156
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->pageCount:I

    if-ge p1, v0, :cond_1

    .line 157
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->isAttachedToWindow:Z

    if-eqz v0, :cond_0

    .line 158
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setSelectedPage(I)V

    return-void

    .line 160
    :cond_0
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setCurrentPageImmediate()V

    :cond_1
    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 557
    check-cast p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;

    .line 558
    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 559
    iget p1, p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;->currentPage:I

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->currentPage:I

    .line 560
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->requestLayout()V

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 565
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 566
    new-instance v1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;

    invoke-direct {v1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 567
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->currentPage:I

    iput v0, v1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$SavedState;->currentPage:I

    return-object v1
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 269
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->isAttachedToWindow:Z

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 274
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->isAttachedToWindow:Z

    return-void
.end method

.method public setPageIndicatorColor(I)V
    .locals 1

    .line 550
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedColour:I

    .line 551
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedPaint:Landroid/graphics/Paint;

    .line 552
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->unselectedColour:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setViewPager(Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;)V
    .locals 1

    .line 124
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    .line 125
    invoke-virtual {p1, p0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->addOnPageChangeListener(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;)V

    .line 126
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->getCount()I

    move-result v0

    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setPageCount(I)V

    .line 127
    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getAdapter()Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object p1

    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$1;

    invoke-direct {v0, p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator$1;-><init>(Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;)V

    invoke-virtual {p1, v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    .line 133
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setCurrentPageImmediate()V

    return-void
.end method
