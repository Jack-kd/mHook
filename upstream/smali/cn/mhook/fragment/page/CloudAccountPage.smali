.class public Lcn/mhook/fragment/page/CloudAccountPage;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# instance fields
.field private btnVipRedeem:Landroid/widget/TextView;

.field private etCode:Landroid/widget/EditText;

.field private etPwd:Landroid/widget/EditText;

.field private etUser:Landroid/widget/EditText;

.field private etVipCode:Landroid/widget/EditText;

.field private final host:Landroid/app/Activity;

.field private ivVipBadge:Landroid/widget/ImageView;

.field private loginBox:Landroid/view/View;

.field private final root:Landroid/view/View;

.field private tvCredits:Landroid/widget/TextView;

.field private tvMsg:Landroid/widget/TextView;

.field private tvMsgUser:Landroid/widget/TextView;

.field private tvRole:Landroid/widget/TextView;

.field private tvUser:Landroid/widget/TextView;

.field private tvVipNote:Landroid/widget/TextView;

.field private tvVipState:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;

.field private userBox:Landroid/view/View;


# direct methods
.method static bridge synthetic -$$Nest$fgetbtnVipRedeem(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->btnVipRedeem:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetCode(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->etCode:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetPwd(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->etPwd:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetVipCode(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->etVipCode:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvCredits(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvCredits:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvUser(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvUser:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdoLogin(Lcn/mhook/fragment/page/CloudAccountPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudAccountPage;->doLogin()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoRedeem(Lcn/mhook/fragment/page/CloudAccountPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudAccountPage;->doRedeem()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoRedeemVip(Lcn/mhook/fragment/page/CloudAccountPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudAccountPage;->doRedeemVip()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpwdMsg(Lcn/mhook/fragment/page/CloudAccountPage;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/fragment/page/CloudAccountPage;->pwdMsg(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshMe(Lcn/mhook/fragment/page/CloudAccountPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudAccountPage;->refreshMe()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrender(Lcn/mhook/fragment/page/CloudAccountPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudAccountPage;->render()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetBusy(Lcn/mhook/fragment/page/CloudAccountPage;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/fragment/page/CloudAccountPage;->setBusy(ZLjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetRole(Lcn/mhook/fragment/page/CloudAccountPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/CloudAccountPage;->setRole(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowChangePwd(Lcn/mhook/fragment/page/CloudAccountPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudAccountPage;->showChangePwd()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoast(Lcn/mhook/fragment/page/CloudAccountPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/CloudAccountPage;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoastUser(Lcn/mhook/fragment/page/CloudAccountPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/CloudAccountPage;->toastUser(Ljava/lang/String;)V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 2

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->ui:Landroid/os/Handler;

    .line 53
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    .line 54
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$layout;->page_cloud_account:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    return-void
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/CloudAccountPage;
    .locals 1

    .line 47
    new-instance v0, Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-direct {v0, p0, p1}, Lcn/mhook/fragment/page/CloudAccountPage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 48
    invoke-direct {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->initViews()V

    return-object v0
.end method

.method private doLogin()V
    .locals 4

    .line 276
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->etUser:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 277
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->etPwd:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 278
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 282
    invoke-direct {p0, v2}, Lcn/mhook/fragment/page/CloudAccountPage;->toast(Ljava/lang/String;)V

    const/4 v2, 0x1

    .line 283
    const-string/jumbo v3, "\u767b\u5f55\u4e2d\u2026"

    invoke-direct {p0, v2, v3}, Lcn/mhook/fragment/page/CloudAccountPage;->setBusy(ZLjava/lang/String;)V

    .line 284
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcn/mhook/fragment/page/CloudAccountPage$9;

    invoke-direct {v3, p0, v0, v1}, Lcn/mhook/fragment/page/CloudAccountPage$9;-><init>(Lcn/mhook/fragment/page/CloudAccountPage;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 311
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void

    .line 279
    :cond_1
    :goto_0
    const-string/jumbo v0, "\u8bf7\u586b\u5199\u7528\u6237\u540d\u548c\u5bc6\u7801"

    invoke-direct {p0, v0}, Lcn/mhook/fragment/page/CloudAccountPage;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private doRedeem()V
    .locals 3

    .line 388
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->etCode:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 389
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 390
    const-string/jumbo v0, "\u8bf7\u8f93\u5165\u5151\u6362\u7801"

    invoke-direct {p0, v0}, Lcn/mhook/fragment/page/CloudAccountPage;->toastUser(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 393
    invoke-direct {p0, v1}, Lcn/mhook/fragment/page/CloudAccountPage;->toastUser(Ljava/lang/String;)V

    .line 394
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/mhook/fragment/page/CloudAccountPage$11;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudAccountPage$11;-><init>(Lcn/mhook/fragment/page/CloudAccountPage;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 418
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private doRedeemVip()V
    .locals 3

    .line 191
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->etVipCode:Landroid/widget/EditText;

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 192
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 193
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u8bf7\u8f93\u5165 VIP \u5361\u5bc6"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 196
    :cond_1
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->btnVipRedeem:Landroid/widget/TextView;

    if-eqz v1, :cond_2

    const/4 v2, 0x0

    .line 197
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 198
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->btnVipRedeem:Landroid/widget/TextView;

    const-string/jumbo v2, "\u5151\u6362\u4e2d"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    :cond_2
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/mhook/fragment/page/CloudAccountPage$7;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudAccountPage$7;-><init>(Lcn/mhook/fragment/page/CloudAccountPage;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 235
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private initViews()V
    .locals 2

    .line 67
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->cloud_login_box:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->loginBox:Landroid/view/View;

    .line 68
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->cloud_user_box:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->userBox:Landroid/view/View;

    .line 69
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->et_user:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->etUser:Landroid/widget/EditText;

    .line 70
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->et_pwd:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->etPwd:Landroid/widget/EditText;

    .line 71
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->et_code:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->etCode:Landroid/widget/EditText;

    .line 72
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_msg:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvMsg:Landroid/widget/TextView;

    .line 73
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_msg_user:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvMsgUser:Landroid/widget/TextView;

    .line 74
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_user:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvUser:Landroid/widget/TextView;

    .line 75
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_role:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvRole:Landroid/widget/TextView;

    .line 76
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_credits:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvCredits:Landroid/widget/TextView;

    .line 77
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->iv_vip_badge:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->ivVipBadge:Landroid/widget/ImageView;

    .line 78
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_vip_state:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvVipState:Landroid/widget/TextView;

    .line 79
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_vip_note:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvVipNote:Landroid/widget/TextView;

    .line 80
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->et_vip_code:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->etVipCode:Landroid/widget/EditText;

    .line 81
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_vip_redeem:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->btnVipRedeem:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 83
    new-instance v1, Lcn/mhook/fragment/page/CloudAccountPage$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudAccountPage$1;-><init>(Lcn/mhook/fragment/page/CloudAccountPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_login:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudAccountPage$2;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudAccountPage$2;-><init>(Lcn/mhook/fragment/page/CloudAccountPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_redeem:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudAccountPage$3;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudAccountPage$3;-><init>(Lcn/mhook/fragment/page/CloudAccountPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_logout:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudAccountPage$4;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudAccountPage$4;-><init>(Lcn/mhook/fragment/page/CloudAccountPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_pwd:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudAccountPage$5;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudAccountPage$5;-><init>(Lcn/mhook/fragment/page/CloudAccountPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_register:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudAccountPage$6;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudAccountPage$6;-><init>(Lcn/mhook/fragment/page/CloudAccountPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudAccountPage;->render()V

    return-void
.end method

.method private pwdMsg(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    if-nez p2, :cond_1

    const/16 v0, 0x8

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 381
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p2, :cond_2

    .line 383
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private refreshMe()V
    .locals 2

    .line 246
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/fragment/page/CloudAccountPage$8;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudAccountPage$8;-><init>(Lcn/mhook/fragment/page/CloudAccountPage;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 272
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private render()V
    .locals 5

    .line 143
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result v0

    .line 144
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->loginBox:Landroid/view/View;

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 145
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->userBox:Landroid/view/View;

    if-eqz v0, :cond_1

    move v2, v3

    :cond_1
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    if-nez v0, :cond_2

    return-void

    .line 149
    :cond_2
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvUser:Landroid/widget/TextView;

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-static {v1}, Lcn/mhook/cloud/CloudApi;->userName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 150
    invoke-direct {p0, v0}, Lcn/mhook/fragment/page/CloudAccountPage;->setRole(Ljava/lang/String;)V

    .line 151
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvCredits:Landroid/widget/TextView;

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-static {v1}, Lcn/mhook/cloud/CloudApi;->credits(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudAccountPage;->renderVip()V

    return-void
.end method

.method private renderVip()V
    .locals 4

    .line 173
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->vipActive(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 174
    :goto_0
    iget-object v2, p0, Lcn/mhook/fragment/page/CloudAccountPage;->ivVipBadge:Landroid/widget/ImageView;

    if-eqz v2, :cond_2

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/16 v1, 0x8

    .line 175
    :goto_1
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 177
    :cond_2
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvVipState:Landroid/widget/TextView;

    if-eqz v1, :cond_5

    if-eqz v0, :cond_3

    .line 178
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "VIP \u4f1a\u5458 \u00b7 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-static {v3}, Lcn/mhook/cloud/CloudApi;->vipText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_3
    const-string/jumbo v2, "\u672a\u5f00\u901a\u4f1a\u5458"

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvVipState:Landroid/widget/TextView;

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v0, :cond_4

    .line 180
    sget v3, Lcn/mhook/mhook/R$color;->md_primary:I

    goto :goto_3

    :cond_4
    sget v3, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    .line 179
    :goto_3
    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 182
    :cond_5
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvVipNote:Landroid/widget/TextView;

    if-eqz v1, :cond_7

    if-eqz v0, :cond_6

    .line 184
    const-string/jumbo v0, "\u7eed\u8d39\u65f6\u957f\u53ef\u53e0\u52a0\uff1b\u4f1a\u5458\u671f\u95f4\u4e91\u8131\u58f3 / \u538b\u6d4b\u7684\u79ef\u5206\u95e8\u69db\u6309\u670d\u52a1\u7aef\u7b56\u7565\u51cf\u514d"

    goto :goto_4

    .line 185
    :cond_6
    const-string/jumbo v0, "\u8f93\u5165 VIP \u5361\u5bc6\u5f00\u901a / \u7eed\u8d39\uff0c\u7eed\u8d39\u65f6\u957f\u53ef\u53e0\u52a0"

    .line 183
    :goto_4
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_7
    return-void
.end method

.method private setBusy(ZLjava/lang/String;)V
    .locals 2

    .line 422
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_login:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    xor-int/lit8 v1, p1, 0x1

    .line 423
    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 424
    check-cast v0, Landroid/widget/TextView;

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    const-string/jumbo p2, "\u767b\u5f55"

    :goto_0
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setRole(Ljava/lang/String;)V
    .locals 1

    .line 157
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvRole:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 160
    :cond_0
    const-string v0, "admin"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 161
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvRole:Landroid/widget/TextView;

    const-string/jumbo v0, "\u7ba1\u7406\u5458"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 164
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "client"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 165
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvRole:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 168
    :cond_2
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvRole:Landroid/widget/TextView;

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->vipActive(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "VIP \u4f1a\u5458"

    goto :goto_0

    :cond_3
    const-string/jumbo v0, "\u666e\u901a\u7528\u6237"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showChangePwd()V
    .locals 11

    .line 316
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$layout;->dialog_change_pwd:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 317
    sget v1, Lcn/mhook/mhook/R$id;->et_old:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/widget/EditText;

    .line 318
    sget v1, Lcn/mhook/mhook/R$id;->et_new:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroid/widget/EditText;

    .line 319
    sget v1, Lcn/mhook/mhook/R$id;->et_new2:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Landroid/widget/EditText;

    .line 320
    sget v1, Lcn/mhook/mhook/R$id;->tv_pwd_msg:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    .line 322
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v2, "\u4fee\u6539\u5bc6\u7801"

    .line 323
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 324
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    .line 325
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u4fdd\u5b58"

    .line 326
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 327
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v10

    .line 328
    invoke-virtual {v10}, Landroid/app/AlertDialog;->show()V

    const/4 v0, -0x1

    .line 329
    invoke-virtual {v10, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v4, Lcn/mhook/fragment/page/CloudAccountPage$10;

    move-object v5, p0

    invoke-direct/range {v4 .. v10}, Lcn/mhook/fragment/page/CloudAccountPage$10;-><init>(Lcn/mhook/fragment/page/CloudAccountPage;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/app/AlertDialog;)V

    .line 330
    invoke-virtual {v0, v4}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .locals 2

    .line 428
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvMsg:Landroid/widget/TextView;

    if-nez p1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p1, :cond_1

    .line 430
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvMsg:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method private toastUser(Ljava/lang/String;)V
    .locals 2

    .line 435
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvMsgUser:Landroid/widget/TextView;

    if-nez p1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p1, :cond_1

    .line 437
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->tvMsgUser:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 59
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->root:Landroid/view/View;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onShow()V
    .locals 1

    .line 240
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage;->host:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 241
    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudAccountPage;->refreshMe()V

    :cond_0
    return-void
.end method
