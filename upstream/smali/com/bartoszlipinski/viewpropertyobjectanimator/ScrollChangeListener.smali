.class Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;
.super Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;
.source "ScrollChangeListener.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private mScrollX:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

.field private mScrollY:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;-><init>(Landroid/view/View;)V

    return-void
.end method

.method private currentScrollX()I
    .locals 1

    .line 35
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getScrollX()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private currentScrollY()I
    .locals 1

    .line 39
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 60
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 61
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 62
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->currentScrollX()I

    move-result v0

    .line 63
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->currentScrollY()I

    move-result v1

    .line 64
    iget-object v2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->mScrollX:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v2, :cond_0

    .line 65
    iget v0, v2, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v0, v0

    iget-object v2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->mScrollX:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v2, v2, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v2, v2

    invoke-virtual {p0, v0, v2, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->calculateAnimatedValue(FFF)F

    move-result v0

    float-to-int v0, v0

    .line 67
    :cond_0
    iget-object v2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->mScrollY:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v2, :cond_1

    .line 68
    iget v1, v2, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->mScrollY:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v2, v2, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v2, v2

    invoke-virtual {p0, v1, v2, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->calculateAnimatedValue(FFF)F

    move-result p1

    float-to-int v1, p1

    .line 70
    :cond_1
    iget-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1, v0, v1}, Landroid/view/View;->scrollTo(II)V

    :cond_2
    return-void
.end method

.method public scrollX(I)V
    .locals 2

    .line 43
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->currentScrollX()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->mScrollX:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public scrollXBy(I)V
    .locals 3

    .line 47
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->currentScrollX()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->currentScrollX()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->mScrollX:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public scrollY(I)V
    .locals 2

    .line 51
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->currentScrollY()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->mScrollY:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public scrollYBy(I)V
    .locals 3

    .line 55
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->currentScrollY()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->currentScrollY()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ScrollChangeListener;->mScrollY:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method
