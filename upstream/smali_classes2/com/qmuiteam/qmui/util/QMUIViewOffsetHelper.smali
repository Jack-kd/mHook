.class public final Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;
.super Ljava/lang/Object;
.source "QMUIViewOffsetHelper.java"


# instance fields
.field private mHorizontalOffsetEnabled:Z

.field private mLayoutLeft:I

.field private mLayoutTop:I

.field private mOffsetLeft:I

.field private mOffsetTop:I

.field private mVerticalOffsetEnabled:Z

.field private final mView:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 56
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mVerticalOffsetEnabled:Z

    .line 57
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mHorizontalOffsetEnabled:Z

    .line 60
    iput-object p1, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mView:Landroid/view/View;

    return-void
.end method

.method private updateOffsets()V
    .locals 4

    .line 73
    iget-object v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mView:Landroid/view/View;

    iget v1, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetTop:I

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    iget v3, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mLayoutTop:I

    sub-int/2addr v2, v3

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Landroidx/core/view/ViewCompat;->offsetTopAndBottom(Landroid/view/View;I)V

    .line 74
    iget-object v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mView:Landroid/view/View;

    iget v1, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetLeft:I

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    iget v3, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mLayoutLeft:I

    sub-int/2addr v2, v3

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Landroidx/core/view/ViewCompat;->offsetLeftAndRight(Landroid/view/View;I)V

    return-void
.end method


# virtual methods
.method public getLayoutLeft()I
    .locals 1

    .line 138
    iget v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mLayoutLeft:I

    return v0
.end method

.method public getLayoutTop()I
    .locals 1

    .line 134
    iget v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mLayoutTop:I

    return v0
.end method

.method public getLeftAndRightOffset()I
    .locals 1

    .line 130
    iget v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetLeft:I

    return v0
.end method

.method public getTopAndBottomOffset()I
    .locals 1

    .line 126
    iget v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetTop:I

    return v0
.end method

.method public isHorizontalOffsetEnabled()Z
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mHorizontalOffsetEnabled:Z

    return v0
.end method

.method public isVerticalOffsetEnabled()Z
    .locals 1

    .line 154
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mVerticalOffsetEnabled:Z

    return v0
.end method

.method public onViewLayout()V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    iput v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mLayoutTop:I

    .line 66
    iget-object v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    iput v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mLayoutLeft:I

    .line 69
    invoke-direct {p0}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->updateOffsets()V

    return-void
.end method

.method public setHorizontalOffsetEnabled(Z)V
    .locals 0

    .line 142
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mHorizontalOffsetEnabled:Z

    return-void
.end method

.method public setLeftAndRightOffset(I)Z
    .locals 1

    .line 99
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mHorizontalOffsetEnabled:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetLeft:I

    if-eq v0, p1, :cond_0

    .line 100
    iput p1, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetLeft:I

    .line 101
    invoke-direct {p0}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->updateOffsets()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setOffset(II)Z
    .locals 3

    .line 108
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mHorizontalOffsetEnabled:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-boolean v2, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mVerticalOffsetEnabled:Z

    if-nez v2, :cond_0

    return v1

    :cond_0
    if-eqz v0, :cond_3

    .line 110
    iget-boolean v2, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mVerticalOffsetEnabled:Z

    if-eqz v2, :cond_3

    .line 111
    iget v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetLeft:I

    if-ne v0, p1, :cond_2

    iget v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetTop:I

    if-eq v0, p2, :cond_1

    goto :goto_0

    :cond_1
    return v1

    .line 112
    :cond_2
    :goto_0
    iput p1, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetLeft:I

    .line 113
    iput p2, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetTop:I

    .line 114
    invoke-direct {p0}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->updateOffsets()V

    const/4 p1, 0x1

    return p1

    :cond_3
    if-eqz v0, :cond_4

    .line 119
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    move-result p1

    return p1

    .line 121
    :cond_4
    invoke-virtual {p0, p2}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setTopAndBottomOffset(I)Z

    move-result p1

    return p1
.end method

.method public setTopAndBottomOffset(I)Z
    .locals 1

    .line 84
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mVerticalOffsetEnabled:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetTop:I

    if-eq v0, p1, :cond_0

    .line 85
    iput p1, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mOffsetTop:I

    .line 86
    invoke-direct {p0}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->updateOffsets()V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public setVerticalOffsetEnabled(Z)V
    .locals 0

    .line 150
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->mVerticalOffsetEnabled:Z

    return-void
.end method
