.class Lcom/qmuiteam/qmui/arch/QMUIFragment$6;
.super Ljava/lang/Object;
.source "QMUIFragment.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/SwipeBackLayout$SwipeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private mModifiedFragment:Lcom/qmuiteam/qmui/arch/QMUIFragment;

.field final synthetic this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V
    .locals 0

    .line 570
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 572
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->mModifiedFragment:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    return-void
.end method

.method static synthetic access$1000(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;Landroid/view/ViewGroup;Landroid/view/View;I)V
    .locals 0

    .line 570
    invoke-direct {p0, p1, p2, p3}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->addViewInSwipeBack(Landroid/view/ViewGroup;Landroid/view/View;I)V

    return-void
.end method

.method static synthetic access$1100(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;Landroidx/fragment/app/Fragment;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 570
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->handleChildFragmentListWhenSwipeBackStart(Landroidx/fragment/app/Fragment;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1200(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;Landroid/view/ViewGroup;Landroidx/arch/core/util/Function;)V
    .locals 0

    .line 570
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->removeViewInSwipeBack(Landroid/view/ViewGroup;Landroidx/arch/core/util/Function;)V

    return-void
.end method

.method static synthetic access$800(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;)Lcom/qmuiteam/qmui/arch/QMUIFragment;
    .locals 0

    .line 570
    iget-object p0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->mModifiedFragment:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    return-object p0
.end method

.method static synthetic access$802(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;Lcom/qmuiteam/qmui/arch/QMUIFragment;)Lcom/qmuiteam/qmui/arch/QMUIFragment;
    .locals 0

    .line 570
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->mModifiedFragment:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    return-object p1
.end method

.method private addViewInSwipeBack(Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 1

    const/4 v0, -0x1

    .line 764
    invoke-direct {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->addViewInSwipeBack(Landroid/view/ViewGroup;Landroid/view/View;I)V

    return-void
.end method

.method private addViewInSwipeBack(Landroid/view/ViewGroup;Landroid/view/View;I)V
    .locals 2

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 769
    sget v0, Lcom/qmuiteam/qmui/arch/R$id;->qmui_arch_swipe_layout_in_back:I

    const-string v1, "swipe_back_view"

    invoke-virtual {p2, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 770
    invoke-virtual {p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :cond_0
    return-void
.end method

.method private handleChildFragmentListWhenSwipeBackStart(Landroidx/fragment/app/Fragment;Landroid/view/View;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalAccessException;
        }
    .end annotation

    .line 793
    instance-of v0, p2, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 794
    check-cast p2, Landroid/view/ViewGroup;

    .line 795
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    .line 796
    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object p1

    .line 799
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    move-object v3, v0

    move v2, v1

    :catch_0
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/Fragment;

    .line 800
    instance-of v5, v4, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    if-eqz v5, :cond_0

    .line 801
    move-object v5, v4

    check-cast v5, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    .line 804
    :try_start_0
    const-class v6, Landroidx/fragment/app/Fragment;

    const-string v7, "mContainerId"

    invoke-virtual {v6, v7}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v7, 0x1

    .line 808
    invoke-virtual {v6, v7}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 809
    invoke-virtual {v6, v5}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v6

    if-eqz v6, :cond_0

    if-eq v2, v6, :cond_1

    .line 813
    invoke-virtual {p2, v6}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/view/ViewGroup;

    move v2, v6

    :cond_1
    if-eqz v3, :cond_0

    .line 816
    invoke-static {v5, v7}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$902(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)Z

    .line 818
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v6

    .line 817
    invoke-virtual {v4, v6, v3, v0}, Landroidx/fragment/app/Fragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object v6

    .line 819
    invoke-static {v5, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$902(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)Z

    .line 820
    invoke-direct {p0, v3, v6}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->addViewInSwipeBack(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 821
    invoke-direct {p0, v4, v6}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->handleChildFragmentListWhenSwipeBackStart(Landroidx/fragment/app/Fragment;Landroid/view/View;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private handleSwipeBackCancelOrFinished(Landroid/view/ViewGroup;)V
    .locals 1

    .line 831
    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$3;

    invoke-direct {v0, p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$3;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;)V

    invoke-direct {p0, p1, v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->removeViewInSwipeBack(Landroid/view/ViewGroup;Landroidx/arch/core/util/Function;)V

    const/4 p1, 0x0

    .line 866
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->mModifiedFragment:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    return-void
.end method

.method private removeViewInSwipeBack(Landroid/view/ViewGroup;Landroidx/arch/core/util/Function;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Landroidx/arch/core/util/Function<",
            "Landroid/view/View;",
            "Ljava/lang/Void;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 776
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_2

    .line 778
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 779
    sget v2, Lcom/qmuiteam/qmui/arch/R$id;->qmui_arch_swipe_layout_in_back:I

    invoke-virtual {v1, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    .line 780
    const-string v3, "swipe_back_view"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-eqz p2, :cond_0

    .line 782
    invoke-interface {p2, v1}, Landroidx/arch/core/util/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    .line 784
    :cond_0
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public onScroll(IIF)V
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    .line 650
    invoke-static {v0, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/4 v1, 0x0

    invoke-static {v1, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    .line 651
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->findFragmentContainerProvider()Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 652
    invoke-interface {v1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getFragmentContainerView()Landroidx/fragment/app/FragmentContainerView;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 655
    :cond_0
    invoke-interface {v1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getFragmentContainerView()Landroidx/fragment/app/FragmentContainerView;

    move-result-object v1

    .line 656
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    .line 657
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentContainerView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3, p1, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->backViewInitOffset(Landroid/content/Context;II)I

    move-result p1

    .line 656
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    int-to-float p1, p1

    sub-float/2addr v0, p3

    mul-float/2addr p1, v0

    float-to-int p1, p1

    .line 658
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentContainerView;->getChildCount()I

    move-result p3

    add-int/lit8 p3, p3, -0x1

    :goto_0
    if-ltz p3, :cond_2

    .line 660
    invoke-virtual {v1, p3}, Landroidx/fragment/app/FragmentContainerView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 661
    sget v2, Lcom/qmuiteam/qmui/arch/R$id;->qmui_arch_swipe_layout_in_back:I

    invoke-virtual {v0, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    .line 662
    const-string v3, "swipe_back_view"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 663
    invoke-static {v0, p2, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->offsetInSwipeBack(Landroid/view/View;II)V

    :cond_1
    add-int/lit8 p3, p3, -0x1

    goto :goto_0

    .line 666
    :cond_2
    iget-object p3, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {p3}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$600(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    move-result-object p3

    if-eqz p3, :cond_3

    .line 667
    iget-object p3, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {p3}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$600(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    move-result-object p3

    invoke-static {p3, p2, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->offsetInSwipeBack(Landroid/view/View;II)V

    :cond_3
    :goto_1
    return-void
.end method

.method public onScrollOverThreshold()V
    .locals 2

    .line 760
    invoke-static {}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$400()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SwipeListener:onEdgeTouch:onScrollOverThreshold"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onScrollStateChange(IF)V
    .locals 4

    .line 576
    invoke-static {}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$400()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SwipeListener:onScrollStateChange: state = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ;scrollPercent = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 577
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->findFragmentContainerProvider()Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 578
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getFragmentContainerView()Landroidx/fragment/app/FragmentContainerView;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 581
    :cond_0
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getFragmentContainerView()Landroidx/fragment/app/FragmentContainerView;

    move-result-object v1

    .line 582
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    if-eqz p1, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    invoke-static {v2, v3}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$502(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)Z

    if-nez p1, :cond_6

    .line 584
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$600(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    move-result-object p1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    if-eqz p1, :cond_4

    cmpg-float p1, p2, v3

    if-gtz p1, :cond_2

    .line 586
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$600(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->unBind()V

    .line 587
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$602(Lcom/qmuiteam/qmui/arch/QMUIFragment;Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    return-void

    :cond_2
    cmpl-float p1, p2, v2

    if-ltz p1, :cond_6

    .line 590
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 591
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->popBackStack()V

    .line 592
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$600(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->hasChildWindow()Z

    move-result p1

    if-eqz p1, :cond_3

    sget p1, Lcom/qmuiteam/qmui/arch/R$anim;->swipe_back_exit_still:I

    goto :goto_1

    :cond_3
    sget p1, Lcom/qmuiteam/qmui/arch/R$anim;->swipe_back_exit:I

    .line 594
    :goto_1
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    sget v0, Lcom/qmuiteam/qmui/arch/R$anim;->swipe_back_enter:I

    invoke-virtual {p2, v0, p1}, Landroidx/fragment/app/FragmentActivity;->overridePendingTransition(II)V

    return-void

    :cond_4
    cmpg-float p1, p2, v3

    if-gtz p1, :cond_5

    .line 600
    invoke-direct {p0, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->handleSwipeBackCancelOrFinished(Landroid/view/ViewGroup;)V

    return-void

    :cond_5
    cmpl-float p1, p2, v2

    if-ltz p1, :cond_6

    .line 602
    invoke-direct {p0, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->handleSwipeBackCancelOrFinished(Landroid/view/ViewGroup;)V

    .line 603
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getContainerFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    .line 604
    new-instance p2, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$1;

    invoke-direct {p2, p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$1;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;)V

    const/4 v0, -0x1

    invoke-static {p1, v0, p2}, Lcom/qmuiteam/qmui/arch/Utils;->findAndModifyOpInBackStackRecord(Landroidx/fragment/app/FragmentManager;ILcom/qmuiteam/qmui/arch/Utils$OpHandler;)V

    .line 643
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->popBackStack()V

    :cond_6
    :goto_2
    return-void
.end method

.method public onSwipeBackBegin(II)V
    .locals 8

    .line 674
    invoke-static {}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$400()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "SwipeListener:onSwipeBackBegin: moveEdge = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 675
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->findFragmentContainerProvider()Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 676
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getFragmentContainerView()Landroidx/fragment/app/FragmentContainerView;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 679
    :cond_0
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getFragmentContainerView()Landroidx/fragment/app/FragmentContainerView;

    move-result-object v1

    .line 681
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$700(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/qmuiteam/qmui/util/QMUIKeyboardHelper;->hideKeyboard(Landroid/view/View;)Z

    .line 682
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onDragStart()V

    .line 683
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getContainerFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 684
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, -0x1

    if-le v2, v3, :cond_1

    .line 686
    new-instance v2, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;

    invoke-direct {v2, p0, v1, p2, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;Landroidx/fragment/app/FragmentContainerView;II)V

    invoke-static {v0, v4, v2}, Lcom/qmuiteam/qmui/arch/Utils;->findAndModifyOpInBackStackRecord(Landroidx/fragment/app/FragmentManager;ILcom/qmuiteam/qmui/arch/Utils$OpHandler;)V

    return-void

    .line 738
    :cond_1
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getParentFragment()Landroidx/fragment/app/Fragment;

    move-result-object v0

    if-nez v0, :cond_3

    .line 739
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 741
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 742
    invoke-static {}, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->getInstance()Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;

    move-result-object v2

    .line 743
    invoke-virtual {v2, v0}, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->getPenultimateActivity(Landroid/app/Activity;)Landroid/app/Activity;

    move-result-object v2

    const/4 v3, 0x0

    .line 744
    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    instance-of v5, v5, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    if-eqz v5, :cond_2

    .line 745
    iget-object v4, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    invoke-static {v4, v3}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$602(Lcom/qmuiteam/qmui/arch/QMUIFragment;Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    goto :goto_0

    .line 747
    :cond_2
    iget-object v5, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    new-instance v6, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    iget-object v7, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v7}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;-><init>(Landroid/content/Context;)V

    invoke-static {v5, v6}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$602(Lcom/qmuiteam/qmui/arch/QMUIFragment;Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    .line 748
    iget-object v5, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v5}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$600(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    move-result-object v5

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v3, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 751
    :goto_0
    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v3}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$600(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    move-result-object v3

    iget-object v4, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v4}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->restoreSubWindowWhenDragBack()Z

    move-result v4

    invoke-virtual {v3, v2, v0, v4}, Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;->bind(Landroid/app/Activity;Landroid/app/Activity;Z)V

    .line 752
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$600(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Lcom/qmuiteam/qmui/arch/SwipeBackgroundView;

    move-result-object v0

    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    .line 753
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v2, v1, p1, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->backViewInitOffset(Landroid/content/Context;II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    .line 752
    invoke-static {v0, p2, p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->offsetInSwipeBack(Landroid/view/View;II)V

    :cond_3
    :goto_1
    return-void
.end method
