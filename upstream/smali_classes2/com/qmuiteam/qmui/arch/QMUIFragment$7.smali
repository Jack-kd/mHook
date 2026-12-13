.class Lcom/qmuiteam/qmui/arch/QMUIFragment$7;
.super Ljava/lang/Object;
.source "QMUIFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragment;->popBackStackAfterResume()V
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

    .line 1002
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$7;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1005
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$7;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isResumed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1006
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$7;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->popBackStack()V

    return-void

    .line 1008
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$7;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    new-instance v1, Lcom/qmuiteam/qmui/arch/QMUIFragment$7$1;

    invoke-direct {v1, p0}, Lcom/qmuiteam/qmui/arch/QMUIFragment$7$1;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragment$7;)V

    invoke-virtual {v0, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->runAfterResumed(Ljava/lang/Runnable;)V

    return-void
.end method
