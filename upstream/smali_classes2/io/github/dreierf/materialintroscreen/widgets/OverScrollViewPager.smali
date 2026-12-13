.class public Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;
.super Landroid/widget/RelativeLayout;
.source "OverScrollViewPager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;
    }
.end annotation


# instance fields
.field private finishListener:Lio/github/dreierf/materialintroscreen/listeners/IFinishListener;

.field private mIsBeingDragged:Z

.field private mMotionBeginX:F

.field private mTouchSlop:I

.field private positionOffset:F

.field private swipeableViewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 25
    invoke-direct {p0, p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 29
    invoke-direct {p0, p1, p2, v0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    .line 17
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->swipeableViewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    const/4 p1, 0x0

    .line 18
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mIsBeingDragged:Z

    const/4 p1, 0x0

    .line 19
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mMotionBeginX:F

    .line 20
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->positionOffset:F

    .line 35
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->createOverScrollView()Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object p1

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->swipeableViewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    .line 36
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 39
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->swipeableViewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {p0, p2, p1}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 41
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mTouchSlop:I

    return-void
.end method

.method static synthetic access$000(Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;F)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->moveOverScrollView(F)V

    return-void
.end method

.method private calculateOffset()F
    .locals 3

    .line 107
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    div-float/2addr v0, v1

    return v0
.end method

.method private canOverScrollAtEnd()Z
    .locals 4

    .line 127
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->getOverScrollView()Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object v0

    .line 128
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getAdapter()Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 129
    invoke-virtual {v1}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v3

    if-lez v3, :cond_0

    .line 130
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->alphaExitTransitionEnabled()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v0

    invoke-virtual {v1}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    if-ne v0, v1, :cond_0

    return v3

    :cond_0
    return v2
.end method

.method private canScroll(F)Z
    .locals 1

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private createOverScrollView()Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;
    .locals 3

    .line 140
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 141
    sget v1, Lio/github/dreierf/materialintroscreen/R$id;->swipeable_view_pager:I

    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setId(I)V

    return-object v0
.end method

.method private finishOverScrollViewWithAnimation(F)V
    .locals 7

    .line 123
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;

    float-to-int v2, p1

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->getWidth()I

    move-result p1

    neg-int v3, p1

    new-instance v6, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v6}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    const-wide/16 v4, 0x12c

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;-><init>(Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;IIJLandroid/view/animation/Interpolator;)V

    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private moveOverScrollView(F)V
    .locals 3

    .line 94
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->canScroll(F)Z

    move-result v0

    if-eqz v0, :cond_0

    neg-float p1, p1

    float-to-int p1, p1

    const/4 v0, 0x0

    .line 95
    invoke-virtual {p0, p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->scrollTo(II)V

    .line 97
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->calculateOffset()F

    move-result p1

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->positionOffset:F

    .line 98
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->swipeableViewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getAdapter()Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v1

    invoke-virtual {v1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getLastItemPosition()I

    move-result v1

    iget v2, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->positionOffset:F

    invoke-virtual {p1, v1, v2, v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->onPageScrolled(IFI)V

    .line 100
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->shouldFinish()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 101
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->finishListener:Lio/github/dreierf/materialintroscreen/listeners/IFinishListener;

    invoke-interface {p1}, Lio/github/dreierf/materialintroscreen/listeners/IFinishListener;->doOnFinish()V

    :cond_0
    return-void
.end method

.method private resetOverScrollViewWithAnimation(F)V
    .locals 7

    .line 119
    new-instance v0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;

    float-to-int v2, p1

    new-instance v6, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v6}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    const/4 v3, 0x0

    const-wide/16 v4, 0x12c

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager$SmoothScrollRunnable;-><init>(Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;IIJLandroid/view/animation/Interpolator;)V

    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private shouldFinish()Z
    .locals 2

    .line 111
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->positionOffset:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public getOverScrollView()Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;
    .locals 1

    .line 86
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->swipeableViewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    return-object v0
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    .line 46
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    .line 49
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mMotionBeginX:F

    const/4 p1, 0x0

    .line 50
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mIsBeingDragged:Z

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 52
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mIsBeingDragged:Z

    if-nez v0, :cond_1

    .line 53
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mMotionBeginX:F

    sub-float/2addr p1, v0

    .line 55
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mTouchSlop:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 56
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->canOverScrollAtEnd()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_1

    const/4 p1, 0x1

    .line 57
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mIsBeingDragged:Z

    .line 63
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mIsBeingDragged:Z

    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 68
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 69
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mMotionBeginX:F

    sub-float/2addr p1, v1

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 72
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->moveOverScrollView(F)V

    goto :goto_1

    :cond_0
    if-ne v0, v2, :cond_2

    .line 74
    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->positionOffset:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 75
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->finishOverScrollViewWithAnimation(F)V

    goto :goto_0

    .line 77
    :cond_1
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->resetOverScrollViewWithAnimation(F)V

    :goto_0
    const/4 p1, 0x0

    .line 79
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->mIsBeingDragged:Z

    :cond_2
    :goto_1
    return v2
.end method

.method public registerFinishListener(Lio/github/dreierf/materialintroscreen/listeners/IFinishListener;)V
    .locals 0

    .line 90
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->finishListener:Lio/github/dreierf/materialintroscreen/listeners/IFinishListener;

    return-void
.end method
