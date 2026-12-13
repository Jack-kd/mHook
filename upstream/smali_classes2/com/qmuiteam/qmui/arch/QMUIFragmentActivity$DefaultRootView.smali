.class public Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView;
.super Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$RootView;
.source "QMUIFragmentActivity.java"


# annotations
.annotation runtime Lcom/qmuiteam/qmui/util/DoNotInterceptKeyboardInset;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DefaultRootView"
.end annotation


# instance fields
.field private mFragmentContainerView:Landroidx/fragment/app/FragmentContainerView;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 400
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$RootView;-><init>(Landroid/content/Context;I)V

    .line 401
    new-instance v0, Landroidx/fragment/app/FragmentContainerView;

    invoke-direct {v0, p1}, Landroidx/fragment/app/FragmentContainerView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView;->mFragmentContainerView:Landroidx/fragment/app/FragmentContainerView;

    .line 402
    invoke-virtual {v0, p2}, Landroidx/fragment/app/FragmentContainerView;->setId(I)V

    .line 403
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView;->mFragmentContainerView:Landroidx/fragment/app/FragmentContainerView;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 406
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView;->mFragmentContainerView:Landroidx/fragment/app/FragmentContainerView;

    new-instance p2, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView$1;

    invoke-direct {p2, p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView$1;-><init>(Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView;)V

    invoke-virtual {p1, p2}, Landroidx/fragment/app/FragmentContainerView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    return-void
.end method


# virtual methods
.method public getFragmentContainerView()Landroidx/fragment/app/FragmentContainerView;
    .locals 1

    .line 418
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentActivity$DefaultRootView;->mFragmentContainerView:Landroidx/fragment/app/FragmentContainerView;

    return-object v0
.end method
