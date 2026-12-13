.class public abstract Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;
.super Ljava/lang/Object;
.source "RxAdapterAnimator.java"


# static fields
.field public static final ANIMATION_DURATION:I = 0x190


# instance fields
.field protected mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

.field protected mSet:Landroid/animation/AnimatorSet;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    return-void
.end method

.method private onItemCollapse(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V
    .locals 2

    .line 93
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->itemCollapseAnimatorSet(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V

    .line 94
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mSet:Landroid/animation/AnimatorSet;

    new-instance v1, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$2;

    invoke-direct {v1, p0, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$2;-><init>(Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 117
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mSet:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method private onItemExpand(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
    .locals 2

    .line 51
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getSelectPosition()I

    move-result v0

    .line 52
    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v1, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getViewHolder(I)Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 54
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->onItemExpand(Z)V

    .line 56
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v1, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setSelectPosition(I)V

    .line 57
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->itemExpandAnimatorSet(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V

    .line 58
    iget-object p2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mSet:Landroid/animation/AnimatorSet;

    new-instance v1, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;

    invoke-direct {v1, p0, v0, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator$1;-><init>(Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V

    invoke-virtual {p2, v1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 89
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mSet:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method


# virtual methods
.method protected getCollapseStartTop(I)I
    .locals 4

    .line 121
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getOverlapGapsCollapse()I

    move-result v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    .line 122
    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getNumBottomShow()I

    move-result v1

    sub-int/2addr v1, p1

    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getNumBottomShow()I

    move-result p1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getSelectPosition()I

    move-result v3

    sub-int/2addr v2, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getNumBottomShow()I

    move-result v3

    if-le v2, v3, :cond_0

    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    .line 123
    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getNumBottomShow()I

    move-result v2

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    .line 124
    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getSelectPosition()I

    move-result v3

    sub-int/2addr v2, v3

    add-int/lit8 v2, v2, -0x1

    :goto_0
    sub-int/2addr p1, v2

    sub-int/2addr v1, p1

    mul-int/2addr v0, v1

    return v0
.end method

.method public getDuration()I
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getDuration()I

    move-result v0

    return v0
.end method

.method protected initAnimatorSet()V
    .locals 3

    .line 26
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mSet:Landroid/animation/AnimatorSet;

    .line 27
    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 28
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mSet:Landroid/animation/AnimatorSet;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->getDuration()I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    return-void
.end method

.method public itemClick(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mSet:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 35
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->initAnimatorSet()V

    .line 36
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getSelectPosition()I

    move-result v0

    if-ne v0, p2, :cond_1

    .line 37
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->onItemCollapse(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V

    goto :goto_0

    .line 39
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->onItemExpand(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V

    .line 41
    :goto_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    .line 42
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;->mSet:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->end()V

    :cond_2
    :goto_1
    return-void
.end method

.method protected abstract itemCollapseAnimatorSet(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V
.end method

.method protected abstract itemExpandAnimatorSet(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
.end method
