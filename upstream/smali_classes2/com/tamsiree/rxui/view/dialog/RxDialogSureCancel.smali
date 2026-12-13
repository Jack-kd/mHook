.class public Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;
.super Lcom/tamsiree/rxui/view/dialog/RxDialog;
.source "RxDialogSureCancel.java"


# instance fields
.field private logoIcon:I

.field private mIvLogo:Landroid/widget/ImageView;

.field private mTvCancel:Landroid/widget/TextView;

.field private mTvContent:Landroid/widget/TextView;

.field private mTvSure:Landroid/widget/TextView;

.field private mTvTitle:Landroid/widget/TextView;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 28
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->logoIcon:I

    .line 47
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 41
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 28
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->logoIcon:I

    .line 42
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;FI)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;FI)V

    const/4 p1, -0x1

    .line 28
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->logoIcon:I

    .line 52
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 31
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, -0x1

    .line 28
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->logoIcon:I

    .line 32
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 36
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const/4 p1, -0x1

    .line 28
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->logoIcon:I

    .line 37
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->initView()V

    return-void
.end method

.method private initView()V
    .locals 4

    .line 96
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$layout;->dialog_sure_false:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 97
    sget v1, Lcom/tamsiree/rxui/R$id;->iv_logo:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mIvLogo:Landroid/widget/ImageView;

    .line 98
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_sure:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvSure:Landroid/widget/TextView;

    .line 99
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_cancel:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvCancel:Landroid/widget/TextView;

    .line 100
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_content:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvContent:Landroid/widget/TextView;

    const/4 v2, 0x1

    .line 101
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 102
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvTitle:Landroid/widget/TextView;

    .line 105
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->title:Ljava/lang/String;

    invoke-static {v1}, Lcom/tamsiree/rxkit/RxDataTool;->isNullString(Ljava/lang/String;)Z

    move-result v1

    const/16 v2, 0x8

    if-eqz v1, :cond_0

    .line 106
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 109
    :cond_0
    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->logoIcon:I

    const/4 v3, -0x1

    if-ne v1, v3, :cond_1

    .line 110
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mIvLogo:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 113
    :cond_1
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->setContentView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getCancelView()Landroid/widget/TextView;
    .locals 1

    .line 84
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvCancel:Landroid/widget/TextView;

    return-object v0
.end method

.method public getContentView()Landroid/widget/TextView;
    .locals 1

    .line 68
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvContent:Landroid/widget/TextView;

    return-object v0
.end method

.method public getLogoView()Landroid/widget/ImageView;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mIvLogo:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getSureView()Landroid/widget/TextView;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvSure:Landroid/widget/TextView;

    return-object v0
.end method

.method public getTitleView()Landroid/widget/TextView;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method public setCancel(Ljava/lang/String;)V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvCancel:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setCancelListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 92
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvCancel:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvContent:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setLogo(I)V
    .locals 1

    .line 118
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->logoIcon:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 120
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mIvLogo:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 123
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mIvLogo:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 124
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mIvLogo:Landroid/widget/ImageView;

    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->logoIcon:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public setSure(Ljava/lang/String;)V
    .locals 1

    .line 72
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvSure:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setSureListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvSure:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 128
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->title:Ljava/lang/String;

    .line 129
    invoke-static {p1}, Lcom/tamsiree/rxkit/RxDataTool;->isNullString(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 130
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvTitle:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 133
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvTitle:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 134
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->mTvTitle:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->title:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
