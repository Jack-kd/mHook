.class Lcom/qmuiteam/qmui/arch/QMUIFragment$6$3;
.super Ljava/lang/Object;
.source "QMUIFragment.java"

# interfaces
.implements Landroidx/arch/core/util/Function;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->handleSwipeBackCancelOrFinished(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroidx/arch/core/util/Function<",
        "Landroid/view/View;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;)V
    .locals 0

    .line 831
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$3;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 831
    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$3;->apply(Landroid/view/View;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method public apply(Landroid/view/View;)Ljava/lang/Void;
    .locals 6

    .line 834
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$3;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->access$800(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;)Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 837
    :cond_0
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 838
    check-cast p1, Landroid/view/ViewGroup;

    .line 839
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$3;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->access$800(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;)Lcom/qmuiteam/qmui/arch/QMUIFragment;

    move-result-object v0

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 840
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getFragments()Ljava/util/List;

    move-result-object v0

    .line 843
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/Fragment;

    .line 844
    instance-of v4, v3, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    if-eqz v4, :cond_1

    .line 845
    check-cast v3, Lcom/qmuiteam/qmui/arch/QMUIFragment;

    .line 846
    const-class v4, Landroidx/fragment/app/Fragment;

    const-string v5, "mContainerId"

    invoke-virtual {v4, v5}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v4

    const/4 v5, 0x1

    .line 847
    invoke-virtual {v4, v5}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 848
    invoke-virtual {v4, v3}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v3

    if-eqz v3, :cond_1

    if-eq v2, v3, :cond_1

    .line 851
    invoke-virtual {p1, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 852
    iget-object v4, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$6$3;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$6;

    invoke-static {v4, v2, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment$6;->access$1200(Lcom/qmuiteam/qmui/arch/QMUIFragment$6;Landroid/view/ViewGroup;Landroidx/arch/core/util/Function;)V
    :try_end_0
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    move v2, v3

    goto :goto_0

    :catch_0
    move-exception p1

    .line 859
    invoke-virtual {p1}, Ljava/lang/NoSuchFieldException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception p1

    .line 857
    invoke-virtual {p1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    :cond_2
    :goto_1
    return-object v1
.end method
