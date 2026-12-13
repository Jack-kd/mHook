.class Lcom/qmuiteam/qmui/arch/QMUIFragment$2;
.super Landroidx/activity/OnBackPressedCallback;
.source "QMUIFragment.java"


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
.method constructor <init>(Lcom/qmuiteam/qmui/arch/QMUIFragment;Z)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$2;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-direct {p0, p2}, Landroidx/activity/OnBackPressedCallback;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public handleOnBackPressed()V
    .locals 1

    .line 156
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$2;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onBackPressed()V

    return-void
.end method
