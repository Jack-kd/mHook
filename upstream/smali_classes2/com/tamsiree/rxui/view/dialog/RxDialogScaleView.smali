.class public Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;
.super Lcom/tamsiree/rxui/view/dialog/RxDialog;
.source "RxDialogScaleView.java"


# instance fields
.field private fileAssetName:Ljava/lang/String;

.field private fileBitmap:Landroid/graphics/Bitmap;

.field private filePath:Ljava/lang/String;

.field private fileUri:Landroid/net/Uri;

.field private mRxScaleImageView:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

.field private maxScale:I

.field private resId:I


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x64

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    .line 38
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 32
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x64

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    .line 33
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;FI)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;FI)V

    const/16 p1, 0x64

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    .line 81
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;I)V

    const/16 p1, 0x64

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    .line 70
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->initView()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IZ)V
    .locals 0

    .line 55
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x64

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    .line 56
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->initView()V

    if-eqz p3, :cond_0

    .line 58
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->setImage(I)V

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 63
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x64

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    .line 64
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->initView()V

    .line 65
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->setImage(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 0

    .line 49
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x64

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    .line 50
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->initView()V

    .line 51
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->setImage(Landroid/net/Uri;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x64

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    .line 44
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->initView()V

    .line 45
    invoke-virtual {p0, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->setImage(Ljava/lang/String;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;ZLandroid/content/DialogInterface$OnCancelListener;)V

    const/16 p1, 0x64

    .line 29
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    .line 75
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->initView()V

    return-void
.end method

.method private initView()V
    .locals 3

    .line 114
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$layout;->dialog_scaleview:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 115
    sget v1, Lcom/tamsiree/rxui/R$id;->rx_scale_view:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    iput-object v1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->mRxScaleImageView:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    .line 116
    iget v2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setMaxScale(F)V

    .line 117
    sget v1, Lcom/tamsiree/rxui/R$id;->iv_close:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 118
    new-instance v2, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView$1;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView$1;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->setFullScreen()V

    .line 125
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->setContentView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getFileAssetName()Ljava/lang/String;
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->fileAssetName:Ljava/lang/String;

    return-object v0
.end method

.method public getFileBitmap()Landroid/graphics/Bitmap;
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->fileBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public getFilePath()Ljava/lang/String;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->filePath:Ljava/lang/String;

    return-object v0
.end method

.method public getFileUri()Landroid/net/Uri;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->fileUri:Landroid/net/Uri;

    return-object v0
.end method

.method public getMaxScale()I
    .locals 1

    .line 129
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    return v0
.end method

.method public getResId()I
    .locals 1

    .line 154
    iget v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->resId:I

    return v0
.end method

.method public getRxScaleImageView()Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->mRxScaleImageView:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    return-object v0
.end method

.method public setImage(I)V
    .locals 1

    .line 104
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->resId:I

    .line 105
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->mRxScaleImageView:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->newImageResource(I)Lcom/tamsiree/rxui/view/scaleimage/ImageSource;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;)V

    return-void
.end method

.method public setImage(Landroid/graphics/Bitmap;)V
    .locals 1

    .line 109
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->fileBitmap:Landroid/graphics/Bitmap;

    .line 110
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->mRxScaleImageView:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->bitmap(Landroid/graphics/Bitmap;)Lcom/tamsiree/rxui/view/scaleimage/ImageSource;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;)V

    return-void
.end method

.method public setImage(Landroid/net/Uri;)V
    .locals 1

    .line 99
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->fileUri:Landroid/net/Uri;

    .line 100
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->mRxScaleImageView:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->uri(Landroid/net/Uri;)Lcom/tamsiree/rxui/view/scaleimage/ImageSource;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;)V

    return-void
.end method

.method public setImage(Ljava/lang/String;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 90
    iget-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->fileAssetName:Ljava/lang/String;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->fileAssetName:Ljava/lang/String;

    .line 91
    iget-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->mRxScaleImageView:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->asset(Ljava/lang/String;)Lcom/tamsiree/rxui/view/scaleimage/ImageSource;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;)V

    return-void

    .line 93
    :cond_0
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->filePath:Ljava/lang/String;

    .line 94
    iget-object p2, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->mRxScaleImageView:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/ImageSource;->uri(Ljava/lang/String;)Lcom/tamsiree/rxui/view/scaleimage/ImageSource;

    move-result-object p1

    invoke-virtual {p2, p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setImage(Lcom/tamsiree/rxui/view/scaleimage/ImageSource;)V

    return-void
.end method

.method public setMaxScale(I)V
    .locals 0

    .line 133
    iput p1, p0, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->maxScale:I

    .line 134
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogScaleView;->initView()V

    return-void
.end method
