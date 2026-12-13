.class Lcom/qmuiteam/qmui/arch/QMUIFragment$7$1;
.super Ljava/lang/Object;
.source "QMUIFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragment$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$7;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/arch/QMUIFragment$7;)V
    .locals 0

    .line 1008
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$7$1;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 1011
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$7$1;->this$1:Lcom/qmuiteam/qmui/arch/QMUIFragment$7;

    iget-object v0, v0, Lcom/qmuiteam/qmui/arch/QMUIFragment$7;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->popBackStack()V

    return-void
.end method
