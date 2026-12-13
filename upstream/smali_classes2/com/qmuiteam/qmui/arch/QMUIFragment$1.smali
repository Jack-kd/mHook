.class Lcom/qmuiteam/qmui/arch/QMUIFragment$1;
.super Ljava/lang/Object;
.source "QMUIFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragment;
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

    .line 135
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$1;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$1;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->isResumed()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$1;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$000(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 139
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$1;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$000(Lcom/qmuiteam/qmui/arch/QMUIFragment;)Ljava/util/ArrayList;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 141
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Runnable;

    .line 142
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 145
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$1;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$002(Lcom/qmuiteam/qmui/arch/QMUIFragment;Ljava/util/ArrayList;)Ljava/util/ArrayList;

    :cond_1
    return-void
.end method
