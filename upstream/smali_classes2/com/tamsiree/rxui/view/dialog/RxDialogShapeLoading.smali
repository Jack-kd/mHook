.class public Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;
.super Lcom/tamsiree/rxui/view/dialog/RxDialog;
.source "RxDialogShapeLoading.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;
    }
.end annotation


# instance fields
.field private mDialogContentView:Landroid/view/View;

.field private mLoadingView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 39
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 34
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;FI)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;FI)V

    .line 44
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;I)V

    .line 24
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    .line 29
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->initView(Landroid/content/Context;)V

    return-void
.end method

.method private initView(Landroid/content/Context;)V
    .locals 2

    .line 48
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcom/tamsiree/rxui/R$layout;->dialog_shape_loading_view:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->mDialogContentView:Landroid/view/View;

    .line 49
    sget v0, Lcom/tamsiree/rxui/R$id;->loadView:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->mLoadingView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;

    .line 50
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->mDialogContentView:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->setContentView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public cancel(Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;Ljava/lang/String;)V
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->cancel()V

    .line 55
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$1;->$SwitchMap$com$tamsiree$rxui$view$dialog$RxDialogShapeLoading$RxCancelType:[I

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading$RxCancelType;->ordinal()I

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

    .line 69
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    return-void

    .line 66
    :cond_0
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->info(Ljava/lang/String;)V

    return-void

    .line 63
    :cond_1
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->success(Ljava/lang/String;)V

    return-void

    .line 60
    :cond_2
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->error(Ljava/lang/String;)V

    return-void

    .line 57
    :cond_3
    invoke-static {p2}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    return-void
.end method

.method public cancel(Ljava/lang/String;)V
    .locals 0

    .line 75
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->cancel()V

    .line 76
    invoke-static {p1}, Lcom/tamsiree/rxkit/view/RxToast;->normal(Ljava/lang/String;)V

    return-void
.end method

.method public getDialogContentView()Landroid/view/View;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->mDialogContentView:Landroid/view/View;

    return-object v0
.end method

.method public getLoadingView()Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->mLoadingView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;

    return-object v0
.end method

.method public setLoadingText(Ljava/lang/CharSequence;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogShapeLoading;->mLoadingView:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->setLoadingText(Ljava/lang/CharSequence;)V

    return-void
.end method
