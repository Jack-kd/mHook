.class Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$2;
.super Landroid/animation/AnimatorListenerAdapter;
.source "RxAdapterAnimator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->onItemCollapse(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;

.field final synthetic val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V
    .locals 0

    .line 94
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$2;->this$0:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$2;->val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 2

    .line 113
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    .line 114
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$2;->val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onAnimationStateChange(IZ)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 106
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 107
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$2;->this$0:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setSelectPosition(I)V

    .line 108
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$2;->val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onAnimationStateChange(IZ)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 2

    .line 98
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    .line 99
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$2;->val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onItemExpand(Z)V

    .line 100
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$2;->this$0:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setScrollEnable(Z)V

    .line 101
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$2;->val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    invoke-virtual {p1, v0, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onAnimationStateChange(IZ)V

    return-void
.end method
