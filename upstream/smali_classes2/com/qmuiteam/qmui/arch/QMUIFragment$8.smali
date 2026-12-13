.class Lcom/qmuiteam/qmui/arch/QMUIFragment$8;
.super Ljava/lang/Object;
.source "QMUIFragment.java"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragment;->onCreateAnimation(IZI)Landroid/view/animation/Animation;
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

    .line 1057
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$8;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    .line 1065
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$8;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-static {v0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->access$1300(Lcom/qmuiteam/qmui/arch/QMUIFragment;Landroid/view/animation/Animation;)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 1

    .line 1060
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragment$8;->this$0:Lcom/qmuiteam/qmui/arch/QMUIFragment;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragment;->onEnterAnimationStart(Landroid/view/animation/Animation;)V

    return-void
.end method
