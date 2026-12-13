.class Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;
.super Ljava/lang/Object;
.source "MaterialIntroActivity.java"

# interfaces
.implements Lio/github/dreierf/materialintroscreen/listeners/IPageScrolledListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ColorTransitionScrollListener"
.end annotation


# instance fields
.field final synthetic this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;


# direct methods
.method private constructor <init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V
    .locals 0

    .line 432
    iput-object p1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$1;)V
    .locals 0

    .line 432
    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;-><init>(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)V

    return-void
.end method

.method private setViewsColor(IF)V
    .locals 2

    .line 446
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0, p1, p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$1200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;IF)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 447
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setBackgroundColor(I)V

    .line 448
    iget-object v1, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$1100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Landroid/widget/Button;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 450
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0, p1, p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$1300(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;IF)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 452
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-virtual {p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->getWindow()Landroid/view/Window;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 454
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$800(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;

    move-result-object p2

    invoke-virtual {p2, p1}, Lio/github/dreierf/materialintroscreen/widgets/InkPageIndicator;->setPageIndicatorColor(I)V

    .line 456
    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->tintButtons(Landroid/content/res/ColorStateList;)V

    return-void
.end method

.method private tintButtons(Landroid/content/res/ColorStateList;)V
    .locals 1

    .line 460
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$1400(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/view/ViewCompat;->setBackgroundTintList(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    .line 461
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$1500(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/view/ViewCompat;->setBackgroundTintList(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    .line 462
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$1600(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Landroid/widget/ImageButton;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/core/view/ViewCompat;->setBackgroundTintList(Landroid/view/View;Landroid/content/res/ColorStateList;)V

    return-void
.end method


# virtual methods
.method public pageScrolled(IF)V
    .locals 2

    .line 435
    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-ge p1, v0, :cond_0

    .line 436
    invoke-direct {p0, p1, p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->setViewsColor(IF)V

    return-void

    .line 437
    :cond_0
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object p2

    invoke-virtual {p2}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getCount()I

    move-result p2

    if-ne p2, v1, :cond_1

    .line 438
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$200(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;

    move-result-object p2

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->backgroundColor()I

    move-result v0

    invoke-virtual {p2, v0}, Lio/github/dreierf/materialintroscreen/widgets/SwipeableViewPager;->setBackgroundColor(I)V

    .line 439
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$1100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Landroid/widget/Button;

    move-result-object p2

    iget-object v0, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {v0}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object v0

    invoke-virtual {v0}, Lio/github/dreierf/materialintroscreen/SlideFragment;->backgroundColor()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setTextColor(I)V

    .line 441
    iget-object p2, p0, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->this$0:Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;

    invoke-static {p2}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;->access$100(Lio/github/dreierf/materialintroscreen/MaterialIntroActivity;)Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;

    move-result-object p2

    invoke-virtual {p2, p1}, Lio/github/dreierf/materialintroscreen/adapter/SlidesAdapter;->getItem(I)Lio/github/dreierf/materialintroscreen/SlideFragment;

    move-result-object p1

    invoke-virtual {p1}, Lio/github/dreierf/materialintroscreen/SlideFragment;->buttonsColor()I

    move-result p1

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-direct {p0, p1}, Lio/github/dreierf/materialintroscreen/MaterialIntroActivity$ColorTransitionScrollListener;->tintButtons(Landroid/content/res/ColorStateList;)V

    :cond_1
    return-void
.end method
