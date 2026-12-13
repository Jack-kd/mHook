.class public Lcom/tamsiree/rxui/view/dialog/RxDialogTool;
.super Ljava/lang/Object;
.source "RxDialogTool.java"


# static fields
.field private static mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

.field private static mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static initDialogExport(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const/16 v0, 0x96

    .line 198
    invoke-static {p0, v0}, Lcom/tamsiree/rxkit/RxVibrateTool;->vibrateOnce(Landroid/content/Context;I)V

    .line 199
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;

    sget v1, Lcom/tamsiree/rxui/R$style;->PushUpInDialogThem:I

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;-><init>(Landroid/content/Context;I)V

    .line 200
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->getTitleView()Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 201
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->getTitleView()Landroid/widget/TextView;

    move-result-object v1

    const-string v2, "\u6570\u636e\u5bfc\u51fa\u76ee\u5f55"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->setContent(Ljava/lang/String;)V

    .line 203
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->getContentView()Landroid/widget/TextView;

    move-result-object p1

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 204
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->getSureView()Landroid/widget/TextView;

    move-result-object p1

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 205
    const-string p1, "\u786e\u5b9a"

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->setCancel(Ljava/lang/String;)V

    .line 206
    new-instance p1, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$3;

    invoke-direct {p1, p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$3;-><init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;)V

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->setCancelListener(Landroid/view/View$OnClickListener;)V

    const/4 p0, 0x0

    .line 213
    invoke-virtual {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->setCancelable(Z)V

    .line 214
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSureCancel;->show()V

    return-void
.end method

.method public static initDialogShowPicture(Landroid/content/Context;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/model/ModelPicture;",
            ">;)V"
        }
    .end annotation

    .line 218
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/RxDialog;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 219
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$layout;->dialog_show_picture:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 220
    sget v2, Lcom/tamsiree/rxui/R$id;->stackview_main:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    .line 221
    sget v3, Lcom/tamsiree/rxui/R$id;->button_container:I

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    .line 222
    sget v4, Lcom/tamsiree/rxui/R$id;->btn_Pre:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/Button;

    .line 223
    sget v5, Lcom/tamsiree/rxui/R$id;->btn_next:I

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/Button;

    .line 224
    new-instance v6, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$4;

    invoke-direct {v6, v3}, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$4;-><init>(Landroid/widget/LinearLayout;)V

    invoke-virtual {v2, v6}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setItemExpendListener(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ItemExpendListener;)V

    .line 230
    new-instance v3, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture;

    invoke-direct {v3, p0}, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture;-><init>(Landroid/content/Context;)V

    .line 231
    invoke-virtual {v2, v3}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setAdapter(Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;)V

    .line 233
    invoke-virtual {v3, p1}, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture;->updateData(Ljava/util/List;)V

    .line 235
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->setContentView(Landroid/view/View;)V

    .line 236
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->setFullScreen()V

    .line 238
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v1, 0x1

    const/4 v6, 0x0

    if-le p0, v1, :cond_0

    .line 239
    new-instance p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$5;

    invoke-direct {p0, v2}, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$5;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V

    invoke-virtual {v4, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 249
    new-instance p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$6;

    invoke-direct {p0, v2, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$6;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;Ljava/util/List;)V

    invoke-virtual {v5, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 259
    const-string p0, "\u4e0a\u4e00\u5f20"

    invoke-virtual {v4, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 260
    invoke-virtual {v5, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 261
    invoke-virtual {v4, v6}, Landroid/widget/Button;->setVisibility(I)V

    goto :goto_0

    .line 263
    :cond_0
    const-string p0, "\u786e\u5b9a"

    invoke-virtual {v4, p0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 264
    invoke-virtual {v4, v6}, Landroid/widget/Button;->setVisibility(I)V

    .line 265
    new-instance p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$7;

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$7;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialog;)V

    invoke-virtual {v4, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 p0, 0x8

    .line 271
    invoke-virtual {v5, p0}, Landroid/widget/Button;->setVisibility(I)V

    .line 273
    :goto_0
    invoke-virtual {v3, p1}, Lcom/tamsiree/rxui/adapter/AdapterCardViewModelPicture;->updateData(Ljava/util/List;)V

    .line 274
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->show()V

    return-void
.end method

.method public static initDialogSurePermission(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 150
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;-><init>(Landroid/content/Context;)V

    .line 151
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->getLogoView()Landroid/widget/ImageView;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 152
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->getTitleView()Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 153
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->setContent(Ljava/lang/String;)V

    .line 154
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->getContentView()Landroid/widget/TextView;

    move-result-object p1

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 155
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->getContentView()Landroid/widget/TextView;

    move-result-object p1

    sget v1, Lcom/tamsiree/rxui/R$color;->green_388e3c:I

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 156
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->getContentView()Landroid/widget/TextView;

    move-result-object p1

    const/16 v1, 0x11

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x0

    .line 157
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->setCanceledOnTouchOutside(Z)V

    .line 158
    new-instance p1, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$1;

    invoke-direct {p1, v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$1;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialogSure;Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->setSureListener(Landroid/view/View$OnClickListener;)V

    .line 165
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogSure;->show()V

    return-void
.end method

.method public static loading(Landroid/content/Context;)V
    .locals 2

    .line 100
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    if-eqz v0, :cond_0

    .line 101
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->cancel()V

    .line 103
    :cond_0
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    const/4 v1, 0x0

    .line 104
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setCanceledOnTouchOutside(Z)V

    .line 105
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setCancelable(Z)V

    .line 106
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    sget v1, Lcom/tamsiree/rxui/R$color;->lightseagreen:I

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setLoadingColor(I)V

    .line 107
    sget-object p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    const-string v0, "\u6b63\u5728\u8fdb\u884c\u64cd\u4f5c.."

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setLoadingText(Ljava/lang/CharSequence;)V

    .line 108
    sget-object p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->isShowing()Z

    move-result p0

    if-nez p0, :cond_1

    .line 109
    sget-object p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->show()V

    :cond_1
    return-void
.end method

.method public static loading(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 119
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    if-eqz v0, :cond_0

    .line 120
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->cancel()V

    .line 122
    :cond_0
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    const/4 v1, 0x0

    .line 123
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setCanceledOnTouchOutside(Z)V

    .line 124
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setCancelable(Z)V

    .line 125
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    sget v1, Lcom/tamsiree/rxui/R$color;->lightseagreen:I

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setLoadingColor(I)V

    .line 126
    sget-object p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setLoadingText(Ljava/lang/CharSequence;)V

    .line 127
    sget-object p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->isShowing()Z

    move-result p0

    if-nez p0, :cond_1

    .line 128
    sget-object p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->show()V

    :cond_1
    return-void
.end method

.method public static loadingCancel()V
    .locals 1

    .line 136
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoad:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    if-nez v0, :cond_0

    return-void

    .line 139
    :cond_0
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->cancel()V

    return-void
.end method

.method public static loadingHttp(Landroid/content/Context;)V
    .locals 2

    .line 47
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->cancel()V

    .line 50
    :cond_0
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    const/4 v1, 0x0

    .line 51
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setCanceledOnTouchOutside(Z)V

    .line 52
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setCancelable(Z)V

    .line 53
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    sget v1, Lcom/tamsiree/rxui/R$color;->lightseagreen:I

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setLoadingColor(I)V

    .line 54
    sget-object p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->isShowing()Z

    move-result p0

    if-nez p0, :cond_1

    .line 55
    sget-object p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->show()V

    :cond_1
    return-void
.end method

.method public static loadingHttp(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 65
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    if-eqz v0, :cond_0

    .line 66
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->cancel()V

    .line 68
    :cond_0
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    const/4 v1, 0x0

    .line 69
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setCanceledOnTouchOutside(Z)V

    .line 70
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setCancelable(Z)V

    .line 71
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setLoadingText(Ljava/lang/CharSequence;)V

    .line 72
    sget-object p1, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    sget v0, Lcom/tamsiree/rxui/R$color;->lightseagreen:I

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->setLoadingColor(I)V

    .line 73
    sget-object p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->isShowing()Z

    move-result p0

    if-nez p0, :cond_1

    .line 74
    sget-object p0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->show()V

    :cond_1
    return-void
.end method

.method public static loadingHttpCancel()V
    .locals 1

    .line 82
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    if-eqz v0, :cond_0

    .line 83
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->cancel()V

    :cond_0
    return-void
.end method

.method public static loadingHttpCancel(Ljava/lang/String;)V
    .locals 1

    .line 91
    sget-object v0, Lcom/tamsiree/rxui/view/dialog/RxDialogTool;->mDialogLoading:Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;

    if-eqz v0, :cond_0

    .line 92
    invoke-virtual {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialogLoading;->cancel(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static showBigImageView(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 3

    .line 175
    new-instance v0, Lcom/tamsiree/rxui/view/dialog/RxDialog;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;-><init>(Landroid/content/Context;)V

    .line 176
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    sget v1, Lcom/tamsiree/rxui/R$layout;->image:I

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p0

    .line 177
    new-instance v1, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$2;

    invoke-direct {v1, v0}, Lcom/tamsiree/rxui/view/dialog/RxDialogTool$2;-><init>(Lcom/tamsiree/rxui/view/dialog/RxDialog;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    sget v1, Lcom/tamsiree/rxui/R$id;->page_item:I

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 185
    invoke-virtual {v1, p1}, Landroid/widget/ImageView;->setImageURI(Landroid/net/Uri;)V

    .line 187
    invoke-virtual {v0, p0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->setContentView(Landroid/view/View;)V

    .line 188
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->show()V

    .line 189
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/RxDialog;->setFullScreen()V

    return-void
.end method
