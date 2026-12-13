.class Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;
.super Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;
.source "DimensionChangeListener.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private mHeight:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

.field private final mParams:Landroid/view/ViewGroup$LayoutParams;

.field private mWidth:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 34
    invoke-direct {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;-><init>(Landroid/view/View;)V

    .line 35
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mParams:Landroid/view/ViewGroup$LayoutParams;

    if-eqz p1, :cond_0

    return-void

    .line 37
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "View does not have layout params yet."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private currentHeight()I
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mParams:Landroid/view/ViewGroup$LayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mParams:Landroid/view/ViewGroup$LayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private currentWidth()I
    .locals 1

    .line 42
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mParams:Landroid/view/ViewGroup$LayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mParams:Landroid/view/ViewGroup$LayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    return v0

    :cond_0
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public height(I)V
    .locals 2

    .line 58
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->currentHeight()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mHeight:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public heightBy(I)V
    .locals 3

    .line 62
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->currentHeight()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->currentHeight()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mHeight:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 77
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 78
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 79
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mWidth:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v0, :cond_0

    .line 80
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mParams:Landroid/view/ViewGroup$LayoutParams;

    iget v0, v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v0, v0

    iget-object v2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mWidth:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v2, v2, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v2, v2

    invoke-virtual {p0, v0, v2, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->calculateAnimatedValue(FFF)F

    move-result v0

    float-to-int v0, v0

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mHeight:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v0, :cond_1

    .line 83
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mParams:Landroid/view/ViewGroup$LayoutParams;

    iget v0, v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v0, v0

    iget-object v2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mHeight:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v2, v2, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v2, v2

    invoke-virtual {p0, v0, v2, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->calculateAnimatedValue(FFF)F

    move-result p1

    float-to-int p1, p1

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 85
    :cond_1
    iget-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    :cond_2
    return-void
.end method

.method public size(I)V
    .locals 0

    .line 66
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->width(I)V

    .line 67
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->height(I)V

    return-void
.end method

.method public sizeBy(I)V
    .locals 0

    .line 71
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->widthBy(I)V

    .line 72
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->heightBy(I)V

    return-void
.end method

.method public width(I)V
    .locals 2

    .line 50
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->currentWidth()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mWidth:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public widthBy(I)V
    .locals 3

    .line 54
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->currentWidth()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->currentWidth()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/DimensionChangeListener;->mWidth:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method
