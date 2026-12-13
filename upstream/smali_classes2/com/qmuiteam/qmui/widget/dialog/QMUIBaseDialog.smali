.class public Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;
.super Landroidx/appcompat/app/AppCompatDialog;
.source "QMUIBaseDialog.java"


# instance fields
.field cancelable:Z

.field private canceledOnTouchOutside:Z

.field private canceledOnTouchOutsideSet:Z

.field private mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/app/AppCompatDialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x1

    .line 30
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->cancelable:Z

    .line 31
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutside:Z

    const/4 p2, 0x0

    .line 33
    iput-object p2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    .line 37
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->supportRequestWindowFeature(I)Z

    return-void
.end method


# virtual methods
.method protected onSetCancelable(Z)V
    .locals 0

    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 52
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatDialog;->onStart()V

    .line 53
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    if-eqz v0, :cond_0

    .line 54
    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->register(Landroid/app/Dialog;)V

    :cond_0
    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 60
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatDialog;->onStop()V

    .line 61
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    if-eqz v0, :cond_0

    .line 62
    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->unRegister(Landroid/app/Dialog;)V

    :cond_0
    return-void
.end method

.method public setCancelable(Z)V
    .locals 1

    .line 68
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialog;->setCancelable(Z)V

    .line 69
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->cancelable:Z

    if-eq v0, p1, :cond_0

    .line 70
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->cancelable:Z

    .line 71
    invoke-virtual {p0, p1}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->onSetCancelable(Z)V

    :cond_0
    return-void
.end method

.method public setCanceledOnTouchOutside(Z)V
    .locals 2

    .line 81
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatDialog;->setCanceledOnTouchOutside(Z)V

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 82
    iget-boolean v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->cancelable:Z

    if-nez v1, :cond_0

    .line 83
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->cancelable:Z

    .line 85
    :cond_0
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutside:Z

    .line 86
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutsideSet:Z

    return-void
.end method

.method public setSkinManager(Lcom/qmuiteam/qmui/skin/QMUISkinManager;)V
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    if-eqz v0, :cond_0

    .line 42
    invoke-virtual {v0, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->unRegister(Landroid/app/Dialog;)V

    .line 44
    :cond_0
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    .line 45
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 46
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->mSkinManager:Lcom/qmuiteam/qmui/skin/QMUISkinManager;

    invoke-virtual {p1, p0}, Lcom/qmuiteam/qmui/skin/QMUISkinManager;->register(Landroid/app/Dialog;)V

    :cond_1
    return-void
.end method

.method protected shouldWindowCloseOnTouchOutside()Z
    .locals 3

    .line 90
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutsideSet:Z

    if-nez v0, :cond_0

    .line 92
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x101035b

    filled-new-array {v1}, [I

    move-result-object v1

    .line 93
    invoke-virtual {v0, v1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .line 94
    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v1

    iput-boolean v1, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutside:Z

    .line 95
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 96
    iput-boolean v2, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutsideSet:Z

    .line 98
    :cond_0
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/dialog/QMUIBaseDialog;->canceledOnTouchOutside:Z

    return v0
.end method
