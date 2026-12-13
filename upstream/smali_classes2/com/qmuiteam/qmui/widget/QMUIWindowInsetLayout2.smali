.class public Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout2;
.super Lcom/qmuiteam/qmui/layout/QMUIConstraintLayout;
.source "QMUIWindowInsetLayout2.java"

# interfaces
.implements Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;


# instance fields
.field protected mQMUIWindowInsetHelper:Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 46
    invoke-direct {p0, p1, v0}, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout2;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 50
    invoke-direct {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout2;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2, p3}, Lcom/qmuiteam/qmui/layout/QMUIConstraintLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 55
    new-instance p1, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;

    invoke-direct {p1, p0, p0}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;-><init>(Landroid/view/ViewGroup;Lcom/qmuiteam/qmui/widget/IWindowInsetLayout;)V

    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout2;->mQMUIWindowInsetHelper:Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;

    return-void
.end method


# virtual methods
.method public applySystemWindowInsets19(Landroid/graphics/Rect;)Z
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout2;->mQMUIWindowInsetHelper:Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;

    invoke-virtual {v0, p0, p1}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->defaultApplySystemWindowInsets19(Landroid/view/ViewGroup;Landroid/graphics/Rect;)Z

    move-result p1

    return p1
.end method

.method public applySystemWindowInsets21(Ljava/lang/Object;)Z
    .locals 1

    .line 75
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/QMUIWindowInsetLayout2;->mQMUIWindowInsetHelper:Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;

    invoke-virtual {v0, p0, p1}, Lcom/qmuiteam/qmui/util/QMUIWindowInsetHelper;->defaultApplySystemWindowInsets21(Landroid/view/ViewGroup;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method protected fitSystemWindows(Landroid/graphics/Rect;)Z
    .locals 0

    .line 65
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/layout/QMUIConstraintLayout;->fitSystemWindows(Landroid/graphics/Rect;)Z

    move-result p1

    return p1
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 80
    invoke-super {p0}, Lcom/qmuiteam/qmui/layout/QMUIConstraintLayout;->onAttachedToWindow()V

    .line 81
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->requestApplyInsets(Landroid/view/View;)V

    return-void
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 86
    invoke-super {p0, p1}, Lcom/qmuiteam/qmui/layout/QMUIConstraintLayout;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 88
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->requestApplyInsets(Landroid/view/View;)V

    return-void
.end method
