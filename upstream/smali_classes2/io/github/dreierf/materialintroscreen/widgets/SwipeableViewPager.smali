.class public Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;
.super Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;
.source "SwipeableViewPager.java"


# instance fields
.field private alphaExitTransitionEnabled:Z

.field private currentIt:I

.field private startPos:F

.field private swipingAllowed:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 13
    iput p1, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->startPos:F

    const/4 p1, 0x0

    .line 16
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->alphaExitTransitionEnabled:Z

    const/4 p1, 0x1

    .line 20
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->swipingAllowed:Z

    return-void
.end method

.method private resolveSwipingRightAllowed()V
    .locals 2

    .line 108
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getAdapter()Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v1

    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->shouldLockSlide(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 109
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setSwipingRightAllowed(Z)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 111
    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setSwipingRightAllowed(Z)V

    return-void
.end method


# virtual methods
.method public alphaExitTransitionEnabled(Z)V
    .locals 0

    .line 100
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->alphaExitTransitionEnabled:Z

    return-void
.end method

.method public alphaExitTransitionEnabled()Z
    .locals 1

    .line 104
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->alphaExitTransitionEnabled:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->swipingAllowed:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public executeKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic getAdapter()Landroidx/viewpager/widget/PagerAdapter;
    .locals 1

    .line 12
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getAdapter()Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    return-object v0
.end method

.method public getAdapter()Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;
    .locals 1

    .line 74
    invoke-super {p0}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    check-cast v0, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    return-object v0
.end method

.method public getPreviousItem()I
    .locals 1

    .line 92
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public moveToNextPage()V
    .locals 2

    .line 84
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p0, v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setCurrentItem(IZ)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 25
    invoke-static {p1}, Landroidx/core/view/MotionEventCompat;->getActionMasked(Landroid/view/MotionEvent;)I

    move-result v0

    if-eqz v0, :cond_4

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 41
    invoke-super {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 31
    :cond_0
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->swipingAllowed:Z

    if-nez v0, :cond_1

    return v2

    .line 34
    :cond_1
    invoke-super {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 36
    :cond_2
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->swipingAllowed:Z

    if-nez v0, :cond_3

    return v2

    .line 39
    :cond_3
    invoke-super {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 29
    :cond_4
    invoke-super {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    .line 88
    invoke-super {p0, p1, p2, p3}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onPageScrolled(IFI)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 47
    invoke-static {p1}, Landroidx/core/view/MotionEventCompat;->getActionMasked(Landroid/view/MotionEvent;)I

    move-result v0

    if-eqz v0, :cond_4

    const/high16 v1, 0x41800000    # 16.0f

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    .line 68
    invoke-super {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 56
    :cond_0
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->swipingAllowed:Z

    if-nez v0, :cond_1

    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->startPos:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v0, v3

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    return v2

    .line 59
    :cond_1
    invoke-super {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 61
    :cond_2
    iget-boolean v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->swipingAllowed:Z

    if-nez v0, :cond_3

    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->startPos:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v0, v3

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    .line 62
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getWidth()I

    move-result p1

    iget v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->currentIt:I

    mul-int/2addr p1, v0

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->smoothScrollTo(II)V

    return v2

    :cond_3
    const/4 v0, 0x0

    .line 65
    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->startPos:F

    .line 66
    invoke-super {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 51
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->startPos:F

    .line 52
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v0

    iput v0, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->currentIt:I

    .line 53
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->resolveSwipingRightAllowed()V

    .line 54
    invoke-super {p0, p1}, Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public setSwipingRightAllowed(Z)V
    .locals 0

    .line 96
    iput-boolean p1, p0, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->swipingAllowed:Z

    return-void
.end method
