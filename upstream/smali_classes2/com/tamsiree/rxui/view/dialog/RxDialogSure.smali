.class public Lcom/tamsiree/rxui/view/dialog/RxDialogSure;
.super Lcom/tamsiree/rxui/view/dialog/RxDialog;
.source "RxDialogSure.java"


# instance fields
.field private logoIcon:I

.field private mIvLogo:Landroid/widget/ImageView;

.field private mTvContent:Landroid/widget/TextView;

.field private mTvSure:Landroid/widget/TextView;

.field private mTvTitle:Landroid/widget/TextView;

.field private title:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->logoIcon:I

    .line 44
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;FI)V
    .locals 0

    .line 48
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;FI)V

    const/4 p1, -0x1

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->logoIcon:I

    .line 49
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;I)V

    const/4 p1, -0x1

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->logoIcon:I

    .line 34
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const/4 p1, -0x1

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->logoIcon:I

    .line 39
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->initView()V

    return-void
.end method

.method private initView()V
    .locals 4

    .line 88
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$layout;->dialog_sure:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 89
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_sure:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvSure:Landroid/widget/TextView;

    .line 90
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvTitle:Landroid/widget/TextView;

    const/4 v2, 0x1

    .line 91
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 92
    sget v1, Lcom/tamsiree/rxui/R$id;->tv_content:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvContent:Landroid/widget/TextView;

    .line 93
    invoke-static {}, Landroid/text/method/ScrollingMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 94
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvContent:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 95
    sget v1, Lcom/tamsiree/rxui/R$id;->iv_logo:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mIvLogo:Landroid/widget/ImageView;

    .line 98
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->title:Ljava/lang/String;

    invoke-static {v1}, Lcom/tamsiree/rxkit/RxDataTool;->isNullString(Ljava/lang/String;)Z

    move-result v1

    const/16 v2, 0x8

    if-eqz v1, :cond_0

    .line 99
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvTitle:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 102
    :cond_0
    iget v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->logoIcon:I

    const/4 v3, -0x1

    if-ne v1, v3, :cond_1

    .line 103
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mIvLogo:Landroid/widget/ImageView;

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 106
    :cond_1
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->setContentView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getContentView()Landroid/widget/TextView;
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvContent:Landroid/widget/TextView;

    return-object v0
.end method

.method public getLogoView()Landroid/widget/ImageView;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mIvLogo:Landroid/widget/ImageView;

    return-object v0
.end method

.method public getSureView()Landroid/widget/TextView;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvSure:Landroid/widget/TextView;

    return-object v0
.end method

.method public getTitleView()Landroid/widget/TextView;
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvTitle:Landroid/widget/TextView;

    return-object v0
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 2

    .line 77
    invoke-static {p1}, Lcom/tamsiree/rxkit/RxRegTool;->isURL(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 79
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvContent:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 80
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvContent:Landroid/widget/TextView;

    const-string v1, ""

    invoke-static {v1}, Lcom/tamsiree/rxkit/RxTextTool;->getBuilder(Ljava/lang/CharSequence;)Lcom/tamsiree/rxkit/RxTextTool$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/tamsiree/rxkit/RxTextTool$Builder;->setBold()Lcom/tamsiree/rxkit/RxTextTool$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/tamsiree/rxkit/RxTextTool$Builder;->append(Ljava/lang/CharSequence;)Lcom/tamsiree/rxkit/RxTextTool$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/tamsiree/rxkit/RxTextTool$Builder;->setUrl(Ljava/lang/String;)Lcom/tamsiree/rxkit/RxTextTool$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxkit/RxTextTool$Builder;->create()Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 82
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvContent:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setLogo(I)V
    .locals 1

    .line 111
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->logoIcon:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 113
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mIvLogo:Landroid/widget/ImageView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    .line 116
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mIvLogo:Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 117
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mIvLogo:Landroid/widget/ImageView;

    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->logoIcon:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method public setSure(Ljava/lang/String;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvSure:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setSureListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvSure:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 1

    .line 121
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->title:Ljava/lang/String;

    .line 122
    invoke-static {p1}, Lcom/tamsiree/rxkit/RxDataTool;->isNullString(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 123
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvTitle:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 126
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvTitle:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 127
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->mTvTitle:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->title:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
