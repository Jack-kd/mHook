.class public Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;
.super Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;
.source "RxAdapterUpDownAnimator.java"


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V
    .locals 0

    .line 16
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterAnimator;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V

    return-void
.end method


# virtual methods
.method protected itemCollapseAnimatorSet(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V
    .locals 9

    .line 50
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getPaddingTop()I

    move-result p1

    const/4 v0, 0x0

    move v1, v0

    .line 51
    :goto_0
    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 52
    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v2, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 53
    invoke-virtual {v2}, Landroid/view/View;->clearAnimation()V

    .line 55
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;

    .line 56
    iget v4, v3, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;->topMargin:I

    add-int/2addr p1, v4

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-eqz v1, :cond_0

    .line 58
    iget-object v6, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v6}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getOverlapGaps()I

    move-result v6

    mul-int/2addr v6, v5

    sub-int/2addr p1, v6

    .line 59
    sget-object v6, Landroid/view/View;->Y:Landroid/util/Property;

    invoke-virtual {v2}, Landroid/view/View;->getY()F

    move-result v7

    int-to-float v8, p1

    new-array v5, v5, [F

    aput v7, v5, v0

    aput v8, v5, v4

    invoke-static {v2, v6, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 60
    iget-object v4, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mSet:Landroid/animation/AnimatorSet;

    invoke-virtual {v4, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_1

    .line 62
    :cond_0
    sget-object v6, Landroid/view/View;->Y:Landroid/util/Property;

    invoke-virtual {v2}, Landroid/view/View;->getY()F

    move-result v7

    int-to-float v8, p1

    new-array v5, v5, [F

    aput v7, v5, v0

    aput v8, v5, v4

    invoke-static {v2, v6, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 63
    iget-object v4, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mSet:Landroid/animation/AnimatorSet;

    invoke-virtual {v4, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    .line 65
    :goto_1
    iget v2, v3, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$LayoutParams;->mHeaderHeight:I

    add-int/2addr p1, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected itemExpandAnimatorSet(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
    .locals 8

    .line 21
    iget-object p1, p1, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->itemView:Landroid/view/View;

    .line 22
    invoke-virtual {p1}, Landroid/view/View;->clearAnimation()V

    .line 23
    sget-object p2, Landroid/view/View;->Y:Landroid/util/Property;

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getScrollY()I

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    int-to-float v1, v1

    const/4 v2, 0x2

    new-array v3, v2, [F

    const/4 v4, 0x0

    aput v0, v3, v4

    const/4 v0, 0x1

    aput v1, v3, v0

    invoke-static {p1, p2, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 24
    iget-object p2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mSet:Landroid/animation/AnimatorSet;

    invoke-virtual {p2, p1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move p1, v4

    move p2, p1

    .line 26
    :goto_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v1

    if-ge p1, v1, :cond_3

    .line 28
    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getSelectPosition()I

    move-result v1

    if-ne p1, v1, :cond_0

    goto/16 :goto_1

    .line 31
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v1, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 32
    invoke-virtual {v1}, Landroid/view/View;->clearAnimation()V

    .line 33
    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getSelectPosition()I

    move-result v3

    if-le p1, v3, :cond_1

    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getNumBottomShow()I

    move-result v3

    if-ge p2, v3, :cond_1

    .line 34
    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getShowHeight()I

    move-result v3

    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->getCollapseStartTop(I)I

    move-result v5

    sub-int/2addr v3, v5

    iget-object v5, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v5}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getScrollY()I

    move-result v5

    add-int/2addr v3, v5

    .line 35
    sget-object v5, Landroid/view/View;->Y:Landroid/util/Property;

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v6

    int-to-float v3, v3

    new-array v7, v2, [F

    aput v6, v7, v4

    aput v3, v7, v0

    invoke-static {v1, v5, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 36
    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mSet:Landroid/animation/AnimatorSet;

    invoke-virtual {v3, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    add-int/lit8 p2, p2, 0x1

    goto :goto_1

    .line 38
    :cond_1
    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getSelectPosition()I

    move-result v3

    if-ge p1, v3, :cond_2

    .line 39
    sget-object v3, Landroid/view/View;->Y:Landroid/util/Property;

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v5

    iget-object v6, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v6}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getScrollY()I

    move-result v6

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v7

    sub-int/2addr v6, v7

    int-to-float v6, v6

    new-array v7, v2, [F

    aput v5, v7, v4

    aput v6, v7, v0

    invoke-static {v1, v3, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 40
    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mSet:Landroid/animation/AnimatorSet;

    invoke-virtual {v3, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_1

    .line 42
    :cond_2
    sget-object v3, Landroid/view/View;->Y:Landroid/util/Property;

    invoke-virtual {v1}, Landroid/view/View;->getY()F

    move-result v5

    iget-object v6, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v6}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getShowHeight()I

    move-result v6

    iget-object v7, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v7}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getScrollY()I

    move-result v7

    add-int/2addr v6, v7

    int-to-float v6, v6

    new-array v7, v2, [F

    aput v5, v7, v4

    aput v6, v7, v0

    invoke-static {v1, v3, v7}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 43
    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterUpDownAnimator;->mSet:Landroid/animation/AnimatorSet;

    invoke-virtual {v3, v1}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_0

    :cond_3
    return-void
.end method
