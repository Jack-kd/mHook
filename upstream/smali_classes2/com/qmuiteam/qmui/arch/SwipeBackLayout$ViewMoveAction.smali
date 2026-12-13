.class public interface abstract Lcom/qmuiteam/qmui/arch/SwipeBackLayout$ViewMoveAction;
.super Ljava/lang/Object;
.source "SwipeBackLayout.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/arch/SwipeBackLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ViewMoveAction"
.end annotation


# virtual methods
.method public abstract getCurrentPercent(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;I)F
.end method

.method public abstract getDragRange(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;I)I
.end method

.method public abstract getEdge(I)I
.end method

.method public abstract getSettleTarget(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;FIF)I
.end method

.method public abstract move(Lcom/qmuiteam/qmui/arch/SwipeBackLayout;Landroid/view/View;Lcom/qmuiteam/qmui/util/QMUIViewOffsetHelper;IF)V
.end method
