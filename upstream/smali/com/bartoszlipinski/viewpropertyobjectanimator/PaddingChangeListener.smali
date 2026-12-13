.class Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;
.super Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;
.source "PaddingChangeListener.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# instance fields
.field private mBottomPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

.field private mLeftPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

.field private mRightPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

.field private mTopPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;-><init>(Landroid/view/View;)V

    return-void
.end method

.method private currentBottomPadding()I
    .locals 1

    .line 49
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private currentLeftPadding()I
    .locals 1

    .line 37
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private currentRightPadding()I
    .locals 1

    .line 45
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingRight()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private currentTopPadding()I
    .locals 1

    .line 41
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public bottomPadding(I)V
    .locals 2

    .line 69
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentBottomPadding()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mBottomPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public bottomPaddingBy(I)V
    .locals 3

    .line 73
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentBottomPadding()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentBottomPadding()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mBottomPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public horizontalPadding(I)V
    .locals 0

    .line 85
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->leftPadding(I)V

    .line 86
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->rightPadding(I)V

    return-void
.end method

.method public horizontalPaddingBy(I)V
    .locals 0

    .line 90
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->leftPaddingBy(I)V

    .line 91
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->rightPaddingBy(I)V

    return-void
.end method

.method public leftPadding(I)V
    .locals 2

    .line 53
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentLeftPadding()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mLeftPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public leftPaddingBy(I)V
    .locals 3

    .line 57
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentLeftPadding()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentLeftPadding()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mLeftPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 5

    .line 120
    invoke-virtual {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->hasView()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 121
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p1

    .line 122
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentLeftPadding()I

    move-result v0

    .line 123
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentTopPadding()I

    move-result v1

    .line 124
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentRightPadding()I

    move-result v2

    .line 125
    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentBottomPadding()I

    move-result v3

    .line 127
    iget-object v4, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mLeftPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v4, :cond_0

    .line 128
    iget v0, v4, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v0, v0

    iget-object v4, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mLeftPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v4, v4, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v4, v4

    invoke-virtual {p0, v0, v4, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->calculateAnimatedValue(FFF)F

    move-result v0

    float-to-int v0, v0

    .line 130
    :cond_0
    iget-object v4, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mTopPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v4, :cond_1

    .line 131
    iget v1, v4, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v1, v1

    iget-object v4, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mTopPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v4, v4, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v4, v4

    invoke-virtual {p0, v1, v4, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->calculateAnimatedValue(FFF)F

    move-result v1

    float-to-int v1, v1

    .line 133
    :cond_1
    iget-object v4, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mRightPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v4, :cond_2

    .line 134
    iget v2, v4, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v2, v2

    iget-object v4, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mRightPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v4, v4, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v4, v4

    invoke-virtual {p0, v2, v4, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->calculateAnimatedValue(FFF)F

    move-result v2

    float-to-int v2, v2

    .line 136
    :cond_2
    iget-object v4, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mBottomPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    if-eqz v4, :cond_3

    .line 137
    iget v3, v4, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mFrom:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mBottomPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    iget v4, v4, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;->mTo:I

    int-to-float v4, v4

    invoke-virtual {p0, v3, v4, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->calculateAnimatedValue(FFF)F

    move-result p1

    float-to-int v3, p1

    .line 139
    :cond_3
    iget-object p1, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mView:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPadding(IIII)V

    :cond_4
    return-void
.end method

.method public padding(I)V
    .locals 0

    .line 105
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->leftPadding(I)V

    .line 106
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->topPadding(I)V

    .line 107
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->bottomPadding(I)V

    .line 108
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->rightPadding(I)V

    return-void
.end method

.method public paddingBy(I)V
    .locals 0

    .line 112
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->leftPaddingBy(I)V

    .line 113
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->topPaddingBy(I)V

    .line 114
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->bottomPaddingBy(I)V

    .line 115
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->rightPaddingBy(I)V

    return-void
.end method

.method public rightPadding(I)V
    .locals 2

    .line 77
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentRightPadding()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mRightPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public rightPaddingBy(I)V
    .locals 3

    .line 81
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentRightPadding()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentRightPadding()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mRightPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public topPadding(I)V
    .locals 2

    .line 61
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentTopPadding()I

    move-result v1

    invoke-direct {v0, p0, v1, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mTopPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public topPaddingBy(I)V
    .locals 3

    .line 65
    new-instance v0, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentTopPadding()I

    move-result v1

    invoke-direct {p0}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->currentTopPadding()I

    move-result v2

    add-int/2addr v2, p1

    invoke-direct {v0, p0, v1, v2}, Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;-><init>(Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener;II)V

    iput-object v0, p0, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->mTopPadding:Lcom/bartoszlipinski/viewpropertyobjectanimator/ChangeUpdateListener$IntValues;

    return-void
.end method

.method public verticalPadding(I)V
    .locals 0

    .line 95
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->topPadding(I)V

    .line 96
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->bottomPadding(I)V

    return-void
.end method

.method public verticalPaddingBy(I)V
    .locals 0

    .line 100
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->topPaddingBy(I)V

    .line 101
    invoke-virtual {p0, p1}, Lcom/bartoszlipinski/viewpropertyobjectanimator/PaddingChangeListener;->bottomPaddingBy(I)V

    return-void
.end method
