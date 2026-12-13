.class Lcom/qmuiteam/qmui/arch/QMUIFragment$4;
.super Ljava/lang/Object;
.source "QMUIFragment.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/Utils$OpHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragment;->startFragmentAndDestroyCurrent(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

.field final synthetic val$fragment:Lcom/qmuiteam/qmui/arch/QMUIFragment;

.field final synthetic val$transitionConfig:Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

.field final synthetic val$useNewTransitionConfigWhenPop:Z


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;ZLcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;Lcom/qmuiteam/qmui/arch/QMUIFragment;)V
    .locals 0

    .line 355
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    iput-boolean p2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;->val$useNewTransitionConfigWhenPop:Z

    iput-object p3, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;->val$transitionConfig:Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    iput-object p4, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;->val$fragment:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handle(Ljava/lang/Object;)Z
    .locals 5

    .line 360
    :try_start_0
    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/Utils;->getOpCmdField(Ljava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    .line 361
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 362
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 364
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;->val$useNewTransitionConfigWhenPop:Z

    if-eqz v0, :cond_0

    .line 365
    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/Utils;->getOpPopEnterAnimField(Ljava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 366
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 367
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;->val$transitionConfig:Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    iget v2, v2, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popenter:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 369
    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/Utils;->getOpPopExitAnimField(Ljava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 370
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 371
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;->val$transitionConfig:Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;

    iget v2, v2, Lcom/qmuiteam/qmui/arch/QMUIFragment$TransitionConfig;->popout:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 374
    :cond_0
    invoke-static {p1}, Lcom/qmuiteam/qmui/arch/Utils;->getOpFragmentField(Ljava/lang/Object;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 375
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 376
    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 377
    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;->val$fragment:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0, p1, v3}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 378
    const-class p1, Landroidx/fragment/app/Fragment;

    const-string v0, "mBackStackNesting"

    invoke-virtual {p1, v0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    .line 379
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 380
    invoke-virtual {p1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 381
    iget-object v3, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;->val$fragment:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    add-int/lit8 v0, v0, -0x1

    .line 382
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v1

    :catchall_0
    move-exception p1

    .line 386
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public needReNameTag()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public newTagName()Ljava/lang/String;
    .locals 1

    .line 398
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$4;->val$fragment:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
