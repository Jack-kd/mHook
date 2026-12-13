.class public Lcom/tamsiree/rxui/view/heart/RxHeartLayout;
.super Landroid/widget/RelativeLayout;
.source "RxHeartLayout.java"


# instance fields
.field private mAnimator:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 35
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 36
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->init(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 41
    invoke-direct {p0, p2, p1}, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->init(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 46
    invoke-direct {p0, p2, p3}, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->init(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private init(Landroid/util/AttributeSet;I)V
    .locals 3

    .line 51
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->RxHeartLayout:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 54
    new-instance p2, Lcom/tamsiree/rxui/animation/RxPathAnimator;

    invoke-static {p1}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->fromTypeArray(Landroid/content/res/TypedArray;)Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    move-result-object v0

    invoke-direct {p2, v0}, Lcom/tamsiree/rxui/animation/RxPathAnimator;-><init>(Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;)V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->mAnimator:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;

    .line 56
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public addHeart(I)V
    .locals 2

    .line 77
    new-instance v0, Lcom/tamsiree/rxui/view/heart/RxHeartView;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/tamsiree/rxui/view/heart/RxHeartView;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/heart/RxHeartView;->setColor(I)V

    .line 79
    iget-object p1, p0, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->mAnimator:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;

    invoke-virtual {p1, v0, p0}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->start(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public addHeart(III)V
    .locals 2

    .line 83
    new-instance v0, Lcom/tamsiree/rxui/view/heart/RxHeartView;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/tamsiree/rxui/view/heart/RxHeartView;-><init>(Landroid/content/Context;)V

    .line 84
    invoke-virtual {v0, p1, p2, p3}, Lcom/tamsiree/rxui/view/heart/RxHeartView;->setColorAndDrawables(III)V

    .line 85
    iget-object p1, p0, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->mAnimator:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;

    invoke-virtual {p1, v0, p0}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->start(Landroid/view/View;Landroid/view/ViewGroup;)V

    return-void
.end method

.method public clearAnimation()V
    .locals 2

    const/4 v0, 0x0

    .line 70
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 71
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->clearAnimation()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 73
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->removeAllViews()V

    return-void
.end method

.method public getAnimator()Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->mAnimator:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;

    return-object v0
.end method

.method public setAnimator(Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;)V
    .locals 0

    .line 64
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->clearAnimation()V

    .line 65
    iput-object p1, p0, Lcom/tamsiree/rxui/view/heart/RxHeartLayout;->mAnimator:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;

    return-void
.end method
