.class public abstract Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MaterialIntroActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$FinishScreenClickListener;,
        Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;
    }
.end annotation


# instance fields
.field private adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

.field private argbEvaluator:Landroid/animation/ArgbEvaluator;

.field private backButton:Landroid/widget/ImageButton;

.field private backButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

.field private coordinatorLayout:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field private finishScreenClickListener:Landroid/view/View$OnClickListener;

.field private messageButton:Landroid/widget/Button;

.field private messageButtonBehaviourOnPageSelected:Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;

.field private messageButtonBehaviours:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;",
            ">;"
        }
    .end annotation
.end field

.field private navigationView:Landroid/widget/LinearLayout;

.field private nextButton:Landroid/widget/ImageButton;

.field private nextButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

.field private overScrollLayout:Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;

.field private pageIndicator:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

.field private pageIndicatorTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

.field private permissionNotGrantedClickListener:Landroid/view/View$OnClickListener;

.field private skipButton:Landroid/widget/ImageButton;

.field private skipButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

.field private viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

.field private viewPagerTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 58
    new-instance v0, Landroid/animation/ArgbEvaluator;

    invoke-direct {v0}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    .line 71
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButtonBehaviours:Landroid/util/SparseArray;

    return-void
.end method

.method static synthetic access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    return-object p0
.end method

.method static synthetic access$1000(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->navigationView:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Landroid/widget/Button;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$1200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;IF)Ljava/lang/Integer;
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->getBackgroundColor(IF)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;IF)Ljava/lang/Integer;
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->getButtonsColor(IF)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Landroid/widget/ImageButton;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$1500(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Landroid/widget/ImageButton;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->backButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$1600(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Landroid/widget/ImageButton;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->skipButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    return-object p0
.end method

.method static synthetic access$300(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButtonBehaviourOnPageSelected:Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;

    return-object p0
.end method

.method static synthetic access$400(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;ILio/github/dreierf/materialintroscreen/SlideFragment;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButtonBehaviour(ILio/github/dreierf/materialintroscreen/SlideFragment;)V

    return-void
.end method

.method static synthetic access$500(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->performFinish()V

    return-void
.end method

.method static synthetic access$800(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;
    .locals 0

    .line 46
    iget-object p0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->pageIndicator:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    return-object p0
.end method

.method static synthetic access$900(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Lio/github/dreierf/materialintroscreen/SlideFragment;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->errorOccurred(Lio/github/dreierf/materialintroscreen/SlideFragment;)V

    return-void
.end method

.method private color(I)I
    .locals 0

    .line 429
    invoke-static {p0, p1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p1

    return p1
.end method

.method private errorOccurred(Lio/github/dreierf/materialintroscreen/SlideFragment;)V
    .locals 1

    .line 406
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;->error()V

    .line 407
    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->cantMoveFurtherErrorMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method private getBackgroundColor(IF)Ljava/lang/Integer;
    .locals 3

    .line 421
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v1, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v1

    invoke-virtual {v1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->backgroundColor()I

    move-result v1

    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->color(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v2, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object p1

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->backgroundColor()I

    move-result p1

    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->color(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p2, v1, p1}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    return-object p1
.end method

.method private getButtonsColor(IF)Ljava/lang/Integer;
    .locals 3

    .line 425
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v1, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v1

    invoke-virtual {v1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->buttonsColor()I

    move-result v1

    invoke-direct {p0, v1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->color(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v2, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object p1

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->buttonsColor()I

    move-result p1

    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->color(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p2, v1, p1}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    return-object p1
.end method

.method private initOnPageChangeListeners()V
    .locals 4

    .line 317
    new-instance v0, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButton:Landroid/widget/Button;

    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButtonBehaviours:Landroid/util/SparseArray;

    invoke-direct {v0, v1, v2, v3}, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;-><init>(Landroid/widget/Button;Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;Landroid/util/SparseArray;)V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButtonBehaviourOnPageSelected:Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;

    .line 319
    new-instance v0, Lio/github/dreierf/materialintroscreen/animations/wrappers/BackButtonTranslationWrapper;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->backButton:Landroid/widget/ImageButton;

    invoke-direct {v0, v1}, Lio/github/dreierf/materialintroscreen/animations/wrappers/BackButtonTranslationWrapper;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->backButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 320
    new-instance v0, Lio/github/dreierf/materialintroscreen/animations/wrappers/PageIndicatorTranslationWrapper;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->pageIndicator:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    invoke-direct {v0, v1}, Lio/github/dreierf/materialintroscreen/animations/wrappers/PageIndicatorTranslationWrapper;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->pageIndicatorTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 321
    new-instance v0, Lio/github/dreierf/materialintroscreen/animations/wrappers/ViewPagerTranslationWrapper;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-direct {v0, v1}, Lio/github/dreierf/materialintroscreen/animations/wrappers/ViewPagerTranslationWrapper;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPagerTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 322
    new-instance v0, Lio/github/dreierf/materialintroscreen/animations/wrappers/SkipButtonTranslationWrapper;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->skipButton:Landroid/widget/ImageButton;

    invoke-direct {v0, v1}, Lio/github/dreierf/materialintroscreen/animations/wrappers/SkipButtonTranslationWrapper;-><init>(Landroid/view/View;)V

    iput-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->skipButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 324
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->overScrollLayout:Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;

    new-instance v1, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$4;

    invoke-direct {v1, p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$4;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->registerFinishListener(Lio/github/dreierf/materialintroscreen/listeners/IFinishListener;)V

    .line 331
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    new-instance v1, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;

    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-direct {v1, v2}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;-><init>(Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;)V

    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 332
    invoke-virtual {v1, v2}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->registerViewTranslationWrapper(Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;

    move-result-object v1

    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->backButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 333
    invoke-virtual {v1, v2}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->registerViewTranslationWrapper(Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;

    move-result-object v1

    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->pageIndicatorTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 334
    invoke-virtual {v1, v2}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->registerViewTranslationWrapper(Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;

    move-result-object v1

    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPagerTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 335
    invoke-virtual {v1, v2}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->registerViewTranslationWrapper(Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;

    move-result-object v1

    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->skipButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 336
    invoke-virtual {v1, v2}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->registerViewTranslationWrapper(Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;

    move-result-object v1

    new-instance v2, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;

    invoke-direct {v2, p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$6;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    .line 338
    invoke-virtual {v1, v2}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->registerOnPageScrolled(Lio/github/dreierf/materialintroscreen/listeners/IPageScrolledListener;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;

    move-result-object v1

    new-instance v2, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;)V

    .line 352
    invoke-virtual {v1, v2}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->registerOnPageScrolled(Lio/github/dreierf/materialintroscreen/listeners/IPageScrolledListener;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;

    move-result-object v1

    new-instance v2, Lio/github/dreierf/materialintroscreen/listeners/scrollListeners/ParallaxScrollListener;

    iget-object v3, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-direct {v2, v3}, Lio/github/dreierf/materialintroscreen/listeners/scrollListeners/ParallaxScrollListener;-><init>(Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;)V

    .line 353
    invoke-virtual {v1, v2}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->registerOnPageScrolled(Lio/github/dreierf/materialintroscreen/listeners/IPageScrolledListener;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;

    move-result-object v1

    iget-object v2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButtonBehaviourOnPageSelected:Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;

    .line 355
    invoke-virtual {v1, v2}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->registerPageSelectedListener(Lio/github/dreierf/materialintroscreen/listeners/IPageSelectedListener;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;

    move-result-object v1

    new-instance v2, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$5;

    invoke-direct {v2, p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$5;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    .line 356
    invoke-virtual {v1, v2}, Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;->registerPageSelectedListener(Lio/github/dreierf/materialintroscreen/listeners/IPageSelectedListener;)Lio/github/dreierf/materialintroscreen/listeners/ViewBehavioursOnPageChangeListener;

    move-result-object v1

    .line 331
    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->addOnPageChangeListener(Lio/github/dreierf/materialintroscreen/widgets/CustomViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private moveBack()V
    .locals 3

    .line 398
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v0

    if-nez v0, :cond_0

    .line 399
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->finish()V

    return-void

    .line 401
    :cond_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getPreviousItem()I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setCurrentItem(IZ)V

    return-void
.end method

.method private nextButtonBehaviour(ILio/github/dreierf/materialintroscreen/SlideFragment;)V
    .locals 1

    .line 370
    invoke-virtual {p2}, Lio/github/dreierf/materialintroscreen/SlideFragment;->hasNeededPermissionsToGrant()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 372
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButton:Landroid/widget/ImageButton;

    sget p2, Lio/github/dreierf/materialintroscreen/R$drawable;->ic_next:I

    invoke-static {p0, p2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 373
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButton:Landroid/widget/ImageButton;

    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->permissionNotGrantedClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 374
    :cond_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->isLastSlide(I)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 375
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButton:Landroid/widget/ImageButton;

    sget p2, Lio/github/dreierf/materialintroscreen/R$drawable;->ic_finish:I

    invoke-static {p0, p2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 376
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButton:Landroid/widget/ImageButton;

    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->finishScreenClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 378
    :cond_1
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButton:Landroid/widget/ImageButton;

    sget v0, Lio/github/dreierf/materialintroscreen/R$drawable;->ic_next:I

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 379
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButton:Landroid/widget/ImageButton;

    new-instance v0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$7;

    invoke-direct {v0, p0, p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$7;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Lio/github/dreierf/materialintroscreen/SlideFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private performFinish()V
    .locals 0

    .line 393
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->onFinish()V

    .line 394
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->finish()V

    return-void
.end method

.method private showError(Ljava/lang/String;)V
    .locals 2

    .line 411
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->coordinatorLayout:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    const/4 v1, -0x1

    invoke-static {v0, p1, v1}, Lcom/google/android/material/snackbar/Snackbar;->make(Landroid/view/View;Ljava/lang/CharSequence;I)Lcom/google/android/material/snackbar/Snackbar;

    move-result-object p1

    new-instance v0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$8;

    invoke-direct {v0, p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$8;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    invoke-virtual {p1, v0}, Lcom/google/android/material/snackbar/Snackbar;->setCallback(Lcom/google/android/material/snackbar/Snackbar$Callback;)Lcom/google/android/material/snackbar/Snackbar;

    move-result-object p1

    .line 417
    invoke-virtual {p1}, Lcom/google/android/material/snackbar/Snackbar;->show()V

    return-void
.end method


# virtual methods
.method public addSlide(Lio/github/dreierf/materialintroscreen/SlideFragment;)V
    .locals 1

    .line 180
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->addItem(Lio/github/dreierf/materialintroscreen/SlideFragment;)V

    return-void
.end method

.method public addSlide(Lio/github/dreierf/materialintroscreen/SlideFragment;Lio/github/dreierf/materialintroscreen/MessageButtonBehaviour;)V
    .locals 1

    .line 191
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->addItem(Lio/github/dreierf/materialintroscreen/SlideFragment;)V

    .line 192
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButtonBehaviours:Landroid/util/SparseArray;

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getLastItemPosition()I

    move-result v0

    invoke-virtual {p1, v0, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public enableLastSlideAlphaExitTransition(Z)V
    .locals 1

    .line 298
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->alphaExitTransitionEnabled(Z)V

    return-void
.end method

.method public getBackButtonTranslationWrapper()Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
    .locals 1

    .line 258
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->backButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    return-object v0
.end method

.method public getNextButtonTranslationWrapper()Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
    .locals 1

    .line 248
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    return-object v0
.end method

.method public getPageIndicatorTranslationWrapper()Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
    .locals 1

    .line 268
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->pageIndicatorTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    return-object v0
.end method

.method public getSkipButtonTranslationWrapper()Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
    .locals 1

    .line 288
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->skipButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    return-object v0
.end method

.method public getViewPagerTranslationWrapper()Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;
    .locals 1

    .line 278
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPagerTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    return-object v0
.end method

.method public hideBackButton()V
    .locals 2

    .line 238
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->backButton:Landroid/widget/ImageButton;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 239
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->skipButton:Landroid/widget/ImageButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 139
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->moveBack()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 75
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 78
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/high16 v0, 0x4000000

    .line 79
    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 82
    sget p1, Lio/github/dreierf/materialintroscreen/R$layout;->activity_material_intro:I

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->setContentView(I)V

    .line 84
    sget p1, Lio/github/dreierf/materialintroscreen/R$id;->view_pager_slides:I

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->overScrollLayout:Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;

    .line 85
    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/widgets/OverScrollViewPager;->getOverScrollView()Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object p1

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    .line 86
    sget p1, Lio/github/dreierf/materialintroscreen/R$id;->indicator:I

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->pageIndicator:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    .line 87
    sget p1, Lio/github/dreierf/materialintroscreen/R$id;->button_back:I

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->backButton:Landroid/widget/ImageButton;

    .line 88
    sget p1, Lio/github/dreierf/materialintroscreen/R$id;->button_next:I

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButton:Landroid/widget/ImageButton;

    .line 89
    sget p1, Lio/github/dreierf/materialintroscreen/R$id;->button_skip:I

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->skipButton:Landroid/widget/ImageButton;

    .line 90
    sget p1, Lio/github/dreierf/materialintroscreen/R$id;->button_message:I

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButton:Landroid/widget/Button;

    .line 91
    sget p1, Lio/github/dreierf/materialintroscreen/R$id;->coordinator_layout_slide:I

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->coordinatorLayout:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    .line 92
    sget p1, Lio/github/dreierf/materialintroscreen/R$id;->navigation_view:I

    invoke-virtual {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->navigationView:Landroid/widget/LinearLayout;

    .line 94
    new-instance p1, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-direct {p1, v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    .line 96
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 97
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setOffscreenPageLimit(I)V

    .line 98
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->pageIndicator:Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setViewPager(Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;)V

    .line 100
    new-instance p1, Lio/github/dreierf/materialintroscreen/animations/wrappers/NextButtonTranslationWrapper;

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButton:Landroid/widget/ImageButton;

    invoke-direct {p1, v0}, Lio/github/dreierf/materialintroscreen/animations/wrappers/NextButtonTranslationWrapper;-><init>(Landroid/view/View;)V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    .line 101
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->initOnPageChangeListeners()V

    .line 103
    new-instance p1, Lio/github/dreierf/materialintroscreen/listeners/clickListeners/PermissionNotGrantedClickListener;

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButtonTranslationWrapper:Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;

    invoke-direct {p1, p0, v0}, Lio/github/dreierf/materialintroscreen/listeners/clickListeners/PermissionNotGrantedClickListener;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Lio/github/dreierf/materialintroscreen/animations/ViewTranslationWrapper;)V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->permissionNotGrantedClickListener:Landroid/view/View$OnClickListener;

    .line 104
    new-instance p1, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$FinishScreenClickListener;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$FinishScreenClickListener;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;)V

    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->finishScreenClickListener:Landroid/view/View$OnClickListener;

    .line 106
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->setBackButtonVisible()V

    .line 108
    iget-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    new-instance v0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;

    invoke-direct {v0, p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    invoke-virtual {p1, v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onFinish()V
    .locals 0

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    packed-switch p1, :pswitch_data_0

    .line 164
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    .line 146
    :pswitch_0
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButtonBehaviours:Landroid/util/SparseArray;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {v1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 147
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButton:Landroid/widget/Button;

    invoke-virtual {v0}, Landroid/widget/Button;->performClick()Z

    goto :goto_0

    .line 151
    :pswitch_1
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v0

    .line 152
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v1, v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->isLastSlide(I)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v1, v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v1

    invoke-virtual {v1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->canMoveFurther()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 153
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->performFinish()V

    goto :goto_0

    .line 154
    :cond_0
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v1, v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->shouldLockSlide(I)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 155
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    invoke-virtual {v1, v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->errorOccurred(Lio/github/dreierf/materialintroscreen/SlideFragment;)V

    goto :goto_0

    .line 157
    :cond_1
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->moveToNextPage()V

    goto :goto_0

    .line 161
    :pswitch_2
    invoke-direct {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->moveBack()V

    .line 166
    :cond_2
    :goto_0
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 3

    .line 124
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->adapter:Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {v1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v1

    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v0

    .line 125
    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->hasNeededPermissionsToGrant()Z

    move-result v1

    if-nez v1, :cond_0

    .line 127
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setSwipingRightAllowed(Z)V

    .line 128
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {v1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v1

    invoke-direct {p0, v1, v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->nextButtonBehaviour(ILio/github/dreierf/materialintroscreen/SlideFragment;)V

    .line 129
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->messageButtonBehaviourOnPageSelected:Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;

    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->viewPager:Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    invoke-virtual {v1}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->getCurrentItem()I

    move-result v1

    invoke-virtual {v0, v1}, Lio/github/dreierf/materialintroscreen/listeners/MessageButtonBehaviourOnPageSelected;->pageSelected(I)V

    goto :goto_0

    .line 131
    :cond_0
    invoke-virtual {p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->showPermissionsNotGrantedError()V

    .line 134
    :goto_0
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    return-void
.end method

.method public setBackButtonVisible()V
    .locals 2

    .line 222
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->skipButton:Landroid/widget/ImageButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 224
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->backButton:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 225
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->backButton:Landroid/widget/ImageButton;

    new-instance v1, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$3;

    invoke-direct {v1, p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$3;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setSkipButtonVisible()V
    .locals 2

    .line 200
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->backButton:Landroid/widget/ImageButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 202
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->skipButton:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 203
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->skipButton:Landroid/widget/ImageButton;

    new-instance v1, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$2;

    invoke-direct {v1, p0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$2;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public showMessage(Ljava/lang/String;)V
    .locals 0

    .line 307
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method public showPermissionsNotGrantedError()V
    .locals 1

    .line 170
    sget v0, Lio/github/dreierf/materialintroscreen/R$string;->please_grant_permissions:I

    invoke-virtual {p0, v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->showError(Ljava/lang/String;)V

    return-void
.end method
