.class public Lcom/qmuiteam/qmui/nestedScroll/QMUIContinuousNestedTopLinearLayout;
.super Lcom/qmuiteam/qmui/layout/QMUILinearLayout;
.source "QMUIContinuousNestedTopLinearLayout.java"

# interfaces
.implements Lcom/qmuiteam/qmui/nestedScroll/IQMUIContinuousNestedTopView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 31
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/layout/QMUILinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/layout/QMUILinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2, p3}, Lcom/qmuiteam/qmui/layout/QMUILinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public consumeScroll(I)I
    .locals 0

    return p1
.end method

.method public getCurrentScroll()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getScrollOffsetRange()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public injectScrollNotifier(Lcom/qmuiteam/qmui/nestedScroll/IQMUIContinuousNestedScrollCommon$OnScrollNotifier;)V
    .locals 0

    return-void
.end method

.method public restoreScrollInfo(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public saveScrollInfo(Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method
