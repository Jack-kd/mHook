.class Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;
.super Ljava/lang/Object;
.source "QMUIFragment.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/Utils$OpHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->onSwipeBackBegin(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

.field final synthetic val$container:Landroidx/fragment/app/FragmentContainerView;

.field final synthetic val$dragDirection:I

.field final synthetic val$moveEdge:I


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;Landroidx/fragment/app/FragmentContainerView;II)V
    .locals 0

    .line 686
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    iput-object p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->val$container:Landroidx/fragment/app/FragmentContainerView;

    iput p3, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->val$moveEdge:I

    iput p4, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->val$dragDirection:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handle(Ljava/lang/Object;)Z
    .locals 6

    .line 689
    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/Utils;->getOpCmdField(Ljava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x1

    .line 694
    :try_start_0
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 695
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, v3, :cond_2

    .line 697
    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/Utils;->getOpPopEnterAnimField(Ljava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 699
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 700
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, p1, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 704
    :cond_1
    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/Utils;->getOpFragmentField(Ljava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 706
    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 707
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    .line 708
    instance-of v0, p1, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    if-eqz v0, :cond_2

    .line 709
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    check-cast p1, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->access$802(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;Lcom/qmuiteam/qmui/arch/QMUIFragment;)Lcom/qmuiteam/qmui/arch/QMUIFragment;

    .line 710
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->access$800(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;)Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$902(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)Z

    .line 711
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->access$800(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;)Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-result-object p1

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    iget-object v0, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->val$container:Landroidx/fragment/app/FragmentContainerView;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v2, v3}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p1

    .line 712
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->access$800(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;)Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$902(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)Z

    if-eqz p1, :cond_2

    .line 714
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->val$container:Landroidx/fragment/app/FragmentContainerView;

    invoke-static {v0, v2, p1, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->access$1000(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;Landroid/view/ViewGroup;Landroid/view/View;I)V

    .line 715
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->access$800(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;)Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-result-object v2

    invoke-static {v0, v2, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->access$1100(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;Landroidx/fragment/app/Fragment;Landroid/view/View;)V

    .line 716
    iget v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->val$moveEdge:I

    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    iget-object v2, v2, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    .line 717
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget v4, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->val$dragDirection:I

    iget v5, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$2;->val$moveEdge:I

    invoke-virtual {v2, v3, v4, v5}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->backViewInitOffset(Landroid/content/Context;II)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 716
    invoke-static {p1, v0, v2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->offsetInSwipeBack(Landroid/view/View;II)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 723
    invoke-virtual {p1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_2
    :goto_0
    return v1
.end method

.method public needReNameTag()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public newTagName()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
