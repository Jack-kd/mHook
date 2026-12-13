.class Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;
.super Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;
.source "MarginChangeListener.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private mBottomMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

.field private mLeftMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

.field private final mParams:Landroid/view/ViewGroup$MarginLayoutParams;

.field private mRightMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

.field private mTopMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 36
    invoke-direct {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;-><init>(Landroid/view/View;)V

    .line 37
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup$MarginLayoutParams;

    iput-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mParams:Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz p1, :cond_0

    return-void

    .line 39
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "View does not have layout params yet."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private currentBottomMargin()I
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mParams:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    return v0
.end method

.method private currentLeftMargin()I
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mParams:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    return v0
.end method

.method private currentRightMargin()I
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mParams:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    return v0
.end method

.method private currentTopMargin()I
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mParams:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    return v0
.end method


# virtual methods
.method public bottomMargin(I)V
    .locals 2

    .line 76
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentBottomMargin()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mBottomMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public bottomMarginBy(I)V
    .locals 3

    .line 80
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentBottomMargin()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentLeftMargin()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mBottomMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public horizontalMargin(I)V
    .locals 0

    .line 92
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->leftMargin(I)V

    .line 93
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->rightMargin(I)V

    return-void
.end method

.method public horizontalMarginBy(I)V
    .locals 0

    .line 97
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->leftMarginBy(I)V

    .line 98
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->rightMarginBy(I)V

    return-void
.end method

.method public leftMargin(I)V
    .locals 2

    .line 60
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentLeftMargin()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mLeftMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public leftMarginBy(I)V
    .locals 3

    .line 64
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentLeftMargin()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentLeftMargin()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mLeftMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public margin(I)V
    .locals 0

    .line 112
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->leftMargin(I)V

    .line 113
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->topMargin(I)V

    .line 114
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->bottomMargin(I)V

    .line 115
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->rightMargin(I)V

    return-void
.end method

.method public marginBy(I)V
    .locals 0

    .line 119
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->leftMarginBy(I)V

    .line 120
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->topMarginBy(I)V

    .line 121
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->bottomMarginBy(I)V

    .line 122
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->rightMarginBy(I)V

    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 127
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 128
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 129
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mLeftMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v0, :cond_0

    .line 130
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mParams:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v0, v0

    iget-object v2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mLeftMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v2, v2, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v2, v2

    invoke-virtual {p0, v0, v2, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->calculateAnimatedValue(FFF)F

    move-result v0

    float-to-int v0, v0

    iput v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 132
    :cond_0
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mTopMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v0, :cond_1

    .line 133
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mParams:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v0, v0

    iget-object v2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mTopMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v2, v2, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v2, v2

    invoke-virtual {p0, v0, v2, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->calculateAnimatedValue(FFF)F

    move-result v0

    float-to-int v0, v0

    iput v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    .line 135
    :cond_1
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mRightMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v0, :cond_2

    .line 136
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mParams:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v0, v0

    iget-object v2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mRightMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v2, v2, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v2, v2

    invoke-virtual {p0, v0, v2, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->calculateAnimatedValue(FFF)F

    move-result v0

    float-to-int v0, v0

    iput v0, v1, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 138
    :cond_2
    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mBottomMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v0, :cond_3

    .line 139
    iget-object v1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mParams:Landroid/view/ViewGroup$MarginLayoutParams;

    iget v0, v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v0, v0

    iget-object v2, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mBottomMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v2, v2, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v2, v2

    invoke-virtual {p0, v0, v2, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->calculateAnimatedValue(FFF)F

    move-result p1

    float-to-int p1, p1

    iput p1, v1, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 141
    :cond_3
    iget-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    :cond_4
    return-void
.end method

.method public rightMargin(I)V
    .locals 2

    .line 84
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentRightMargin()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mRightMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public rightMarginBy(I)V
    .locals 3

    .line 88
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentRightMargin()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentLeftMargin()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mRightMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public topMargin(I)V
    .locals 2

    .line 68
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentTopMargin()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mTopMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public topMarginBy(I)V
    .locals 3

    .line 72
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentTopMargin()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->currentLeftMargin()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->mTopMargin:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public verticalMargin(I)V
    .locals 0

    .line 102
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->topMargin(I)V

    .line 103
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->bottomMargin(I)V

    return-void
.end method

.method public verticalMarginBy(I)V
    .locals 0

    .line 107
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->topMarginBy(I)V

    .line 108
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/MarginChangeListener;->bottomMarginBy(I)V

    return-void
.end method
