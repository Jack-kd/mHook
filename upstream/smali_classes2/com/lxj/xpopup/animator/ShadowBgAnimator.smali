.class public Lcom/lxj/xpopup/animator/ShadowBgAnimator;
.super Lcom/lxj/xpopup/animator/PopupAnimator;
.source "ShadowBgAnimator.java"


# instance fields
.field public argbEvaluator:Landroid/animation/ArgbEvaluator;

.field public isZeroDuration:Z

.field public startColor:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Lcom/lxj/xpopup/animator/PopupAnimator;-><init>()V

    .line 17
    new-instance v0, Landroid/animation/ArgbEvaluator;

    invoke-direct {v0}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    const/4 v0, 0x0

    .line 18
    iput v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I

    .line 19
    iput-boolean v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->isZeroDuration:Z

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/animator/PopupAnimator;-><init>(Landroid/view/View;)V

    .line 17
    new-instance p1, Landroid/animation/ArgbEvaluator;

    invoke-direct {p1}, Landroid/animation/ArgbEvaluator;-><init>()V

    iput-object p1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    const/4 p1, 0x0

    .line 18
    iput p1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I

    .line 19
    iput-boolean p1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->isZeroDuration:Z

    return-void
.end method


# virtual methods
.method public animateDismiss()V
    .locals 3

    .line 44
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getShadowBgColor()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 45
    new-instance v1, Lcom/lxj/xpopup/animator/ShadowBgAnimator$2;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/animator/ShadowBgAnimator$2;-><init>(Lcom/lxj/xpopup/animator/ShadowBgAnimator;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 51
    new-instance v1, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;

    invoke-direct {v1}, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 52
    iget-boolean v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->isZeroDuration:Z

    if-eqz v1, :cond_0

    const-wide/16 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v1

    int-to-long v1, v1

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public animateShow()V
    .locals 3

    .line 31
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    iget v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getShadowBgColor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 32
    new-instance v1, Lcom/lxj/xpopup/animator/ShadowBgAnimator$1;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/animator/ShadowBgAnimator$1;-><init>(Lcom/lxj/xpopup/animator/ShadowBgAnimator;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 38
    new-instance v1, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;

    invoke-direct {v1}, Landroidx/interpolator/view/animation/FastOutSlowInInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 39
    iget-boolean v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->isZeroDuration:Z

    if-eqz v1, :cond_0

    const-wide/16 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getAnimationDuration()I

    move-result v1

    int-to-long v1, v1

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public calculateBgColor(F)I
    .locals 3

    .line 56
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->argbEvaluator:Landroid/animation/ArgbEvaluator;

    iget v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {}, Lcom/lxj/xpopup/XPopup;->getShadowBgColor()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/animation/ArgbEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    return p1
.end method

.method public initAnimator()V
    .locals 2

    .line 26
    iget-object v0, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->targetView:Landroid/view/View;

    iget v1, p0, Lcom/lxj/xpopup/animator/ShadowBgAnimator;->startColor:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method
