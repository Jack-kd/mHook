.class public Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;
.super Landroid/view/ViewGroup;
.source "RxCardStackView.java"

# interfaces
.implements Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;,
        Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObserver;,
        Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObservable;,
        Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;,
        Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$Adapter;,
        Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;,
        Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ItemExpendListener;
    }
.end annotation


# static fields
.field public static final ALL_DOWN:I = 0x0

.field public static final ANIMATION_STATE_CANCEL:I = 0x2

.field public static final ANIMATION_STATE_END:I = 0x1

.field public static final ANIMATION_STATE_START:I = 0x0

.field public static final DEFAULT_SELECT_POSITION:I = -0x1

.field private static final INVALID_POINTER:I = -0x1

.field public static final INVALID_TYPE:I = -0x1

.field private static final TAG:Ljava/lang/String; = "RxCardStackView"

.field public static final UP_DOWN:I = 0x1

.field public static final UP_DOWN_STACK:I = 0x2


# instance fields
.field private mActivePointerId:I

.field private mDuration:I

.field private mIsBeingDragged:Z

.field private mItemExpendListener:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ItemExpendListener;

.field private mLastMotionY:I

.field private mMaximumVelocity:I

.field private mMinimumVelocity:I

.field private mNestedYOffset:I

.field private mNumBottomShow:I

.field private final mObserver:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;

.field private mOverlapGaps:I

.field private mOverlapGapsCollapse:I

.field private mRxAdapterAnimator:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;

.field private mRxAdapterStack:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;

.field private mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

.field private mScrollEnable:Z

.field private final mScrollOffset:[I

.field private mScroller:Landroid/widget/OverScroller;

.field private mSelectPosition:I

.field private mShowHeight:I

.field private mTotalLength:I

.field private mTouchSlop:I

.field private mVelocityTracker:Landroid/view/VelocityTracker;

.field private mViewHolders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 73
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 77
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 81
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 46
    new-instance v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$1;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mObserver:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;

    const/4 v0, 0x2

    .line 47
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScrollOffset:[I

    const/4 v0, -0x1

    .line 53
    iput v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    const/4 v1, 0x0

    .line 60
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    .line 65
    iput v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScrollEnable:Z

    .line 82
    invoke-direct {p0, p1, p2, p3, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 2

    .line 87
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 46
    new-instance v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$1;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mObserver:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;

    const/4 v0, 0x2

    .line 47
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScrollOffset:[I

    const/4 v0, -0x1

    .line 53
    iput v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    const/4 v1, 0x0

    .line 60
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    .line 65
    iput v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    const/4 v0, 0x1

    .line 67
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScrollEnable:Z

    .line 88
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->init(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)Ljava/util/List;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mViewHolders:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
    .locals 0

    .line 34
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->doCardClickAnimation(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V

    return-void
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)I
    .locals 0

    .line 34
    iget p0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    return p0
.end method

.method static synthetic access$400(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->refreshView()V

    return-void
.end method

.method private checkContentHeightByParent()V
    .locals 3

    .line 137
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 138
    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v0

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mShowHeight:I

    return-void
.end method

.method private static clamp(III)I
    .locals 1

    if-ge p1, p2, :cond_2

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    add-int v0, p1, p0

    if-le v0, p2, :cond_1

    sub-int/2addr p2, p1

    return p2

    :cond_1
    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private doCardClickAnimation(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
    .locals 1

    .line 322
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->checkContentHeightByParent()V

    .line 323
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxAdapterAnimator:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;

    invoke-virtual {v0, p1, p2}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->itemClick(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V

    return-void
.end method

.method private dp2px(I)I
    .locals 1

    .line 125
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private endDrag()V
    .locals 1

    const/4 v0, 0x0

    .line 658
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    .line 659
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->recycleVelocityTracker()V

    return-void
.end method

.method private getScrollRange()I
    .locals 3

    .line 554
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    if-lez v0, :cond_0

    .line 555
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTotalLength:I

    iget v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mShowHeight:I

    sub-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0

    :cond_0
    return v1
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 1

    .line 102
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->RxCardStackView:[I

    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 103
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxCardStackView_stackOverlapGaps:I

    const/16 p3, 0x14

    invoke-direct {p0, p3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->dp2px(I)I

    move-result p4

    invoke-virtual {p1, p2, p4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setOverlapGaps(I)V

    .line 104
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxCardStackView_stackOverlapGapsCollapse:I

    invoke-direct {p0, p3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->dp2px(I)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setOverlapGapsCollapse(I)V

    .line 105
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxCardStackView_stackDuration:I

    const/16 p3, 0x190

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setDuration(I)V

    .line 106
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxCardStackView_stackAnimationType:I

    const/4 p3, 0x2

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setAnimationType(I)V

    .line 107
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxCardStackView_stackNumBottomShow:I

    const/4 p3, 0x3

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setNumBottomShow(I)V

    .line 108
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 110
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mViewHolders:Ljava/util/List;

    .line 111
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->initScroller()V

    return-void
.end method

.method private initOrResetVelocityTracker()V
    .locals 1

    .line 327
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 328
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    return-void

    .line 330
    :cond_0
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->clear()V

    return-void
.end method

.method private initScroller()V
    .locals 2

    .line 115
    new-instance v0, Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    const/4 v0, 0x1

    .line 116
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setFocusable(Z)V

    const/high16 v0, 0x40000

    .line 117
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setDescendantFocusability(I)V

    .line 118
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    .line 119
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTouchSlop:I

    .line 120
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mMinimumVelocity:I

    .line 121
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mMaximumVelocity:I

    return-void
.end method

.method private initVelocityTrackerIfNotExists()V
    .locals 1

    .line 335
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-nez v0, :cond_0

    .line 336
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method private layoutChild()V
    .locals 8

    .line 177
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getPaddingTop()I

    move-result v0

    .line 178
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getPaddingLeft()I

    move-result v1

    const/4 v2, 0x0

    .line 180
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 181
    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 182
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    .line 183
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    .line 186
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;

    .line 187
    iget v7, v6, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;->topMargin:I

    add-int/2addr v0, v7

    if-eqz v2, :cond_0

    .line 189
    iget v7, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mOverlapGaps:I

    mul-int/lit8 v7, v7, 0x2

    sub-int/2addr v0, v7

    add-int/2addr v4, v1

    add-int/2addr v5, v0

    .line 190
    invoke-virtual {v3, v1, v0, v4, v5}, Landroid/view/View;->layout(IIII)V

    goto :goto_1

    :cond_0
    add-int/2addr v4, v1

    add-int/2addr v5, v0

    .line 192
    invoke-virtual {v3, v1, v0, v4, v5}, Landroid/view/View;->layout(IIII)V

    .line 194
    :goto_1
    iget v3, v6, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;->mHeaderHeight:I

    add-int/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private measureChild(II)V
    .locals 10

    const/4 v0, 0x0

    .line 143
    iput v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTotalLength:I

    .line 144
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getPaddingTop()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getPaddingBottom()I

    move-result v2

    add-int/2addr v1, v2

    iput v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTotalLength:I

    move v1, v0

    move v2, v1

    .line 145
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_1

    .line 146
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v9, 0x0

    move-object v4, p0

    move v6, p1

    move v8, p2

    .line 147
    invoke-virtual/range {v4 .. v9}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->measureChildWithMargins(Landroid/view/View;IIII)V

    .line 148
    iget p1, v4, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTotalLength:I

    .line 150
    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;

    .line 151
    iget v3, p2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;->mHeaderHeight:I

    const/4 v7, -0x1

    if-ne v3, v7, :cond_0

    .line 152
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    iput v3, p2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;->mHeaderHeight:I

    .line 154
    :cond_0
    iget v3, p2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;->mHeaderHeight:I

    add-int/2addr v3, p1

    .line 155
    iget v7, p2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;->topMargin:I

    add-int/2addr v3, v7

    iget v7, p2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;->bottomMargin:I

    add-int/2addr v3, v7

    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 157
    iget v3, v4, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mOverlapGaps:I

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr p1, v3

    iput p1, v4, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTotalLength:I

    .line 158
    iget p1, p2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;->leftMargin:I

    iget p2, p2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;->rightMargin:I

    add-int/2addr p1, p2

    .line 159
    invoke-virtual {v5}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    add-int/2addr p2, p1

    .line 160
    invoke-static {v2, p2}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v1, v1, 0x1

    move p1, v6

    move p2, v8

    goto :goto_0

    :cond_1
    move-object v4, p0

    move v6, p1

    move v8, p2

    .line 163
    iget p1, v4, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTotalLength:I

    iget p2, v4, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mOverlapGaps:I

    mul-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    iput p1, v4, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTotalLength:I

    .line 165
    iget p2, v4, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mShowHeight:I

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 166
    invoke-static {p1, v8, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->resolveSizeAndState(III)I

    move-result p1

    .line 167
    invoke-static {v2, v6, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->resolveSizeAndState(III)I

    move-result p2

    invoke-virtual {p0, p2, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setMeasuredDimension(II)V

    return-void
.end method

.method private onSecondaryPointerUp(Landroid/view/MotionEvent;)V
    .locals 3

    .line 539
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const v1, 0xff00

    and-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x8

    .line 541
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    .line 542
    iget v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    if-ne v1, v2, :cond_1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 544
    :goto_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result v1

    float-to-int v1, v1

    iput v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mLastMotionY:I

    .line 545
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    .line 546
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_1

    .line 547
    invoke-virtual {p1}, Landroid/view/VelocityTracker;->clear()V

    :cond_1
    return-void
.end method

.method private recycleVelocityTracker()V
    .locals 1

    .line 341
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 342
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    .line 343
    iput-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method private refreshView()V
    .locals 4

    .line 254
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->removeAllViews()V

    .line 255
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mViewHolders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    move v1, v0

    .line 256
    :goto_0
    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxAdapterStack:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->getItemCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 257
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getViewHolder(I)Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    move-result-object v2

    .line 258
    iput v1, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->position:I

    .line 259
    iget v3, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    if-ne v1, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, v0

    :goto_1
    invoke-virtual {v2, v3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onItemExpand(Z)V

    .line 260
    iget-object v3, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p0, v3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->addView(Landroid/view/View;)V

    .line 261
    invoke-direct {p0, v2, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setClickAnimator(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V

    .line 262
    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxAdapterStack:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;

    invoke-virtual {v3, v2, v1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->bindViewHolder(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 264
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->requestLayout()V

    return-void
.end method

.method private setClickAnimator(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
    .locals 1

    .line 282
    new-instance p2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$2;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$2;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 291
    iget-object p2, p1, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->itemView:Landroid/view/View;

    new-instance v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$3;

    invoke-direct {v0, p0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$3;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .locals 0

    .line 679
    instance-of p1, p1, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;

    return p1
.end method

.method public clearScrollYAndTranslation()V
    .locals 2

    .line 212
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 213
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->clearSelectPosition()V

    .line 215
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    .line 216
    invoke-interface {v0, v1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->setViewScrollY(I)V

    .line 218
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->requestLayout()V

    return-void
.end method

.method public clearSelectPosition()V
    .locals 1

    .line 208
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->updateSelectPosition(I)V

    return-void
.end method

.method public computeScroll()V
    .locals 3

    .line 605
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 606
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v1}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v1

    const/4 v2, 0x0

    invoke-interface {v0, v2, v1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->scrollViewTo(II)V

    .line 607
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->postInvalidate()V

    :cond_0
    return-void
.end method

.method protected computeVerticalScrollOffset()I
    .locals 2

    const/4 v0, 0x0

    .line 600
    invoke-super {p0}, Landroid/view/ViewGroup;->computeVerticalScrollOffset()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method protected computeVerticalScrollRange()I
    .locals 4

    .line 563
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v0

    .line 564
    iget v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mShowHeight:I

    if-nez v0, :cond_0

    return v1

    .line 569
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTotalLength:I

    .line 570
    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {v2}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollY()I

    move-result v2

    const/4 v3, 0x0

    sub-int v1, v0, v1

    .line 571
    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-gez v2, :cond_1

    sub-int/2addr v0, v2

    return v0

    :cond_1
    if-le v2, v1, :cond_2

    sub-int/2addr v2, v1

    add-int/2addr v0, v2

    :cond_2
    return v0
.end method

.method public fling(I)V
    .locals 13

    .line 612
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_0

    .line 613
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mShowHeight:I

    .line 614
    iget v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTotalLength:I

    .line 615
    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {v3}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollX()I

    move-result v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {v4}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollY()I

    move-result v4

    const/4 v5, 0x0

    sub-int/2addr v1, v0

    .line 616
    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move v6, p1

    .line 615
    invoke-virtual/range {v2 .. v12}, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V

    .line 617
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->postInvalidate()V

    :cond_0
    return-void
.end method

.method protected generateDefaultLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    .line 669
    new-instance v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .locals 2

    .line 664
    new-instance v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .locals 1

    .line 674
    new-instance v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;

    invoke-direct {v0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public getDuration()I
    .locals 1

    .line 720
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxAdapterAnimator:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;

    if-eqz v0, :cond_0

    .line 721
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mDuration:I

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getItemExpendListener()Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ItemExpendListener;
    .locals 1

    .line 743
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mItemExpendListener:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ItemExpendListener;

    return-object v0
.end method

.method public getNumBottomShow()I
    .locals 1

    .line 731
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mNumBottomShow:I

    return v0
.end method

.method public getOverlapGaps()I
    .locals 1

    .line 692
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mOverlapGaps:I

    return v0
.end method

.method public getOverlapGapsCollapse()I
    .locals 1

    .line 700
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mOverlapGapsCollapse:I

    return v0
.end method

.method public getRxScrollDelegate()Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;
    .locals 1

    .line 739
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    return-object v0
.end method

.method public getSelectPosition()I
    .locals 1

    .line 683
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    return v0
.end method

.method public getShowHeight()I
    .locals 1

    .line 712
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mShowHeight:I

    return v0
.end method

.method public getTotalLength()I
    .locals 1

    .line 716
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTotalLength:I

    return v0
.end method

.method public getViewHolder(I)Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;
    .locals 2

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 272
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mViewHolders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, p1, :cond_2

    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mViewHolders:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    iget v0, v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->mItemViewType:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxAdapterStack:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;

    invoke-virtual {v1, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->getItemViewType(I)I

    move-result v1

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 276
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mViewHolders:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    return-object p1

    .line 273
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxAdapterStack:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->getItemViewType(I)I

    move-result p1

    invoke-virtual {v0, p0, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->createView(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    move-result-object p1

    .line 274
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mViewHolders:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1
.end method

.method public getViewScrollX()I
    .locals 1

    .line 634
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getScrollX()I

    move-result v0

    return v0
.end method

.method public getViewScrollY()I
    .locals 1

    .line 649
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getScrollY()I

    move-result v0

    return v0
.end method

.method public isExpending()Z
    .locals 2

    .line 314
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public next()V
    .locals 2

    .line 300
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mViewHolders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 303
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mViewHolders:Ljava/util/List;

    iget v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->performItemClick(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 349
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    .line 350
    iget-boolean v3, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    if-eqz v3, :cond_0

    return v1

    .line 353
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getViewScrollY()I

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_1

    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->canScrollVertically(I)Z

    move-result v3

    if-nez v3, :cond_1

    return v4

    :cond_1
    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_7

    const/4 v3, -0x1

    if-eq v0, v1, :cond_6

    if-eq v0, v2, :cond_3

    const/4 v1, 0x3

    if-eq v0, v1, :cond_6

    const/4 v1, 0x6

    if-eq v0, v1, :cond_2

    goto/16 :goto_0

    .line 407
    :cond_2
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    goto/16 :goto_0

    .line 359
    :cond_3
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    if-ne v0, v3, :cond_4

    goto/16 :goto_0

    .line 364
    :cond_4
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    if-ne v2, v3, :cond_5

    .line 366
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Invalid pointerId="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " in onInterceptTouchEvent"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "RxCardStackView"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 371
    :cond_5
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    float-to-int v0, v0

    .line 372
    iget v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mLastMotionY:I

    sub-int v2, v0, v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 373
    iget v3, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTouchSlop:I

    if-le v2, v3, :cond_8

    .line 374
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    .line 375
    iput v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mLastMotionY:I

    .line 376
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->initVelocityTrackerIfNotExists()V

    .line 377
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 378
    iput v4, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mNestedYOffset:I

    .line 379
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 381
    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_0

    .line 399
    :cond_6
    iput-boolean v4, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    .line 400
    iput v3, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    .line 401
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->recycleVelocityTracker()V

    .line 402
    iget-object v5, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getViewScrollX()I

    move-result v6

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getViewScrollY()I

    move-result v7

    const/4 v10, 0x0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getScrollRange()I

    move-result v11

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v5 .. v11}, Landroid/widget/OverScroller;->springBack(IIIIII)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 403
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->postInvalidate()V

    goto :goto_0

    .line 388
    :cond_7
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    .line 389
    iput v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mLastMotionY:I

    .line 390
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    .line 391
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->initOrResetVelocityTracker()V

    .line 392
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {v0, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 393
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->isFinished()Z

    move-result p1

    xor-int/2addr p1, v1

    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    .line 412
    :cond_8
    :goto_0
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScrollEnable:Z

    if-nez p1, :cond_9

    .line 413
    iput-boolean v4, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    .line 415
    :cond_9
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    return p1
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 173
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->layoutChild()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 131
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    .line 132
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->checkContentHeightByParent()V

    .line 133
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->measureChild(II)V

    return-void
.end method

.method protected onOverScrolled(IIZZ)V
    .locals 8

    .line 584
    iget-object p3, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p3}, Landroid/widget/OverScroller;->isFinished()Z

    move-result p3

    if-nez p3, :cond_1

    .line 585
    iget-object p3, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {p3}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollX()I

    move-result p3

    .line 586
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollY()I

    move-result v0

    .line 587
    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {v1, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->setViewScrollX(I)V

    .line 588
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {p1, p2}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->setViewScrollY(I)V

    .line 589
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollX()I

    move-result p1

    iget-object p2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {p2}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollY()I

    move-result p2

    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->onScrollChanged(IIII)V

    if-eqz p4, :cond_0

    .line 591
    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollX()I

    move-result v2

    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollY()I

    move-result v3

    const/4 v6, 0x0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getScrollRange()I

    move-result v7

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v1 .. v7}, Landroid/widget/OverScroller;->springBack(IIIIII)Z

    :cond_0
    return-void

    .line 594
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->scrollTo(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 14

    .line 420
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    if-nez v0, :cond_0

    .line 421
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 423
    :cond_0
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScrollEnable:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    return v1

    .line 426
    :cond_1
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->initVelocityTrackerIfNotExists()V

    .line 428
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    .line 430
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_2

    .line 433
    iput v3, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mNestedYOffset:I

    .line 435
    :cond_2
    iget v4, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mNestedYOffset:I

    int-to-float v4, v4

    const/4 v5, 0x0

    invoke-virtual {v0, v5, v4}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    if-eqz v2, :cond_13

    const/4 v4, -0x1

    if-eq v2, v1, :cond_f

    const/4 v5, 0x2

    if-eq v2, v5, :cond_9

    const/4 v3, 0x3

    if-eq v2, v3, :cond_6

    const/4 v3, 0x5

    if-eq v2, v3, :cond_5

    const/4 v3, 0x6

    if-eq v2, v3, :cond_4

    :cond_3
    :goto_0
    move-object v2, p0

    goto/16 :goto_3

    .line 524
    :cond_4
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->onSecondaryPointerUp(Landroid/view/MotionEvent;)V

    .line 525
    iget v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    float-to-int p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mLastMotionY:I

    goto :goto_0

    .line 518
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    .line 519
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v3

    float-to-int v3, v3

    iput v3, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mLastMotionY:I

    .line 520
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    goto :goto_0

    .line 509
    :cond_6
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    if-eqz p1, :cond_8

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result p1

    if-lez p1, :cond_8

    .line 510
    iget-object v5, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getViewScrollX()I

    move-result v6

    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollY()I

    move-result v7

    const/4 v10, 0x0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getScrollRange()I

    move-result v11

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v5 .. v11}, Landroid/widget/OverScroller;->springBack(IIIIII)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 511
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->postInvalidate()V

    .line 513
    :cond_7
    iput v4, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    .line 515
    :cond_8
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->endDrag()V

    goto :goto_0

    .line 456
    :cond_9
    iget v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    if-ne v2, v4, :cond_a

    .line 458
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid pointerId="

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, " in onTouchEvent"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "RxCardStackView"

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 462
    :cond_a
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    float-to-int p1, p1

    .line 463
    iget v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mLastMotionY:I

    sub-int/2addr v2, p1

    .line 464
    iget-boolean v4, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    if-nez v4, :cond_d

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v4

    iget v5, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTouchSlop:I

    if-le v4, v5, :cond_d

    .line 465
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-eqz v4, :cond_b

    .line 467
    invoke-interface {v4, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 469
    :cond_b
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    if-lez v2, :cond_c

    .line 471
    iget v4, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTouchSlop:I

    sub-int/2addr v2, v4

    goto :goto_1

    .line 473
    :cond_c
    iget v4, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTouchSlop:I

    add-int/2addr v2, v4

    :cond_d
    :goto_1
    move v6, v2

    .line 476
    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    if-eqz v2, :cond_3

    .line 477
    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScrollOffset:[I

    aget v2, v2, v1

    sub-int/2addr p1, v2

    iput p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mLastMotionY:I

    .line 478
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getScrollRange()I

    move-result v10

    .line 479
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    instance-of v2, p1, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;

    if-eqz v2, :cond_e

    .line 480
    invoke-interface {p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollY()I

    move-result v2

    add-int/2addr v6, v2

    invoke-interface {p1, v3, v6}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->scrollViewTo(II)V

    goto/16 :goto_0

    .line 482
    :cond_e
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getViewScrollY()I

    move-result v8

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x0

    move-object v4, p0

    invoke-virtual/range {v4 .. v13}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->overScrollBy(IIIIIIIIZ)Z

    move-result p1

    move-object v2, v4

    if-eqz p1, :cond_17

    .line 484
    iget-object p1, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->clear()V

    goto/16 :goto_3

    :cond_f
    move-object v2, p0

    .line 490
    iget-boolean p1, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    if-eqz p1, :cond_12

    .line 491
    iget-object p1, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    .line 492
    iget v3, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mMaximumVelocity:I

    int-to-float v3, v3

    const/16 v5, 0x3e8

    invoke-virtual {p1, v5, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    .line 493
    iget v3, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    invoke-virtual {p1, v3}, Landroid/view/VelocityTracker;->getYVelocity(I)F

    move-result p1

    float-to-int p1, p1

    .line 494
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v3

    if-lez v3, :cond_12

    .line 495
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    iget v5, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mMinimumVelocity:I

    if-le v3, v5, :cond_10

    neg-int p1, p1

    .line 496
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->fling(I)V

    goto :goto_2

    .line 498
    :cond_10
    iget-object v5, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getViewScrollX()I

    move-result v6

    iget-object p1, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollY()I

    move-result v7

    const/4 v10, 0x0

    .line 499
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getScrollRange()I

    move-result v11

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 498
    invoke-virtual/range {v5 .. v11}, Landroid/widget/OverScroller;->springBack(IIIIII)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 500
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->postInvalidate()V

    .line 503
    :cond_11
    :goto_2
    iput v4, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    .line 506
    :cond_12
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->endDrag()V

    goto :goto_3

    :cond_13
    move-object v2, p0

    .line 439
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v4

    if-nez v4, :cond_14

    return v3

    .line 442
    :cond_14
    iget-object v4, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v4}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v4

    xor-int/lit8 v5, v4, 0x1

    iput-boolean v5, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mIsBeingDragged:Z

    if-nez v4, :cond_15

    .line 443
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    if-eqz v4, :cond_15

    .line 445
    invoke-interface {v4, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 448
    :cond_15
    iget-object v4, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v4}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v4

    if-nez v4, :cond_16

    .line 449
    iget-object v4, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v4}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 451
    :cond_16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    float-to-int v4, v4

    iput v4, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mLastMotionY:I

    .line 452
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mActivePointerId:I

    .line 531
    :cond_17
    :goto_3
    iget-object p1, v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mVelocityTracker:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_18

    .line 532
    invoke-virtual {p1, v0}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 534
    :cond_18
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    return v1
.end method

.method public performItemClick(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V
    .locals 1

    .line 318
    iget v0, p1, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->position:I

    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->doCardClickAnimation(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V

    return-void
.end method

.method public pre()V
    .locals 2

    .line 307
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    .line 310
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mViewHolders:Ljava/util/List;

    add-int/lit8 v0, v0, -0x1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->performItemClick(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public scrollTo(II)V
    .locals 2

    .line 623
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v0

    if-lez v0, :cond_1

    .line 624
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getWidth()I

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->clamp(III)I

    move-result p1

    .line 625
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mShowHeight:I

    iget v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mTotalLength:I

    invoke-static {p2, v0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->clamp(III)I

    move-result p2

    .line 626
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollX()I

    move-result v0

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;->getViewScrollY()I

    move-result v0

    if-eq p2, v0, :cond_1

    .line 627
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->scrollTo(II)V

    :cond_1
    return-void
.end method

.method public scrollViewTo(II)V
    .locals 0

    .line 644
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->scrollTo(II)V

    return-void
.end method

.method public setAdapter(Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;)V
    .locals 1

    .line 222
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxAdapterStack:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;

    .line 223
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mObserver:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->registerObserver(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObserver;)V

    .line 224
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->refreshView()V

    return-void
.end method

.method public setAnimationType(I)V
    .locals 1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    .line 237
    new-instance p1, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownStackAnimator;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownStackAnimator;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V

    goto :goto_0

    .line 234
    :cond_0
    new-instance p1, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V

    goto :goto_0

    .line 231
    :cond_1
    new-instance p1, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAllMoveDownAnimator;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAllMoveDownAnimator;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V

    .line 240
    :goto_0
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setRxAdapterAnimator(Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;)V

    return-void
.end method

.method public setDuration(I)V
    .locals 0

    .line 727
    iput p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mDuration:I

    return-void
.end method

.method public setItemExpendListener(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ItemExpendListener;)V
    .locals 0

    .line 747
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mItemExpendListener:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ItemExpendListener;

    return-void
.end method

.method public setNumBottomShow(I)V
    .locals 0

    .line 735
    iput p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mNumBottomShow:I

    return-void
.end method

.method public setOverlapGaps(I)V
    .locals 0

    .line 696
    iput p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mOverlapGaps:I

    return-void
.end method

.method public setOverlapGapsCollapse(I)V
    .locals 0

    .line 704
    iput p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mOverlapGapsCollapse:I

    return-void
.end method

.method public setRxAdapterAnimator(Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;)V
    .locals 0

    .line 244
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->clearScrollYAndTranslation()V

    .line 245
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxAdapterAnimator:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;

    .line 246
    instance-of p1, p1, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownStackAnimator;

    if-eqz p1, :cond_0

    .line 247
    new-instance p1, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    return-void

    .line 249
    :cond_0
    iput-object p0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mRxScrollDelegate:Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;

    return-void
.end method

.method public setScrollEnable(Z)V
    .locals 0

    .line 708
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mScrollEnable:Z

    return-void
.end method

.method public setSelectPosition(I)V
    .locals 2

    .line 687
    iput p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mSelectPosition:I

    .line 688
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->mItemExpendListener:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ItemExpendListener;

    const/4 v1, -0x1

    if-eq p1, v1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    invoke-interface {v0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ItemExpendListener;->onItemExpend(Z)V

    return-void
.end method

.method public setViewScrollX(I)V
    .locals 0

    .line 639
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setScrollX(I)V

    return-void
.end method

.method public setViewScrollY(I)V
    .locals 0

    .line 654
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setScrollY(I)V

    return-void
.end method

.method public updateSelectPosition(I)V
    .locals 1

    .line 199
    new-instance v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$1;

    invoke-direct {v0, p0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$1;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;I)V

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
