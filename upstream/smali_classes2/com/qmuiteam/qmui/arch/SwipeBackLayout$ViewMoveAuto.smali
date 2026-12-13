.class public Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAuto;
.super Ljava/lang/Object;
.source "SwipeBackLayout.java"

# interfaces
.implements Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/arch/SwipeBackLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ViewMoveAuto"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 864
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private isHor(I)Z
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v0, :cond_1

    if-ne p1, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    return v1
.end method


# virtual methods
.method public getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F
    .locals 1

    .line 875
    invoke-direct {p0, p3}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAuto;->isHor(I)Z

    move-result p3

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p3, :cond_0

    .line 876
    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p2, v0

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    goto :goto_0

    .line 878
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTop()I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p2, v0

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    :goto_0
    const/4 p2, 0x0

    .line 880
    invoke-static {p1, p2, v0}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->constrain(FFF)F

    move-result p1

    return p1
.end method

.method public getDragRange(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;I)I
    .locals 0

    .line 885
    invoke-direct {p0, p2}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAuto;->isHor(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 886
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p1

    return p1

    .line 888
    :cond_0
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getHeight()I

    move-result p1

    return p1
.end method

.method public getEdge(I)I
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    return v0

    :cond_1
    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    const/4 p1, 0x4

    return p1

    :cond_2
    const/16 p1, 0x8

    return p1
.end method

.method public getSettleTarget(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;FIF)I
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p4, v0, :cond_1

    cmpl-float p3, p3, v1

    if-gtz p3, :cond_0

    if-nez p3, :cond_6

    .line 897
    invoke-virtual {p0, p1, p2, p4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAuto;->getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F

    move-result p2

    cmpl-float p2, p2, p5

    if-lez p2, :cond_6

    .line 898
    :cond_0
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p1

    return p1

    :cond_1
    const/4 v0, 0x2

    if-ne p4, v0, :cond_3

    cmpg-float v0, p3, v1

    if-ltz v0, :cond_2

    cmpl-float p3, p3, v1

    if-nez p3, :cond_6

    .line 902
    invoke-virtual {p0, p1, p2, p4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAuto;->getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F

    move-result p2

    cmpl-float p2, p2, p5

    if-lez p2, :cond_6

    .line 903
    :cond_2
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p1

    :goto_0
    neg-int p1, p1

    return p1

    :cond_3
    const/4 v0, 0x3

    if-ne p4, v0, :cond_5

    cmpl-float p3, p3, v1

    if-gtz p3, :cond_4

    if-nez p3, :cond_6

    .line 907
    invoke-virtual {p0, p1, p2, p4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAuto;->getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F

    move-result p2

    cmpl-float p2, p2, p5

    if-lez p2, :cond_6

    .line 908
    :cond_4
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getHeight()I

    move-result p1

    return p1

    :cond_5
    cmpg-float v0, p3, v1

    if-ltz v0, :cond_7

    cmpl-float p3, p3, v1

    if-nez p3, :cond_6

    .line 912
    invoke-virtual {p0, p1, p2, p4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAuto;->getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F

    move-result p2

    cmpl-float p2, p2, p5

    if-lez p2, :cond_6

    goto :goto_1

    :cond_6
    const/4 p1, 0x0

    return p1

    .line 913
    :cond_7
    :goto_1
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getHeight()I

    move-result p1

    goto :goto_0
.end method

.method public move(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;IF)V
    .locals 1

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-ne p4, p2, :cond_0

    .line 939
    invoke-virtual {p3}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->getLeftAndRightOffset()I

    move-result p2

    int-to-float p2, p2

    add-float/2addr p2, p5

    float-to-int p2, p2

    .line 940
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p1

    invoke-static {p2, v0, p1}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->constrain(III)I

    move-result p1

    .line 941
    invoke-virtual {p3, p1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    return-void

    :cond_0
    const/4 p2, 0x2

    if-ne p4, p2, :cond_1

    .line 943
    invoke-virtual {p3}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->getLeftAndRightOffset()I

    move-result p2

    int-to-float p2, p2

    add-float/2addr p2, p5

    float-to-int p2, p2

    .line 944
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p1

    neg-int p1, p1

    invoke-static {p2, p1, v0}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->constrain(III)I

    move-result p1

    .line 945
    invoke-virtual {p3, p1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    return-void

    :cond_1
    const/4 p2, 0x3

    if-ne p4, p2, :cond_2

    .line 947
    invoke-virtual {p3}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->getTopAndBottomOffset()I

    move-result p2

    int-to-float p2, p2

    add-float/2addr p2, p5

    float-to-int p2, p2

    .line 948
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getHeight()I

    move-result p1

    invoke-static {p2, v0, p1}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->constrain(III)I

    move-result p1

    .line 949
    invoke-virtual {p3, p1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setTopAndBottomOffset(I)Z

    return-void

    .line 951
    :cond_2
    invoke-virtual {p3}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->getTopAndBottomOffset()I

    move-result p2

    int-to-float p2, p2

    add-float/2addr p2, p5

    float-to-int p2, p2

    .line 952
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getHeight()I

    move-result p1

    neg-int p1, p1

    invoke-static {p2, p1, v0}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->constrain(III)I

    move-result p1

    .line 953
    invoke-virtual {p3, p1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setTopAndBottomOffset(I)Z

    return-void
.end method
