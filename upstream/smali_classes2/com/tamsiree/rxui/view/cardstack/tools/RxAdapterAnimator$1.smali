.class Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;
.super Landroid/animation/AnimatorListenerAdapter;
.source "RxAdapterAnimator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->onItemExpand(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;

.field final synthetic val$preSelectViewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

.field final synthetic val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;->this$0:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;->val$preSelectViewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    iput-object p3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;->val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 2

    .line 82
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationCancel(Landroid/animation/Animator;)V

    .line 83
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;->val$preSelectViewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    const/4 v0, 0x2

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    .line 84
    invoke-virtual {p1, v0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onAnimationStateChange(IZ)V

    .line 86
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;->val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onAnimationStateChange(IZ)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    .line 72
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationEnd(Landroid/animation/Animator;)V

    .line 73
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;->val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onItemExpand(Z)V

    .line 74
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;->val$preSelectViewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    if-eqz p1, :cond_0

    const/4 v1, 0x0

    .line 75
    invoke-virtual {p1, v0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onAnimationStateChange(IZ)V

    .line 77
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;->val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    invoke-virtual {p1, v0, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onAnimationStateChange(IZ)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 2

    .line 62
    invoke-super {p0, p1}, Landroid/animation/AnimatorListenerAdapter;->onAnimationStart(Landroid/animation/Animator;)V

    .line 63
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;->this$0:Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setScrollEnable(Z)V

    .line 64
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;->val$preSelectViewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    if-eqz p1, :cond_0

    .line 65
    invoke-virtual {p1, v0, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onAnimationStateChange(IZ)V

    .line 67
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;->val$viewHolder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onAnimationStateChange(IZ)V

    return-void
.end method
