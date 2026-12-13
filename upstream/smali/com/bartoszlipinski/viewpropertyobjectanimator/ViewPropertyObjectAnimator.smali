.class public Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
.super Ljava/lang/Object;
.source "ViewPropertyObjectAnimator.java"


# instance fields
.field private mDimensionListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;

.field private mDuration:J

.field private mInterpolator:Landroid/view/animation/Interpolator;

.field private mListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/animation/Animator$AnimatorListener;",
            ">;"
        }
    .end annotation
.end field

.field private mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

.field private mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

.field private mPauseListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/animation/Animator$AnimatorPauseListener;",
            ">;"
        }
    .end annotation
.end field

.field private mPropertyHoldersMap:Landroidx/collection/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/ArrayMap<",
            "Landroid/util/Property<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;",
            "Landroid/animation/PropertyValuesHolder;",
            ">;"
        }
    .end annotation
.end field

.field private mScrollListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;

.field private mStartDelay:J

.field private mUpdateListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/animation/ValueAnimator$AnimatorUpdateListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mWithLayer:Z


# direct methods
.method private constructor <init>(Landroid/view/View;)V
    .locals 2

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 42
    iput-wide v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDuration:J

    .line 43
    iput-wide v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mStartDelay:J

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mWithLayer:Z

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mListeners:Ljava/util/List;

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mUpdateListeners:Ljava/util/List;

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPauseListeners:Ljava/util/List;

    .line 49
    new-instance v0, Landroidx/collection/ArrayMap;

    invoke-direct {v0}, Landroidx/collection/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPropertyHoldersMap:Landroidx/collection/ArrayMap;

    .line 56
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mView:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static synthetic access$000(Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;)Z
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->hasView()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 39
    iget-object p0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mView:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method public static animate(Landroid/view/View;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 60
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    invoke-direct {v0, p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method private animateProperty(Landroid/util/Property;F)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Property<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;F)V"
        }
    .end annotation

    .line 64
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->hasView()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 65
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/Property;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    .line 66
    invoke-direct {p0, p1, v0, p2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBetween(Landroid/util/Property;FF)V

    :cond_0
    return-void
.end method

.method private animatePropertyBetween(Landroid/util/Property;FF)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Property<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;FF)V"
        }
    .end annotation

    .line 79
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPropertyHoldersMap:Landroidx/collection/ArrayMap;

    invoke-virtual {v0, p1}, Landroidx/collection/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPropertyHoldersMap:Landroidx/collection/ArrayMap;

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p2, v1, v2

    const/4 p2, 0x1

    aput p3, v1, p2

    invoke-static {p1, v1}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroidx/collection/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private animatePropertyBy(Landroid/util/Property;F)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/Property<",
            "Landroid/view/View;",
            "Ljava/lang/Float;",
            ">;F)V"
        }
    .end annotation

    .line 71
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->hasView()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 72
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/Property;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    add-float/2addr p2, v0

    .line 74
    invoke-direct {p0, p1, v0, p2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBetween(Landroid/util/Property;FF)V

    :cond_0
    return-void
.end method

.method private hasView()Z
    .locals 1

    .line 634
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private initDimensionListener()Z
    .locals 2

    .line 507
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDimensionListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;

    if-nez v0, :cond_1

    .line 508
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->hasView()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 511
    :cond_0
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;

    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-direct {v0, v1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDimensionListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private initMarginListener()Z
    .locals 2

    .line 496
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    if-nez v0, :cond_1

    .line 497
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->hasView()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 500
    :cond_0
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-direct {v0, v1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private initPaddingListener()Z
    .locals 2

    .line 517
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    if-nez v0, :cond_1

    .line 518
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->hasView()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 521
    :cond_0
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-direct {v0, v1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    :cond_1
    const/4 v0, 0x1

    return v0
.end method

.method private initScrollListener()Z
    .locals 2

    .line 527
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mScrollListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;

    if-nez v0, :cond_1

    .line 528
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->hasView()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 531
    :cond_0
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;

    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-direct {v0, v1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mScrollListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;

    :cond_1
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 563
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addPauseListener(Landroid/animation/Animator$AnimatorPauseListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 594
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPauseListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 578
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mUpdateListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public alpha(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 152
    sget-object v0, Landroid/view/View;->ALPHA:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public alphaBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 157
    sget-object v0, Landroid/view/View;->ALPHA:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method

.method public bottomMargin(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 270
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 271
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->bottomMargin(I)V

    :cond_0
    return-object p0
.end method

.method public bottomMarginBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 277
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 278
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->bottomMarginBy(I)V

    :cond_0
    return-object p0
.end method

.method public bottomPadding(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 410
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 411
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->bottomPadding(I)V

    :cond_0
    return-object p0
.end method

.method public bottomPaddingBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 417
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 418
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->bottomPaddingBy(I)V

    :cond_0
    return-object p0
.end method

.method public get()Landroid/animation/ObjectAnimator;
    .locals 6

    .line 639
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->hasView()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 640
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPropertyHoldersMap:Landroidx/collection/ArrayMap;

    invoke-virtual {v0}, Landroidx/collection/ArrayMap;->values()Ljava/util/Collection;

    move-result-object v0

    .line 641
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v2

    new-array v2, v2, [Landroid/animation/PropertyValuesHolder;

    invoke-interface {v0, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/animation/PropertyValuesHolder;

    invoke-static {v1, v0}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 644
    iget-boolean v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mWithLayer:Z

    if-eqz v1, :cond_0

    .line 645
    new-instance v1, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$3;

    invoke-direct {v1, p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$3;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;)V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 661
    :cond_0
    iget-wide v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mStartDelay:J

    const-wide/16 v3, -0x1

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1

    .line 662
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    .line 664
    :cond_1
    iget-wide v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDuration:J

    cmp-long v3, v1, v3

    if-eqz v3, :cond_2

    .line 665
    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 667
    :cond_2
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mInterpolator:Landroid/view/animation/Interpolator;

    if-eqz v1, :cond_3

    .line 668
    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 670
    :cond_3
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/animation/Animator$AnimatorListener;

    .line 671
    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    goto :goto_0

    .line 673
    :cond_4
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    if-eqz v1, :cond_5

    .line 674
    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 676
    :cond_5
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDimensionListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;

    if-eqz v1, :cond_6

    .line 677
    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 679
    :cond_6
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    if-eqz v1, :cond_7

    .line 680
    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 682
    :cond_7
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mScrollListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;

    if-eqz v1, :cond_8

    .line 683
    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 685
    :cond_8
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mUpdateListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/animation/ValueAnimator$AnimatorUpdateListener;

    .line 686
    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    goto :goto_1

    .line 689
    :cond_9
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPauseListeners:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/animation/Animator$AnimatorPauseListener;

    .line 690
    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->addPauseListener(Landroid/animation/Animator$AnimatorPauseListener;)V

    goto :goto_2

    :cond_a
    return-object v0

    .line 695
    :cond_b
    sget-object v0, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v1, 0x2

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    invoke-static {v2, v0, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    return-object v0

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public height(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 340
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initDimensionListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 341
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDimensionListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->height(I)V

    :cond_0
    return-object p0
.end method

.method public heightBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 347
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initDimensionListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 348
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDimensionListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->heightBy(I)V

    :cond_0
    return-object p0
.end method

.method public horizontalMargin(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 284
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 285
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->horizontalMargin(I)V

    :cond_0
    return-object p0
.end method

.method public horizontalMarginBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 291
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 292
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->horizontalMarginBy(I)V

    :cond_0
    return-object p0
.end method

.method public horizontalPadding(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 424
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 425
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->horizontalPadding(I)V

    :cond_0
    return-object p0
.end method

.method public horizontalPaddingBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 431
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 432
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->horizontalPaddingBy(I)V

    :cond_0
    return-object p0
.end method

.method public leftMargin(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 228
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 229
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->leftMargin(I)V

    :cond_0
    return-object p0
.end method

.method public leftMarginBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 235
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 236
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->leftMarginBy(I)V

    :cond_0
    return-object p0
.end method

.method public leftPadding(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 368
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 369
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->leftPadding(I)V

    :cond_0
    return-object p0
.end method

.method public leftPaddingBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 375
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 376
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->leftPaddingBy(I)V

    :cond_0
    return-object p0
.end method

.method public margin(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 312
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 313
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->margin(I)V

    :cond_0
    return-object p0
.end method

.method public marginBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 319
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 320
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->marginBy(I)V

    :cond_0
    return-object p0
.end method

.method public padding(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 452
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 453
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->padding(I)V

    :cond_0
    return-object p0
.end method

.method public paddingBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 459
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 460
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->paddingBy(I)V

    :cond_0
    return-object p0
.end method

.method public removeAllListeners()Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 573
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-object p0
.end method

.method public removeAllPauseListeners()Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 608
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPauseListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-object p0
.end method

.method public removeAllUpdateListeners()Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 588
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mUpdateListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-object p0
.end method

.method public removeListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 568
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public removePauseListener(Landroid/animation/Animator$AnimatorPauseListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 601
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPauseListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public removeUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 583
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mUpdateListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public rightMargin(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 256
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 257
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->rightMargin(I)V

    :cond_0
    return-object p0
.end method

.method public rightMarginBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 263
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 264
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->rightMarginBy(I)V

    :cond_0
    return-object p0
.end method

.method public rightPadding(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 396
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 397
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->rightPadding(I)V

    :cond_0
    return-object p0
.end method

.method public rightPaddingBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 403
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 404
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->rightPaddingBy(I)V

    :cond_0
    return-object p0
.end method

.method public rotation(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 162
    sget-object v0, Landroid/view/View;->ROTATION:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public rotationBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 167
    sget-object v0, Landroid/view/View;->ROTATION:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method

.method public rotationX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 172
    sget-object v0, Landroid/view/View;->ROTATION_X:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public rotationXBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 177
    sget-object v0, Landroid/view/View;->ROTATION_X:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method

.method public rotationY(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 182
    sget-object v0, Landroid/view/View;->ROTATION_Y:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public rotationYBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 187
    sget-object v0, Landroid/view/View;->ROTATION_Y:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method

.method public scaleX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 84
    sget-object v0, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public scaleXBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 89
    sget-object v0, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method

.method public scaleY(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 94
    sget-object v0, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public scaleYBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 99
    sget-object v0, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method

.method public scales(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 0

    .line 104
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleY(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    .line 105
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    return-object p0
.end method

.method public scalesBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 0

    .line 110
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleYBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    .line 111
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->scaleXBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    return-object p0
.end method

.method public scrollX(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 466
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initScrollListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 467
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mScrollListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->scrollX(I)V

    :cond_0
    return-object p0
.end method

.method public scrollXBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 473
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initScrollListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 474
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mScrollListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->scrollXBy(I)V

    :cond_0
    return-object p0
.end method

.method public scrollY(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 480
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initScrollListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 481
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mScrollListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->scrollY(I)V

    :cond_0
    return-object p0
.end method

.method public scrollYBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 487
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initScrollListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 488
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mScrollListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->scrollYBy(I)V

    :cond_0
    return-object p0
.end method

.method public setDuration(J)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    .line 553
    iput-wide p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDuration:J

    return-object p0

    .line 551
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "duration cannot be < 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setInterpolator(Landroid/view/animation/Interpolator;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 0

    .line 558
    iput-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mInterpolator:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method public setStartDelay(J)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    .line 545
    iput-wide p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mStartDelay:J

    return-object p0

    .line 543
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string/jumbo p2, "startDelay cannot be < 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public size(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 354
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initDimensionListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 355
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDimensionListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->size(I)V

    :cond_0
    return-object p0
.end method

.method public sizeBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 361
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initDimensionListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 362
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDimensionListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->sizeBy(I)V

    :cond_0
    return-object p0
.end method

.method public start()V
    .locals 1

    .line 699
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->get()Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public topMargin(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 242
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 243
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->topMargin(I)V

    :cond_0
    return-object p0
.end method

.method public topMarginBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 249
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 250
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->topMarginBy(I)V

    :cond_0
    return-object p0
.end method

.method public topPadding(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 382
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 383
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->topPadding(I)V

    :cond_0
    return-object p0
.end method

.method public topPaddingBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 389
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 390
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->topPaddingBy(I)V

    :cond_0
    return-object p0
.end method

.method public translationX(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 116
    sget-object v0, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public translationXBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 121
    sget-object v0, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method

.method public translationY(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 126
    sget-object v0, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public translationYBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 131
    sget-object v0, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method

.method public translationZ(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 138
    sget-object v0, Landroid/view/View;->TRANSLATION_Z:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public translationZBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 146
    sget-object v0, Landroid/view/View;->TRANSLATION_Z:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method

.method public verticalMargin(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 298
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 299
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->verticalMargin(I)V

    :cond_0
    return-object p0
.end method

.method public verticalMarginBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 305
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initMarginListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 306
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mMarginListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->verticalMarginBy(I)V

    :cond_0
    return-object p0
.end method

.method public verticalPadding(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 438
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 439
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->verticalPadding(I)V

    :cond_0
    return-object p0
.end method

.method public verticalPaddingBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 445
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initPaddingListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 446
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mPaddingListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->verticalPaddingBy(I)V

    :cond_0
    return-object p0
.end method

.method public width(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 326
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initDimensionListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 327
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDimensionListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->width(I)V

    :cond_0
    return-object p0
.end method

.method public widthBy(I)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 333
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->initDimensionListener()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 334
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mDimensionListener:Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;

    invoke-virtual {v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->widthBy(I)V

    :cond_0
    return-object p0
.end method

.method public withEndAction(Ljava/lang/Runnable;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 624
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$2;

    invoke-direct {v0, p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$2;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object p1

    return-object p1
.end method

.method public withLayer()Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    const/4 v0, 0x1

    .line 537
    iput-boolean v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->mWithLayer:Z

    return-object p0
.end method

.method public withStartAction(Ljava/lang/Runnable;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 614
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$1;

    invoke-direct {v0, p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator$1;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;

    move-result-object p1

    return-object p1
.end method

.method public x(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 192
    sget-object v0, Landroid/view/View;->X:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public xBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 197
    sget-object v0, Landroid/view/View;->X:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method

.method public y(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 202
    sget-object v0, Landroid/view/View;->Y:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public yBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 207
    sget-object v0, Landroid/view/View;->Y:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method

.method public z(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 214
    sget-object v0, Landroid/view/View;->Z:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animateProperty(Landroid/util/Property;F)V

    return-object p0
.end method

.method public zBy(F)Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;
    .locals 1

    .line 222
    sget-object v0, Landroid/view/View;->Z:Landroid/util/Property;

    invoke-direct {p0, v0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ViewPropertyObjectAnimator;->animatePropertyBy(Landroid/util/Property;F)V

    return-object p0
.end method
