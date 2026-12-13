.class Lcom/qmuiteam/qmui/arch/QMUIFragment$5;
.super Ljava/lang/Object;
.source "QMUIFragment.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/SwipeBackLayout$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragment;->newSwipeBackLayout()Lcom/qmuiteam/qmui/arch/SwipeBackLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;)V
    .locals 0

    .line 517
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$5;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDragDirection(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;FFFFF)I
    .locals 10

    .line 521
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$5;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$300(Lcom/qmuiteam/qmui/arch/QMUIFragment;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    return v1

    .line 526
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$5;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->findFragmentContainerProvider()Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;

    move-result-object v0

    if-nez v0, :cond_1

    return v1

    .line 531
    :cond_1
    invoke-interface {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentContainerProvider;->getContainerFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 532
    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$5;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v3}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getParentFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v3

    if-eq v0, v3, :cond_2

    goto :goto_2

    .line 537
    :cond_2
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getPrimaryNavigationFragment()Landroidx/fragment/app/Fragment;

    move-result-object v3

    if-eqz v3, :cond_3

    return v1

    .line 542
    :cond_3
    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$5;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v3}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getView()Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_4

    return v1

    .line 548
    :cond_4
    invoke-virtual {v3}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    :goto_0
    if-eqz v3, :cond_7

    .line 550
    instance-of v4, v3, Landroidx/viewpager/widget/ViewPager;

    if-nez v4, :cond_6

    instance-of v4, v3, Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v4, :cond_5

    goto :goto_1

    .line 553
    :cond_5
    invoke-interface {v3}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    goto :goto_0

    :cond_6
    :goto_1
    return v1

    .line 557
    :cond_7
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    if-gt v0, v2, :cond_8

    .line 558
    invoke-static {}, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->getInstance()Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->canSwipeBack()Z

    move-result v0

    if-nez v0, :cond_8

    return v1

    .line 562
    :cond_8
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$5;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    invoke-virtual/range {v2 .. v9}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getDragDirection(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;FFFFF)I

    move-result p1

    return p1

    :cond_9
    :goto_2
    return v1
.end method
