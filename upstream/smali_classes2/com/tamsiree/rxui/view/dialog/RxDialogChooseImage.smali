.class public Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;
.super Lcom/tamsiree/rxui/view/dialog/RxDialog;
.source "RxDialogChooseImage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;
    }
.end annotation


# instance fields
.field private btnCancel:Landroid/widget/Button;

.field private mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

.field private mTvCamera:Landroid/widget/TextView;

.field private mTvFile:Landroid/widget/TextView;

.field private tvOriginalImage:Landroid/widget/TextView;

.field private uriOriginalImage:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 32
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 24
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 33
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroid/app/Activity;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;FI)V
    .locals 0

    .line 64
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;FI)V

    .line 24
    sget-object p2, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 65
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroid/app/Activity;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;FILcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;)V
    .locals 0

    .line 99
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;FI)V

    .line 24
    sget-object p2, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 100
    iput-object p4, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 101
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroid/app/Activity;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;I)V
    .locals 0

    .line 54
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;I)V

    .line 24
    sget-object p2, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 55
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroid/app/Activity;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;ILcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;)V
    .locals 0

    .line 87
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;I)V

    .line 24
    sget-object p2, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 88
    iput-object p3, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 89
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroid/app/Activity;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/net/Uri;)V
    .locals 1

    .line 42
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 24
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 43
    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->uriOriginalImage:Landroid/net/Uri;

    .line 44
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroid/app/Activity;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;)V
    .locals 1

    .line 81
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 24
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 82
    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 83
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroid/app/Activity;)V

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/Fragment;)V
    .locals 1

    .line 37
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 24
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 38
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/Fragment;FI)V
    .locals 1

    .line 69
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;FI)V

    .line 24
    sget-object p2, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 70
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/Fragment;FILcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;)V
    .locals 1

    .line 105
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;FI)V

    .line 24
    sget-object p2, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 106
    iput-object p4, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 107
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/Fragment;I)V
    .locals 1

    .line 59
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;I)V

    .line 24
    sget-object p2, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 60
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/Fragment;ILcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;)V
    .locals 1

    .line 93
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;I)V

    .line 24
    sget-object p2, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 94
    iput-object p3, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 95
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/Fragment;Landroid/net/Uri;)V
    .locals 1

    .line 48
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 24
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 49
    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->uriOriginalImage:Landroid/net/Uri;

    .line 50
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method public constructor <init>(Landroidx/fragment/app/Fragment;Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;)V
    .locals 1

    .line 74
    invoke-virtual {p1}, Landroidx/fragment/app/Fragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 24
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->TITLE:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 75
    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    .line 76
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->initView(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;)Landroid/net/Uri;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->uriOriginalImage:Landroid/net/Uri;

    return-object p0
.end method

.method private init()V
    .locals 3

    .line 122
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$7;->$SwitchMap$com$tamsiree$rxui$view$dialog$RxDialogChooseImage$LayoutType:[I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 127
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$layout;->dialog_camero_show:I

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    .line 124
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$layout;->dialog_picker_pictrue:I

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 133
    :goto_0
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_original_image:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->tvOriginalImage:Landroid/widget/TextView;

    .line 134
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_camera:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mTvCamera:Landroid/widget/TextView;

    .line 135
    sget v0, Lcom/tamsiree/rxui/R$id;->tv_file:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mTvFile:Landroid/widget/TextView;

    .line 136
    sget v0, Lcom/tamsiree/rxui/R$id;->btnCancel:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->btnCancel:Landroid/widget/Button;

    .line 139
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->tvOriginalImage:Landroid/widget/TextView;

    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$1;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->btnCancel:Landroid/widget/Button;

    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$2;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$2;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 156
    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->setContentView(Landroid/view/View;)V

    .line 157
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v1, 0x50

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 158
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, -0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    return-void
.end method

.method private initView(Landroid/app/Activity;)V
    .locals 0

    .line 111
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->init()V

    .line 112
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->setClickEvent(Landroid/app/Activity;)V

    return-void
.end method

.method private initView(Landroidx/fragment/app/Fragment;)V
    .locals 0

    .line 116
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->init()V

    .line 117
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->setClickEvent(Landroidx/fragment/app/Fragment;)V

    return-void
.end method

.method private setClickEvent(Landroid/app/Activity;)V
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mTvCamera:Landroid/widget/TextView;

    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$3;

    invoke-direct {v1, p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$3;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 170
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mTvFile:Landroid/widget/TextView;

    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$4;

    invoke-direct {v1, p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$4;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setClickEvent(Landroidx/fragment/app/Fragment;)V
    .locals 2

    .line 182
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mTvCamera:Landroid/widget/TextView;

    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$5;

    invoke-direct {v1, p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$5;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;Landroidx/fragment/app/Fragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 191
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mTvFile:Landroid/widget/TextView;

    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$6;

    invoke-direct {v1, p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$6;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;Landroidx/fragment/app/Fragment;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public getCancelView()Landroid/widget/TextView;
    .locals 1

    .line 202
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->btnCancel:Landroid/widget/Button;

    return-object v0
.end method

.method public getFromCameraView()Landroid/widget/TextView;
    .locals 1

    .line 206
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mTvCamera:Landroid/widget/TextView;

    return-object v0
.end method

.method public getFromFileView()Landroid/widget/TextView;
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mTvFile:Landroid/widget/TextView;

    return-object v0
.end method

.method public getLayoutType()Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;
    .locals 1

    .line 218
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->mLayoutType:Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage$LayoutType;

    return-object v0
.end method

.method public getTvOriginalImage()Landroid/widget/TextView;
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->tvOriginalImage:Landroid/widget/TextView;

    return-object v0
.end method

.method public getUriOriginalImage()Landroid/net/Uri;
    .locals 1

    .line 226
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->uriOriginalImage:Landroid/net/Uri;

    return-object v0
.end method

.method public setTvOriginalImage(Landroid/widget/TextView;)V
    .locals 0

    .line 222
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->tvOriginalImage:Landroid/widget/TextView;

    return-void
.end method

.method public setUriOriginalImage(Landroid/net/Uri;)V
    .locals 0

    .line 230
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogChooseImage;->uriOriginalImage:Landroid/net/Uri;

    return-void
.end method
