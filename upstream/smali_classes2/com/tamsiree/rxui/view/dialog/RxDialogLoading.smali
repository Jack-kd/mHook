.class public Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;
.super Lcom/tamsiree/rxui/view/dialog/RxDialog;
.source "RxDialogLoading.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/dialog/RxDialogLoading$RxCancelType;
    }
.end annotation


# instance fields
.field private mDialogContentView:Landroid/view/View;

.field private mLoadingView:Lcom/tamsiree/rxui/view/progressing/SpinKitView;

.field private mTextView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 41
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 36
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;FI)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;FI)V

    .line 46
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;I)V

    .line 26
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 30
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    .line 31
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 2

    .line 50
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/tamsiree/rxui/R$layout;->dialog_loading_spinkit:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->mDialogContentView:Landroid/view/View;

    .line 51
    sget v0, Lcom/tamsiree/rxui/R$id;->spin_kit:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/progressing/SpinKitView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->mLoadingView:Lcom/tamsiree/rxui/view/progressing/SpinKitView;

    .line 52
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->mDialogContentView:Landroid/view/View;

    sget v0, Lcom/tamsiree/rxui/R$id;->name:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->mTextView:Landroid/widget/TextView;

    .line 53
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->mDialogContentView:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setContentView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public cancel(Lcom/tamsiree/rxui/view/dialog/RxDialogLoading$RxCancelType;Ljava/lang/String;)V
    .locals 1

    .line 65
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->cancel()V

    .line 66
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading$1;->$SwitchMap$com$tamsiree$rxui$view$dialog$RxDialogLoading$RxCancelType:[I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading$RxCancelType;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    .line 80
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    return-void

    .line 77
    :cond_0
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->info(Ljava/lang/String;)V

    return-void

    .line 74
    :cond_1
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->success(Ljava/lang/String;)V

    return-void

    .line 71
    :cond_2
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->error(Ljava/lang/String;)V

    return-void

    .line 68
    :cond_3
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    return-void
.end method

.method public cancel(Ljava/lang/String;)V
    .locals 0

    .line 86
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->cancel()V

    .line 87
    invoke-static {p1}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    return-void
.end method

.method public getDialogContentView()Landroid/view/View;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->mDialogContentView:Landroid/view/View;

    return-object v0
.end method

.method public getLoadingView()Lcom/tamsiree/rxui/view/progressing/SpinKitView;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->mLoadingView:Lcom/tamsiree/rxui/view/progressing/SpinKitView;

    return-object v0
.end method

.method public getTextView()Landroid/widget/TextView;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->mTextView:Landroid/widget/TextView;

    return-object v0
.end method

.method public setLoadingColor(I)V
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->mLoadingView:Lcom/tamsiree/rxui/view/progressing/SpinKitView;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/progressing/SpinKitView;->setColor(I)V

    return-void
.end method

.method public setLoadingText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->mTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
