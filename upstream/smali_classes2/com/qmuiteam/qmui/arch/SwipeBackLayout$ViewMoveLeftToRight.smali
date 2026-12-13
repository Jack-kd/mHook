.class public Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveLeftToRight;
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
    name = "ViewMoveLeftToRight"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 959
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F
    .locals 0

    .line 965
    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f800000    # 1.0f

    mul-float/2addr p2, p3

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p2, p1

    const/4 p1, 0x0

    .line 964
    invoke-static {p2, p1, p3}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->constrain(FFF)F

    move-result p1

    return p1
.end method

.method public getDragRange(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;I)I
    .locals 0

    .line 970
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p1

    return p1
.end method

.method public getEdge(I)I
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public getSettleTarget(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;FIF)I
    .locals 1

    const/4 v0, 0x0

    cmpl-float p3, p3, v0

    if-gtz p3, :cond_1

    if-nez p3, :cond_0

    .line 978
    invoke-virtual {p0, p1, p2, p4}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveLeftToRight;->getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F

    move-result p2

    cmpl-float p2, p2, p5

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 979
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p1

    return p1
.end method

.method public move(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;IF)V
    .locals 0

    const/4 p2, 0x4

    if-eq p4, p2, :cond_0

    const/4 p2, 0x3

    if-ne p4, p2, :cond_1

    .line 995
    :cond_0
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p5, p2

    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getHeight()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p5, p2

    .line 997
    :cond_1
    invoke-virtual {p3}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->getLeftAndRightOffset()I

    move-result p2

    int-to-float p2, p2

    add-float/2addr p2, p5

    float-to-int p2, p2

    const/4 p4, 0x0

    .line 998
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/SwipeBackLayout;->getWidth()I

    move-result p1

    invoke-static {p2, p4, p1}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->constrain(III)I

    move-result p1

    .line 999
    invoke-virtual {p3, p1}, Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;->setLeftAndRightOffset(I)Z

    return-void
.end method
