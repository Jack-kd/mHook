.class public Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;
.super Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;
.source "RxDialogGPSCheck.java"


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 34
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;-><init>(Landroid/app/Activity;)V

    .line 35
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;-><init>(Landroid/content/Context;)V

    .line 30
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;FI)V
    .locals 0

    .line 39
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;-><init>(Landroid/content/Context;FI)V

    .line 40
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;-><init>(Landroid/content/Context;I)V

    .line 20
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 24
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    .line 25
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->initView()V

    return-void
.end method

.method private initView()V
    .locals 2

    .line 44
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->getTitleView()Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 45
    const-string v0, "GPS\u672a\u6253\u5f00"

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->setTitle(Ljava/lang/String;)V

    .line 46
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->getTitleView()Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 47
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->getTitleView()Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 48
    const-string v0, "\u60a8\u9700\u8981\u5728\u7cfb\u7edf\u8bbe\u7f6e\u4e2d\u6253\u5f00GPS\u65b9\u53ef\u91c7\u96c6\u6570\u636e"

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->setContent(Ljava/lang/String;)V

    .line 49
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->getSureView()Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u53bb\u8bbe\u7f6e"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 50
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->getCancelView()Landroid/widget/TextView;

    move-result-object v0

    const-string v1, "\u77e5\u9053\u4e86"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 52
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->getSureView()Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck$1;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 60
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->getCancelView()Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck$2;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck$2;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x0

    .line 66
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->setCanceledOnTouchOutside(Z)V

    .line 67
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogGPSCheck;->setCancelable(Z)V

    return-void
.end method
