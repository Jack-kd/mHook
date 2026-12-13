.class Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;
.super Ljava/lang/Object;
.source "RxPopupViewCoordinatesFinder.java"


# direct methods
.method constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static AdjustHorizontalCenteredOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V
    .locals 3

    .line 162
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 163
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    .line 164
    invoke-virtual {p0}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v2

    if-le v2, v1, :cond_0

    .line 165
    iget p3, p3, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->left:I

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result p1

    add-int/2addr p3, p1

    iput p3, p2, Landroid/graphics/Point;->x:I

    .line 166
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 p1, -0x2

    .line 167
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 168
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    invoke-static {p0, v1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->measureViewWithFixedWidth(Landroid/widget/TextView;I)V

    :cond_0
    return-void
.end method

.method private static AdjustHorizontalLeftAlignmentOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V
    .locals 1

    .line 150
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 151
    iget p4, p4, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->right:I

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result p1

    sub-int/2addr p4, p1

    .line 152
    iget p1, p2, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result p2

    add-int/2addr p1, p2

    if-le p1, p4, :cond_0

    .line 153
    iget p1, p3, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->left:I

    sub-int/2addr p4, p1

    iput p4, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 p1, -0x2

    .line 154
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 155
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->measureViewWithFixedWidth(Landroid/widget/TextView;I)V

    :cond_0
    return-void
.end method

.method private static AdjustHorizotalRightAlignmentOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V
    .locals 1

    .line 135
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 136
    iget p4, p4, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->left:I

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result p1

    add-int/2addr p4, p1

    .line 137
    iget p1, p2, Landroid/graphics/Point;->x:I

    if-ge p1, p4, :cond_0

    .line 138
    iget p1, p3, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->right:I

    sub-int/2addr p1, p4

    .line 139
    iput p4, p2, Landroid/graphics/Point;->x:I

    .line 140
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 p1, -0x2

    .line 141
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 142
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->measureViewWithFixedWidth(Landroid/widget/TextView;I)V

    :cond_0
    return-void
.end method

.method private static AdjustLeftToOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V
    .locals 1

    .line 120
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 121
    iget p4, p4, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->left:I

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result p1

    add-int/2addr p4, p1

    .line 122
    iget p1, p2, Landroid/graphics/Point;->x:I

    if-ge p1, p4, :cond_0

    .line 123
    iget p1, p3, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->left:I

    sub-int/2addr p1, p4

    .line 124
    iput p4, p2, Landroid/graphics/Point;->x:I

    .line 125
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 p1, -0x2

    .line 126
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 127
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->measureViewWithFixedWidth(Landroid/widget/TextView;I)V

    :cond_0
    return-void
.end method

.method private static AdjustRightToOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V
    .locals 3

    .line 109
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 110
    iget v1, p4, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->right:I

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    iget p3, p3, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->right:I

    sub-int/2addr v1, p3

    .line 111
    iget p2, p2, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result p3

    add-int/2addr p2, p3

    iget p3, p4, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->right:I

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingRight()I

    move-result p1

    sub-int/2addr p3, p1

    if-le p2, p3, :cond_0

    .line 112
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 p1, -0x2

    .line 113
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 114
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->measureViewWithFixedWidth(Landroid/widget/TextView;I)V

    :cond_0
    return-void
.end method

.method static getCoordinates(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)Landroid/graphics/Point;
    .locals 5

    .line 21
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 22
    new-instance v1, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getAnchorView()Landroid/view/View;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;-><init>(Landroid/view/View;)V

    .line 23
    new-instance v2, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;-><init>(Landroid/view/View;)V

    const/4 v3, -0x2

    .line 25
    invoke-virtual {p0, v3, v3}, Landroid/widget/TextView;->measure(II)V

    .line 27
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getPosition()I

    move-result v3

    if-eqz v3, :cond_3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_2

    const/4 v4, 0x3

    if-eq v3, v4, :cond_1

    const/4 v4, 0x4

    if-eq v3, v4, :cond_0

    goto :goto_0

    .line 41
    :cond_0
    invoke-static {p0, p1, v1, v2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->getPositionRightTo(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)Landroid/graphics/Point;

    move-result-object v0

    goto :goto_0

    .line 37
    :cond_1
    invoke-static {p0, p1, v1, v2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->getPositionLeftTo(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)Landroid/graphics/Point;

    move-result-object v0

    goto :goto_0

    .line 33
    :cond_2
    invoke-static {p0, p1, v1, v2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->getPositionBelow(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)Landroid/graphics/Point;

    move-result-object v0

    goto :goto_0

    .line 29
    :cond_3
    invoke-static {p0, p1, v1, v2}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->getPositionAbove(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)Landroid/graphics/Point;

    move-result-object v0

    .line 49
    :goto_0
    iget p0, v0, Landroid/graphics/Point;->x:I

    invoke-static {}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewTool;->isRtl()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getOffsetX()I

    move-result v1

    neg-int v1, v1

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getOffsetX()I

    move-result v1

    :goto_1
    add-int/2addr p0, v1

    iput p0, v0, Landroid/graphics/Point;->x:I

    .line 50
    iget p0, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getOffsetY()I

    move-result v1

    add-int/2addr p0, v1

    iput p0, v0, Landroid/graphics/Point;->y:I

    .line 56
    iget p0, v0, Landroid/graphics/Point;->x:I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getPaddingLeft()I

    move-result v1

    sub-int/2addr p0, v1

    iput p0, v0, Landroid/graphics/Point;->x:I

    .line 57
    iget p0, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getPaddingTop()I

    move-result p1

    sub-int/2addr p0, p1

    iput p0, v0, Landroid/graphics/Point;->y:I

    return-object v0
.end method

.method private static getPositionAbove(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)Landroid/graphics/Point;
    .locals 3

    .line 95
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 96
    iget v1, p2, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->left:I

    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->getXOffset(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Point;->x:I

    .line 97
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->alignedCenter()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 98
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-static {p0, p1, v0, p3}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->AdjustHorizontalCenteredOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V

    goto :goto_0

    .line 99
    :cond_0
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->alignedLeft()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 100
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-static {p0, p1, v0, p2, p3}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->AdjustHorizontalLeftAlignmentOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V

    goto :goto_0

    .line 101
    :cond_1
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->alignedRight()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 102
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-static {p0, p1, v0, p2, p3}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->AdjustHorizotalRightAlignmentOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V

    .line 104
    :cond_2
    :goto_0
    iget p1, p2, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->top:I

    invoke-virtual {p0}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result p0

    sub-int/2addr p1, p0

    iput p1, v0, Landroid/graphics/Point;->y:I

    return-object v0
.end method

.method private static getPositionBelow(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)Landroid/graphics/Point;
    .locals 3

    .line 80
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 81
    iget v1, p2, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->left:I

    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->getXOffset(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Point;->x:I

    .line 82
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->alignedCenter()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 83
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-static {p0, p1, v0, p3}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->AdjustHorizontalCenteredOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V

    goto :goto_0

    .line 84
    :cond_0
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->alignedLeft()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 85
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-static {p0, p1, v0, p2, p3}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->AdjustHorizontalLeftAlignmentOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V

    goto :goto_0

    .line 86
    :cond_1
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->alignedRight()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 87
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-static {p0, p1, v0, p2, p3}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->AdjustHorizotalRightAlignmentOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V

    .line 89
    :cond_2
    :goto_0
    iget p0, p2, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->bottom:I

    iput p0, v0, Landroid/graphics/Point;->y:I

    return-object v0
.end method

.method private static getPositionLeftTo(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)Landroid/graphics/Point;
    .locals 3

    .line 72
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 73
    iget v1, p2, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->left:I

    invoke-virtual {p0}, Landroid/widget/TextView;->getMeasuredWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/graphics/Point;->x:I

    .line 74
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-static {p0, v1, v0, p2, p3}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->AdjustLeftToOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V

    .line 75
    iget p2, p2, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->top:I

    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->getYCenteringOffset(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)I

    move-result p0

    add-int/2addr p2, p0

    iput p2, v0, Landroid/graphics/Point;->y:I

    return-object v0
.end method

.method private static getPositionRightTo(Landroid/widget/TextView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)Landroid/graphics/Point;
    .locals 2

    .line 64
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 65
    iget v1, p2, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->right:I

    iput v1, v0, Landroid/graphics/Point;->x:I

    .line 66
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getRootView()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-static {p0, v1, v0, p2, p3}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->AdjustRightToOutOfBounds(Landroid/widget/TextView;Landroid/view/ViewGroup;Landroid/graphics/Point;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;)V

    .line 67
    iget p2, p2, Lcom/tamsiree/rxui/view/popupwindows/tools/RxCoordinates;->top:I

    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupViewCoordinatesFinder;->getYCenteringOffset(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)I

    move-result p0

    add-int/2addr p2, p0

    iput p2, v0, Landroid/graphics/Point;->y:I

    return-object v0
.end method

.method private static getXOffset(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)I
    .locals 4

    .line 187
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getAlign()I

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v2, :cond_1

    if-eq v0, v1, :cond_0

    return v3

    .line 195
    :cond_0
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getAnchorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p0

    sub-int/2addr p1, p0

    return p1

    :cond_1
    return v3

    .line 189
    :cond_2
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getAnchorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p0

    sub-int/2addr p1, p0

    div-int/2addr p1, v1

    return p1
.end method

.method private static getYCenteringOffset(Landroid/view/View;Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;)I
    .locals 0

    .line 211
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/popupwindows/tools/RxPopupView;->getAnchorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    sub-int/2addr p1, p0

    div-int/lit8 p1, p1, 0x2

    return p1
.end method

.method private static measureViewWithFixedWidth(Landroid/widget/TextView;I)V
    .locals 1

    const/high16 v0, 0x40000000    # 2.0f

    .line 175
    invoke-static {p1, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    const/4 v0, -0x2

    invoke-virtual {p0, p1, v0}, Landroid/widget/TextView;->measure(II)V

    return-void
.end method
