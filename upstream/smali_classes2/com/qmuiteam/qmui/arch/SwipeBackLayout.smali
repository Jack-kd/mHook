.class public Lcom/qmuiteam/qmui/arch/SwipeBackLayout;
.super Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout;
.source "SwipeBackLayout.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveTopToBottom;,
        Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveLeftToRight;,
        Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAuto;,
        Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;,
        Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;,
        Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;,
        Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;
    }
.end annotation


# static fields
.field private static final BASE_SETTLE_DURATION:I = 0x100

.field private static final DEFAULT_SCRIM_COLOR:I = -0x67000000

.field private static final DEFAULT_SCROLL_THRESHOLD:F = 0.3f

.field public static final DRAG_DIRECTION_BOTTOM_TO_TOP:I = 0x4

.field public static final DRAG_DIRECTION_LEFT_TO_RIGHT:I = 0x1

.field public static final DRAG_DIRECTION_NONE:I = 0x0

.field public static final DRAG_DIRECTION_RIGHT_TO_LEFT:I = 0x2

.field public static final DRAG_DIRECTION_TOP_TO_BOTTOM:I = 0x3

.field public static final EDGE_BOTTOM:I = 0x8

.field public static final EDGE_LEFT:I = 0x1

.field public static final EDGE_RIGHT:I = 0x2

.field public static final EDGE_TOP:I = 0x4

.field private static final FULL_ALPHA:I = 0xff

.field private static final MAX_SETTLE_DURATION:I = 0x258

.field private static final MIN_FLING_VELOCITY:I = 0x190

.field public static final MOVE_VIEW_AUTO:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

.field public static final MOVE_VIEW_LEFT_TO_RIGHT:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

.field public static final MOVE_VIEW_TOP_TO_BOTTOM:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

.field public static final STATE_DRAGGING:I = 0x1

.field public static final STATE_IDLE:I = 0x0

.field public static final STATE_SETTLING:I = 0x2


# instance fields
.field private mCallback:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;

.field private mContentView:Landroid/view/View;

.field private mCurrentDragDirection:I

.field private mDragState:I

.field private mEnableSwipeBack:Z

.field private mInitialMotionX:F

.field private mInitialMotionY:F

.field private mIsScrollOverValid:Z

.field private mLastMotionX:F

.field private mLastMotionY:F

.field private mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;",
            ">;"
        }
    .end annotation
.end field

.field private mMaxVelocity:F

.field private mMinVelocity:F

.field private mScrimColor:I

.field private mScrimOpacity:F

.field private mScrollPercent:F

.field private mScrollThreshold:F

.field private mScroller:Landroid/widget/OverScroller;

.field private final mSetIdleRunnable:Ljava/lang/Runnable;

.field private mShadowBottom:Landroid/graphics/drawable/Drawable;

.field private mShadowLeft:Landroid/graphics/drawable/Drawable;

.field private mShadowRight:Landroid/graphics/drawable/Drawable;

.field private mShadowTop:Landroid/graphics/drawable/Drawable;

.field private mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

.field private mViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 79
    new-instance v0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAuto;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAuto;-><init>()V

    sput-object v0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->MOVE_VIEW_AUTO:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    .line 80
    new-instance v0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveLeftToRight;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveLeftToRight;-><init>()V

    sput-object v0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->MOVE_VIEW_LEFT_TO_RIGHT:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    .line 81
    new-instance v0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveTopToBottom;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveTopToBottom;-><init>()V

    sput-object v0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->MOVE_VIEW_TOP_TO_BOTTOM:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 118
    invoke-direct {p0, p1, v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 122
    sget v0, Lcom/qmuiteam/qmui/arch/R$attr;->SwipeBackLayoutStyle:I

    invoke-direct {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 5

    .line 126
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const v0, 0x3e99999a    # 0.3f

    .line 83
    iput v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrollThreshold:F

    const/high16 v0, -0x67000000

    .line 96
    iput v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrimColor:I

    const/4 v0, 0x0

    .line 108
    iput v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    .line 110
    sget-object v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->MOVE_VIEW_AUTO:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iput-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    .line 112
    iput v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    const/4 v0, 0x1

    .line 113
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mIsScrollOverValid:Z

    .line 114
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mEnableSwipeBack:Z

    .line 161
    new-instance v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$1;

    invoke-direct {v1, p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$1;-><init>(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;)V

    iput-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mSetIdleRunnable:Ljava/lang/Runnable;

    .line 128
    sget-object v1, Lcom/qmuiteam/qmui/arch/R$styleable;->SwipeBackLayout:[I

    sget v2, Lcom/qmuiteam/qmui/arch/R$style;->SwipeBackLayout:I

    invoke-virtual {p1, p2, v1, p3, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 131
    sget p3, Lcom/qmuiteam/qmui/arch/R$styleable;->SwipeBackLayout_shadow_left:I

    sget v1, Lcom/qmuiteam/qmui/arch/R$drawable;->shadow_left:I

    invoke-virtual {p2, p3, v1}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p3

    .line 133
    sget v1, Lcom/qmuiteam/qmui/arch/R$styleable;->SwipeBackLayout_shadow_right:I

    sget v2, Lcom/qmuiteam/qmui/arch/R$drawable;->shadow_right:I

    invoke-virtual {p2, v1, v2}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v1

    .line 135
    sget v2, Lcom/qmuiteam/qmui/arch/R$styleable;->SwipeBackLayout_shadow_bottom:I

    sget v3, Lcom/qmuiteam/qmui/arch/R$drawable;->shadow_bottom:I

    invoke-virtual {p2, v2, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    .line 137
    sget v3, Lcom/qmuiteam/qmui/arch/R$styleable;->SwipeBackLayout_shadow_top:I

    sget v4, Lcom/qmuiteam/qmui/arch/R$drawable;->shadow_top:I

    invoke-virtual {p2, v3, v4}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v3

    .line 139
    invoke-virtual {p0, p3, v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setShadow(II)V

    const/4 p3, 0x2

    .line 140
    invoke-virtual {p0, v1, p3}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setShadow(II)V

    const/16 p3, 0x8

    .line 141
    invoke-virtual {p0, v2, p3}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setShadow(II)V

    const/4 p3, 0x4

    .line 142
    invoke-virtual {p0, v3, p3}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setShadow(II)V

    .line 143
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 144
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const/high16 p3, 0x43c80000    # 400.0f

    mul-float/2addr p2, p3

    .line 146
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p3

    .line 147
    invoke-virtual {p3}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mTouchSlop:I

    .line 148
    invoke-virtual {p3}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result p3

    int-to-float p3, p3

    iput p3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mMaxVelocity:F

    .line 149
    iput p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mMinVelocity:F

    .line 150
    new-instance p2, Landroid/widget/OverScroller;

    sget-object p3, Lcom/qmuiteam/qmui/QMUIInterpolatorStaticHolder;->QUNITIC_INTERPOLATOR:Landroid/view/animation/Interpolator;

    invoke-direct {p2, p1, p3}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScroller:Landroid/widget/OverScroller;

    return-void
.end method

.method static synthetic access$000(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;)Ljava/util/List;
    .locals 0

    .line 53
    iget-object p0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    return-object p0
.end method

.method private clampMag(FFF)F
    .locals 2

    .line 641
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float p2, v0, p2

    const/4 v1, 0x0

    if-gez p2, :cond_0

    return v1

    :cond_0
    cmpl-float p2, v0, p3

    if-lez p2, :cond_2

    cmpl-float p1, p1, v1

    if-lez p1, :cond_1

    return p3

    :cond_1
    neg-float p1, p3

    :cond_2
    return p1
.end method

.method private clampMag(III)I
    .locals 1

    .line 624
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-ge v0, p2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    if-le v0, p3, :cond_2

    if-lez p1, :cond_1

    return p3

    :cond_1
    neg-int p1, p3

    :cond_2
    return p1
.end method

.method private computeAxisDuration(III)I
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 588
    :cond_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result v0

    .line 589
    div-int/lit8 v1, v0, 0x2

    .line 590
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    int-to-float v0, v0

    div-float/2addr v2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    int-to-float v1, v1

    .line 592
    invoke-direct {p0, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->distanceInfluenceForSnapDuration(F)F

    move-result v2

    mul-float/2addr v2, v1

    add-float/2addr v1, v2

    .line 595
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    if-lez p2, :cond_1

    int-to-float p1, p2

    div-float/2addr v1, p1

    .line 597
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 p2, 0x447a0000    # 1000.0f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-int/lit8 p1, p1, 0x4

    goto :goto_0

    :cond_1
    if-eqz p3, :cond_2

    .line 599
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    int-to-float p1, p1

    int-to-float p2, p3

    div-float/2addr p1, p2

    add-float/2addr p1, v0

    const/high16 p2, 0x43800000    # 256.0f

    mul-float/2addr p1, p2

    float-to-int p1, p1

    goto :goto_0

    :cond_2
    const/16 p1, 0x100

    :goto_0
    const/16 p2, 0x258

    .line 604
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private computeSettleDuration(IIII)I
    .locals 6

    .line 562
    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mMinVelocity:F

    float-to-int v0, v0

    iget v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mMaxVelocity:F

    float-to-int v1, v1

    invoke-direct {p0, p3, v0, v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->clampMag(III)I

    move-result p3

    .line 563
    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mMinVelocity:F

    float-to-int v0, v0

    iget v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mMaxVelocity:F

    float-to-int v1, v1

    invoke-direct {p0, p4, v0, v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->clampMag(III)I

    move-result p4

    .line 564
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 565
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 566
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 567
    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result v3

    add-int v4, v2, v3

    add-int v5, v0, v1

    if-eqz p3, :cond_0

    int-to-float v0, v2

    int-to-float v2, v4

    goto :goto_0

    :cond_0
    int-to-float v0, v0

    int-to-float v2, v5

    :goto_0
    div-float/2addr v0, v2

    if-eqz p4, :cond_1

    int-to-float v1, v3

    int-to-float v2, v4

    goto :goto_1

    :cond_1
    int-to-float v1, v1

    int-to-float v2, v5

    :goto_1
    div-float/2addr v1, v2

    .line 576
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget v3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    invoke-interface {v2, p0, v3}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getDragRange(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;I)I

    move-result v2

    .line 577
    invoke-direct {p0, p1, p3, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->computeAxisDuration(III)I

    move-result p1

    .line 578
    invoke-direct {p0, p2, p4, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->computeAxisDuration(III)I

    move-result p2

    int-to-float p1, p1

    mul-float/2addr p1, v0

    int-to-float p2, p2

    mul-float/2addr p2, v1

    add-float/2addr p1, p2

    float-to-int p1, p1

    return p1
.end method

.method private distanceInfluenceForSnapDuration(F)F
    .locals 2

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr p1, v0

    const v0, 0x3ef1463b

    mul-float/2addr p1, v0

    float-to-double v0, p1

    .line 610
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method private drawScrim(Landroid/graphics/Canvas;Landroid/view/View;)V
    .locals 4

    .line 689
    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrimColor:I

    const/high16 v1, -0x1000000

    and-int/2addr v1, v0

    ushr-int/lit8 v1, v1, 0x18

    int-to-float v1, v1

    .line 690
    iget v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrimOpacity:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    shl-int/lit8 v1, v1, 0x18

    const v2, 0xffffff

    and-int/2addr v0, v2

    or-int/2addr v0, v1

    .line 692
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    invoke-interface {v1, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getEdge(I)I

    move-result v1

    and-int/lit8 v2, v1, 0x1

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    .line 694
    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result p2

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getHeight()I

    move-result v1

    invoke-virtual {p1, v3, v3, p2, v1}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    goto :goto_0

    :cond_0
    and-int/lit8 v2, v1, 0x2

    if-eqz v2, :cond_1

    .line 696
    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result p2

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getRight()I

    move-result v1

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getHeight()I

    move-result v2

    invoke-virtual {p1, p2, v3, v1, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    goto :goto_0

    :cond_1
    and-int/lit8 v2, v1, 0x8

    if-eqz v2, :cond_2

    .line 698
    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result p2

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getRight()I

    move-result v1

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getHeight()I

    move-result v2

    invoke-virtual {p1, v3, p2, v1, v2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    goto :goto_0

    :cond_2
    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_3

    .line 700
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getRight()I

    move-result v1

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    invoke-virtual {p1, v3, v3, v1, p2}, Landroid/graphics/Canvas;->clipRect(IIII)Z

    .line 702
    :cond_3
    :goto_0
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    return-void
.end method

.method private drawShadow(Landroid/graphics/Canvas;Landroid/view/View;)V
    .locals 6

    .line 708
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    invoke-interface {v0, v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getEdge(I)I

    move-result v0

    and-int/lit8 v1, v0, 0x1

    const/high16 v2, 0x437f0000    # 255.0f

    if-eqz v1, :cond_0

    .line 710
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowLeft:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v1

    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowLeft:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    sub-int/2addr v1, v3

    .line 711
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result v3

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v4

    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result p2

    .line 710
    invoke-virtual {v0, v1, v3, v4, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 712
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowLeft:Landroid/graphics/drawable/Drawable;

    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrimOpacity:F

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 713
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowLeft:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void

    :cond_0
    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_1

    .line 715
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowRight:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v1

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result v3

    .line 716
    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v4

    iget-object v5, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowRight:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result p2

    .line 715
    invoke-virtual {v0, v1, v3, v4, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 717
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowRight:Landroid/graphics/drawable/Drawable;

    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrimOpacity:F

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 718
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowRight:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void

    :cond_1
    and-int/lit8 v1, v0, 0x8

    if-eqz v1, :cond_2

    .line 720
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowBottom:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result v3

    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v4

    .line 721
    invoke-virtual {p2}, Landroid/view/View;->getBottom()I

    move-result p2

    iget-object v5, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowBottom:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v5

    add-int/2addr p2, v5

    .line 720
    invoke-virtual {v0, v1, v3, v4, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 722
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowBottom:Landroid/graphics/drawable/Drawable;

    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrimOpacity:F

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 723
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowBottom:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void

    :cond_2
    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_3

    .line 725
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowTop:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v1

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result v3

    iget-object v4, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowTop:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v4

    sub-int/2addr v3, v4

    .line 726
    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v4

    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    .line 725
    invoke-virtual {v0, v1, v3, v4, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 727
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowTop:Landroid/graphics/drawable/Drawable;

    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrimOpacity:F

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-virtual {p2, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 728
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowTop:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_3
    return-void
.end method

.method private getTouchMoveDelta(FF)F
    .locals 2

    .line 344
    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 348
    :cond_0
    iget p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionY:F

    sub-float/2addr p2, p1

    return p2

    .line 346
    :cond_1
    :goto_0
    iget p2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionX:F

    sub-float/2addr p1, p2

    return p1
.end method

.method private isTouchInContentView(FF)Z
    .locals 1

    .line 324
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getRight()I

    move-result v0

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    .line 325
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_0

    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    int-to-float p1, p1

    cmpg-float p1, p2, p1

    if-gez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public static offsetInSwipeBack(Landroid/view/View;II)V
    .locals 2

    .line 808
    sget v0, Lcom/qmuiteam/qmui/arch/R$id;->qmui_arch_swipe_offset_helper:I

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    .line 810
    instance-of v1, v0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    if-nez v1, :cond_0

    .line 811
    new-instance v0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;-><init>(Landroid/view/View;)V

    .line 812
    sget v1, Lcom/qmuiteam/qmui/arch/R$id;->qmui_arch_swipe_offset_helper:I

    invoke-virtual {p0, v1, v0}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_0

    .line 814
    :cond_0
    check-cast v0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    :goto_0
    const/16 p0, 0x8

    const/4 v1, 0x0

    if-ne p1, p0, :cond_1

    .line 817
    invoke-virtual {v0, p2}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setTopAndBottomOffset(I)Z

    .line 818
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    return-void

    :cond_1
    const/4 p0, 0x2

    if-ne p1, p0, :cond_2

    .line 820
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setTopAndBottomOffset(I)Z

    .line 821
    invoke-virtual {v0, p2}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    return-void

    .line 823
    :cond_2
    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setTopAndBottomOffset(I)Z

    neg-int p0, p2

    .line 824
    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    return-void
.end method

.method private onScroll()V
    .locals 5

    .line 751
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    iget v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    invoke-interface {v0, p0, v1, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F

    move-result v0

    iput v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrollPercent:F

    .line 752
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    iget v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    invoke-interface {v0, p0, v1, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    iput v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrimOpacity:F

    .line 753
    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrollPercent:F

    iget v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrollThreshold:F

    cmpg-float v2, v0, v1

    const/4 v3, 0x1

    if-gez v2, :cond_0

    iget-boolean v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mIsScrollOverValid:Z

    if-nez v2, :cond_0

    .line 754
    iput-boolean v3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mIsScrollOverValid:Z

    .line 756
    :cond_0
    iget v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    if-ne v2, v3, :cond_1

    iget-boolean v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mIsScrollOverValid:Z

    if-eqz v2, :cond_1

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_1

    const/4 v0, 0x0

    .line 758
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mIsScrollOverValid:Z

    .line 759
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->onScrollOverThreshold()V

    .line 761
    :cond_1
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    .line 762
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

    .line 763
    iget v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    invoke-interface {v3, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getEdge(I)I

    move-result v3

    iget v4, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrollPercent:F

    invoke-interface {v1, v2, v3, v4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;->onScroll(IIF)V

    goto :goto_0

    .line 766
    :cond_2
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->invalidate()V

    return-void
.end method

.method private onScrollOverThreshold()V
    .locals 2

    .line 770
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 771
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

    .line 772
    invoke-interface {v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;->onScrollOverThreshold()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private onSwipeBackBegin()V
    .locals 4

    const/4 v0, 0x1

    .line 740
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mIsScrollOverValid:Z

    .line 741
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    iget v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    invoke-interface {v0, p0, v1, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    iput v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrimOpacity:F

    .line 742
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 743
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

    .line 744
    iget v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    invoke-interface {v3, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getEdge(I)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;->onSwipeBackBegin(II)V

    goto :goto_0

    .line 747
    :cond_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->invalidate()V

    return-void
.end method

.method private onViewDragStateChanged(I)V
    .locals 5

    .line 778
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 779
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;

    .line 780
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    iget v4, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    .line 781
    invoke-interface {v2, p0, v3, v4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F

    move-result v2

    .line 780
    invoke-interface {v1, p1, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;->onScrollStateChange(IF)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private releaseViewForPointerUp()V
    .locals 10

    .line 481
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    const/16 v1, 0x3e8

    iget v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mMaxVelocity:F

    invoke-virtual {v0, v1, v2}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 482
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    invoke-interface {v0, v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getEdge(I)I

    move-result v0

    .line 484
    iget v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 488
    :cond_0
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v1

    iget v4, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mMinVelocity:F

    iget v5, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mMaxVelocity:F

    invoke-direct {p0, v1, v4, v5}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->clampMag(FFF)F

    move-result v1

    goto :goto_1

    .line 486
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v1

    iget v4, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mMinVelocity:F

    iget v5, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mMaxVelocity:F

    invoke-direct {p0, v1, v4, v5}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->clampMag(FFF)F

    move-result v1

    :goto_1
    move v7, v1

    const/4 v1, 0x0

    if-eq v0, v3, :cond_3

    if-ne v0, v2, :cond_2

    goto :goto_2

    .line 496
    :cond_2
    iget-object v4, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget-object v6, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    iget v8, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    iget v9, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrollThreshold:F

    move-object v5, p0

    invoke-interface/range {v4 .. v9}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getSettleTarget(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;FIF)I

    move-result v0

    float-to-int v2, v7

    .line 498
    invoke-direct {p0, v1, v0, v1, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->settleContentViewAt(IIII)Z

    return-void

    :cond_3
    :goto_2
    move-object v5, p0

    .line 492
    iget-object v4, v5, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget-object v6, v5, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    iget v8, v5, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    iget v9, v5, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrollThreshold:F

    invoke-interface/range {v4 .. v9}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->getSettleTarget(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;FIF)I

    move-result v0

    float-to-int v2, v7

    .line 494
    invoke-direct {p0, v0, v1, v2, v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->settleContentViewAt(IIII)Z

    return-void
.end method

.method private selectDragDirection(FF)I
    .locals 8

    .line 330
    iget v3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mInitialMotionX:F

    sub-float v5, p1, v3

    .line 331
    iget v4, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mInitialMotionY:F

    sub-float v6, p2, v4

    .line 332
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCallback:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    move-object v1, p0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mTouchSlop:I

    int-to-float v7, v1

    move-object v1, p0

    .line 333
    invoke-interface/range {v0 .. v7}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;->getDragDirection(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;FFFFF)I

    move-result v0

    :goto_0
    iput v0, v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    if-eqz v0, :cond_1

    .line 335
    iput p1, v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionX:F

    iput p1, v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mInitialMotionX:F

    .line 336
    iput p2, v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionY:F

    iput p2, v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mInitialMotionY:F

    .line 337
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->onSwipeBackBegin()V

    const/4 p1, 0x1

    .line 338
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setDragState(I)V

    .line 340
    :cond_1
    iget p1, v1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    return p1
.end method

.method private setContentView(Landroid/view/View;)V
    .locals 1

    .line 174
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    .line 175
    new-instance v0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    invoke-direct {v0, p1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    return-void
.end method

.method private settleContentViewAt(IIII)Z
    .locals 7

    .line 512
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    .line 513
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int v4, p1, v2

    sub-int v5, p2, v3

    if-nez v4, :cond_0

    if-nez v5, :cond_0

    .line 519
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->abortAnimation()V

    const/4 p1, 0x0

    .line 520
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setDragState(I)V

    return p1

    .line 524
    :cond_0
    invoke-direct {p0, v4, v5, p3, p4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->computeSettleDuration(IIII)I

    move-result v6

    .line 525
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual/range {v1 .. v6}, Landroid/widget/OverScroller;->startScroll(IIIII)V

    const/4 p1, 0x2

    .line 527
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setDragState(I)V

    .line 528
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->invalidate()V

    const/4 p1, 0x1

    return p1
.end method

.method public static updateLayoutInSwipeBack(Landroid/view/View;)V
    .locals 2

    .line 829
    sget v0, Lcom/qmuiteam/qmui/arch/R$id;->qmui_arch_swipe_layout_in_back:I

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "swipe_back_view"

    if-ne v0, v1, :cond_0

    .line 830
    sget v0, Lcom/qmuiteam/qmui/arch/R$id;->qmui_arch_swipe_offset_helper:I

    invoke-virtual {p0, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p0

    .line 831
    instance-of v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    if-eqz v0, :cond_0

    .line 832
    check-cast p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->onViewLayout()V

    :cond_0
    return-void
.end method

.method public static wrap(Landroid/content/Context;ILcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;)Lcom/qmuiteam/qmui/arch/SwipeBackLayout;
    .locals 2

    .line 797
    new-instance v0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;-><init>(Landroid/content/Context;)V

    .line 798
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    .line 799
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p1, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 801
    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setContentView(Landroid/view/View;)V

    .line 802
    invoke-virtual {v0, p3}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setCallback(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;)V

    .line 803
    invoke-virtual {v0, p2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setViewMoveAction(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;)V

    return-object v0
.end method

.method public static wrap(Landroid/view/View;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;)Lcom/qmuiteam/qmui/arch/SwipeBackLayout;
    .locals 3

    .line 787
    new-instance v0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;-><init>(Landroid/content/Context;)V

    .line 788
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0, v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 790
    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setContentView(Landroid/view/View;)V

    .line 791
    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setViewMoveAction(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;)V

    .line 792
    invoke-virtual {v0, p2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setCallback(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;)V

    return-object v0
.end method


# virtual methods
.method public addSwipeListener(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;)Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ListenerRemover;
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    if-nez v0, :cond_0

    .line 208
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    .line 210
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    new-instance v0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$2;

    invoke-direct {v0, p0, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$2;-><init>(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;)V

    return-object v0
.end method

.method public applySystemWindowInsets19(Landroid/graphics/Rect;)Z
    .locals 0

    .line 664
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout;->applySystemWindowInsets19(Landroid/graphics/Rect;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public applySystemWindowInsets21(Ljava/lang/Object;)Z
    .locals 0

    .line 670
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout;->applySystemWindowInsets21(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public cancel()V
    .locals 1

    .line 648
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 649
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 650
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method public clearSwipeListeners()V
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 235
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 236
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    return-void
.end method

.method public computeScroll()V
    .locals 1

    const/4 v0, 0x1

    .line 734
    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->continueSettling(Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 735
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method public continueSettling(Z)Z
    .locals 8

    .line 533
    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    .line 534
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    .line 535
    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v3}, Landroid/widget/OverScroller;->getCurrX()I

    move-result v3

    .line 536
    iget-object v4, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v4}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v4

    .line 537
    iget-object v5, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    .line 538
    invoke-virtual {v5}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->getLayoutLeft()I

    move-result v6

    sub-int v6, v3, v6

    iget-object v7, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    .line 539
    invoke-virtual {v7}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->getLayoutTop()I

    move-result v7

    sub-int v7, v4, v7

    .line 537
    invoke-virtual {v5, v6, v7}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setOffset(II)Z

    .line 540
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->onScroll()V

    if-eqz v0, :cond_0

    .line 542
    iget-object v5, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v5}, Landroid/widget/OverScroller;->getFinalX()I

    move-result v5

    if-ne v3, v5, :cond_0

    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v3}, Landroid/widget/OverScroller;->getFinalY()I

    move-result v3

    if-ne v4, v3, :cond_0

    .line 545
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    move v0, v1

    :cond_0
    if-nez v0, :cond_2

    if-eqz p1, :cond_1

    .line 551
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mSetIdleRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 553
    :cond_1
    invoke-virtual {p0, v1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setDragState(I)V

    .line 558
    :cond_2
    :goto_0
    iget p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    if-ne p1, v2, :cond_3

    const/4 p1, 0x1

    return p1

    :cond_3
    return v1
.end method

.method protected drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z
    .locals 2

    .line 676
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    if-ne p2, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 678
    :goto_0
    invoke-super {p0, p1, p2, p3, p4}, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout;->drawChild(Landroid/graphics/Canvas;Landroid/view/View;J)Z

    move-result p3

    .line 679
    iget p4, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrimOpacity:F

    const/4 v1, 0x0

    cmpl-float p4, p4, v1

    if-lez p4, :cond_1

    if-eqz v0, :cond_1

    iget p4, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    if-eqz p4, :cond_1

    .line 681
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->drawShadow(Landroid/graphics/Canvas;Landroid/view/View;)V

    .line 682
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->drawScrim(Landroid/graphics/Canvas;Landroid/view/View;)V

    :cond_1
    return p3
.end method

.method public getContentView()Landroid/view/View;
    .locals 1

    .line 183
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    return-object v0
.end method

.method public isEnableSwipeBack()Z
    .locals 1

    .line 158
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mEnableSwipeBack:Z

    return v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 11

    .line 354
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mEnableSwipeBack:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 355
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->cancel()V

    return v1

    .line 359
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_1

    .line 361
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->cancel()V

    .line 364
    :cond_1
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v2, :cond_2

    .line 365
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    iput-object v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 367
    :cond_2
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 370
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    .line 371
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v0, :cond_8

    if-eq v0, v4, :cond_3

    if-eq v0, v3, :cond_4

    const/4 p1, 0x3

    if-eq v0, p1, :cond_3

    move-object v6, p0

    goto :goto_2

    :cond_3
    move-object v6, p0

    goto :goto_1

    .line 385
    :cond_4
    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    if-nez v0, :cond_5

    .line 386
    invoke-direct {p0, v2, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->selectDragDirection(FF)I

    move-object v6, p0

    goto :goto_0

    :cond_5
    if-ne v0, v4, :cond_6

    .line 388
    iget-object v5, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget-object v7, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    iget-object v8, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    iget v9, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    .line 389
    invoke-direct {p0, v2, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getTouchMoveDelta(FF)F

    move-result v10

    move-object v6, p0

    .line 388
    invoke-interface/range {v5 .. v10}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->move(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;IF)V

    .line 390
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->onScroll()V

    goto :goto_0

    :cond_6
    move-object v6, p0

    .line 392
    invoke-direct {p0, v2, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->isTouchInContentView(FF)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 393
    invoke-virtual {p0, v4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setDragState(I)V

    .line 396
    :cond_7
    :goto_0
    iput v2, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionX:F

    .line 397
    iput p1, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionY:F

    goto :goto_2

    .line 403
    :goto_1
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->cancel()V

    goto :goto_2

    :cond_8
    move-object v6, p0

    .line 374
    iput v2, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionX:F

    iput v2, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mInitialMotionX:F

    .line 375
    iput p1, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionY:F

    iput p1, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mInitialMotionY:F

    .line 376
    iget v0, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    if-ne v0, v3, :cond_9

    .line 377
    invoke-direct {p0, v2, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->isTouchInContentView(FF)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 378
    invoke-virtual {p0, v4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setDragState(I)V

    .line 408
    :cond_9
    :goto_2
    iget p1, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    if-ne p1, v4, :cond_a

    return v4

    :cond_a
    return v1
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 656
    invoke-super/range {p0 .. p5}, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout;->onLayout(ZIIII)V

    move-object p1, p0

    .line 657
    iget-object p2, p1, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    if-eqz p2, :cond_0

    .line 658
    invoke-virtual {p2}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->onViewLayout()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 11

    .line 413
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mEnableSwipeBack:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 414
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->cancel()V

    return v1

    .line 418
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_1

    .line 421
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->cancel()V

    .line 424
    :cond_1
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v2, :cond_2

    .line 425
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    iput-object v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 427
    :cond_2
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 428
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    .line 429
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v0, :cond_b

    if-eq v0, v4, :cond_9

    if-eq v0, v3, :cond_5

    const/4 p1, 0x3

    if-eq v0, p1, :cond_3

    :goto_0
    move-object v6, p0

    goto/16 :goto_2

    .line 468
    :cond_3
    iget p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    if-ne p1, v4, :cond_4

    .line 469
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 470
    invoke-virtual {p1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result p1

    float-to-int p1, p1

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 471
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v0

    float-to-int v0, v0

    .line 469
    invoke-direct {p0, v1, v1, p1, v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->settleContentViewAt(IIII)Z

    .line 473
    :cond_4
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->cancel()V

    goto :goto_0

    .line 443
    :cond_5
    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    if-nez v0, :cond_6

    .line 444
    invoke-direct {p0, v2, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->selectDragDirection(FF)I

    move-object v6, p0

    goto :goto_1

    :cond_6
    if-ne v0, v4, :cond_7

    .line 446
    iget-object v5, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    iget-object v7, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mContentView:Landroid/view/View;

    iget-object v8, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewOffsetHelper:Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;

    iget v9, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCurrentDragDirection:I

    .line 447
    invoke-direct {p0, v2, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getTouchMoveDelta(FF)F

    move-result v10

    move-object v6, p0

    .line 446
    invoke-interface/range {v5 .. v10}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;->move(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;IF)V

    .line 448
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->onScroll()V

    goto :goto_1

    :cond_7
    move-object v6, p0

    .line 450
    invoke-direct {p0, v2, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->isTouchInContentView(FF)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 451
    invoke-virtual {p0, v4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setDragState(I)V

    .line 454
    :cond_8
    :goto_1
    iput v2, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionX:F

    .line 455
    iput p1, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionY:F

    goto :goto_2

    :cond_9
    move-object v6, p0

    .line 460
    iget p1, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    if-ne p1, v4, :cond_a

    .line 461
    invoke-direct {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->releaseViewForPointerUp()V

    .line 463
    :cond_a
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->cancel()V

    goto :goto_2

    :cond_b
    move-object v6, p0

    .line 432
    iput v2, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionX:F

    iput v2, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mInitialMotionX:F

    .line 433
    iput p1, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mLastMotionY:F

    iput p1, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mInitialMotionY:F

    .line 434
    iget v0, v6, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    if-ne v0, v3, :cond_c

    .line 435
    invoke-direct {p0, v2, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->isTouchInContentView(FF)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 436
    invoke-virtual {p0, v4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setDragState(I)V

    :cond_c
    :goto_2
    return v4
.end method

.method public removeSwipeListener(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;)V
    .locals 1

    .line 225
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mListeners:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 228
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public setCallback(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mCallback:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;

    return-void
.end method

.method setDragState(I)V
    .locals 1

    .line 316
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mSetIdleRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 317
    iget v0, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    if-eq v0, p1, :cond_0

    .line 318
    iput p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mDragState:I

    .line 319
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->onViewDragStateChanged(I)V

    :cond_0
    return-void
.end method

.method public setEnableSwipeBack(Z)V
    .locals 0

    .line 154
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mEnableSwipeBack:Z

    return-void
.end method

.method public setScrimColor(I)V
    .locals 0

    .line 197
    iput p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrimColor:I

    .line 198
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->invalidate()V

    return-void
.end method

.method public setScrollThresHold(F)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-gez v0, :cond_0

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-lez v0, :cond_0

    .line 280
    iput p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mScrollThreshold:F

    return-void

    .line 278
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Threshold value should be between 0 and 1.0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setShadow(II)V
    .locals 1

    .line 312
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->setShadow(Landroid/graphics/drawable/Drawable;I)V

    return-void
.end method

.method public setShadow(Landroid/graphics/drawable/Drawable;I)V
    .locals 1

    and-int/lit8 v0, p2, 0x1

    if-eqz v0, :cond_0

    .line 291
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowLeft:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_0
    and-int/lit8 v0, p2, 0x2

    if-eqz v0, :cond_1

    .line 293
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowRight:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_1
    and-int/lit8 v0, p2, 0x8

    if-eqz v0, :cond_2

    .line 295
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowBottom:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    :cond_2
    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_3

    .line 297
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mShadowTop:Landroid/graphics/drawable/Drawable;

    .line 299
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->invalidate()V

    return-void
.end method

.method public setViewMoveAction(Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;)V
    .locals 0

    .line 179
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->mViewMoveAction:Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;

    return-void
.end method
