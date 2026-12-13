.class public Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;
.super Ljava/lang/Object;
.source "RxStackScrollDelegateImpl.java"

# interfaces
.implements Lcom/tamsiree/rxui/view/cardstack/tools/RxScrollDelegate;


# instance fields
.field private mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

.field private mScrollX:I

.field private mScrollY:I


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    return-void
.end method

.method private static clamp(III)I
    .locals 1

    if-ge p1, p2, :cond_2

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    add-int v0, p1, p0

    if-le v0, p2, :cond_1

    sub-int/2addr p2, p1

    return p2

    :cond_1
    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private updateChildPos()V
    .locals 5

    const/4 v0, 0x0

    move v1, v0

    .line 33
    :goto_0
    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 34
    iget-object v2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v2, v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 35
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v3

    iget v4, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mScrollY:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v4, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getY()F

    move-result v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_0

    .line 36
    iget-object v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v3, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getY()F

    move-result v3

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_1

    .line 37
    :cond_0
    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v3

    iget v4, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mScrollY:I

    sub-int/2addr v3, v4

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v4

    if-le v3, v4, :cond_1

    const/4 v3, 0x0

    .line 38
    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_1

    .line 40
    :cond_1
    iget v3, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mScrollY:I

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationY(F)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public getViewScrollX()I
    .locals 1

    .line 66
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mScrollX:I

    return v0
.end method

.method public getViewScrollY()I
    .locals 1

    .line 56
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mScrollY:I

    return v0
.end method

.method public scrollViewTo(II)V
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getWidth()I

    move-result v1

    invoke-static {p1, v0, v1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->clamp(III)I

    move-result p1

    .line 48
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getShowHeight()I

    move-result v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mRxCardStackView:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->getTotalLength()I

    move-result v1

    invoke-static {p2, v0, v1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->clamp(III)I

    move-result p2

    .line 49
    iput p2, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mScrollY:I

    .line 50
    iput p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mScrollX:I

    .line 51
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->updateChildPos()V

    return-void
.end method

.method public setViewScrollX(I)V
    .locals 1

    .line 71
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mScrollY:I

    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->scrollViewTo(II)V

    return-void
.end method

.method public setViewScrollY(I)V
    .locals 1

    .line 61
    iget v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->mScrollX:I

    invoke-virtual {p0, v0, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxStackScrollDelegateImpl;->scrollViewTo(II)V

    return-void
.end method
