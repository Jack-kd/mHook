.class public Lcn/mhook/fragment/page/CloudRegisterPage;
.super Ljava/lang/Object;
.source "CloudRegisterPage.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# instance fields
.field private etCode:Landroid/widget/EditText;

.field private etName:Landroid/widget/EditText;

.field private etPwd:Landroid/widget/EditText;

.field private etPwd2:Landroid/widget/EditText;

.field private final host:Landroid/app/Activity;

.field private pwBar:Landroid/widget/ProgressBar;

.field private final root:Landroid/view/View;

.field private tvCodeHint:Landroid/widget/TextView;

.field private tvMsg:Landroid/widget/TextView;

.field private tvPwHint:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgetetCode(Lcn/mhook/fragment/page/CloudRegisterPage;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etCode:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lcn/mhook/fragment/page/CloudRegisterPage;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->host:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lcn/mhook/fragment/page/CloudRegisterPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mapplyPwStrength(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/CloudRegisterPage;->applyPwStrength(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckInvite(Lcn/mhook/fragment/page/CloudRegisterPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudRegisterPage;->checkInvite()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoRegister(Lcn/mhook/fragment/page/CloudRegisterPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudRegisterPage;->doRegister()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhintCode(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/fragment/page/CloudRegisterPage;->hintCode(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmsg(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/CloudRegisterPage;->msg(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetBusy(Lcn/mhook/fragment/page/CloudRegisterPage;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/CloudRegisterPage;->setBusy(Z)V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->ui:Landroid/os/Handler;

    .line 49
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->host:Landroid/app/Activity;

    .line 50
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$layout;->page_cloud_register:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    return-void
.end method

.method private applyPwStrength(Ljava/lang/String;)V
    .locals 6

    .line 138
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->pwBar:Landroid/widget/ProgressBar;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvPwHint:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 141
    :cond_0
    const-string/jumbo v0, "\u81f3\u5c11 6 \u4f4d"

    const/4 v1, 0x0

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    goto/16 :goto_2

    .line 148
    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x6

    const/4 v4, 0x1

    if-lt v2, v3, :cond_2

    move v1, v4

    .line 151
    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v5, 0xa

    if-lt v2, v5, :cond_3

    add-int/lit8 v1, v1, 0x1

    .line 154
    :cond_3
    const-string v2, ".*[a-z].*"

    invoke-virtual {p1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    const-string v2, ".*[A-Z].*"

    invoke-virtual {p1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    add-int/lit8 v1, v1, 0x1

    .line 157
    :cond_4
    const-string v2, ".*\\d.*"

    invoke-virtual {p1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    add-int/lit8 v1, v1, 0x1

    .line 160
    :cond_5
    const-string v2, ".*[^\\w\\s].*"

    invoke-virtual {p1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    add-int/lit8 v1, v1, 0x1

    :cond_6
    const/4 v2, 0x4

    .line 163
    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 164
    iget-object v2, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->pwBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    if-ne v1, v4, :cond_7

    .line 169
    sget v1, Lcn/mhook/mhook/R$color;->md_danger:I

    .line 170
    const-string/jumbo v2, "\u5f88\u5f31"

    goto :goto_0

    :cond_7
    const/4 v2, 0x2

    if-ne v1, v2, :cond_8

    .line 172
    sget v1, Lcn/mhook/mhook/R$color;->md_warning:I

    .line 173
    const-string/jumbo v2, "\u4e00\u822c"

    goto :goto_0

    :cond_8
    const/4 v2, 0x3

    if-ne v1, v2, :cond_9

    .line 175
    sget v1, Lcn/mhook/mhook/R$color;->md_success:I

    .line 176
    const-string/jumbo v2, "\u4e0d\u9519"

    goto :goto_0

    .line 178
    :cond_9
    sget v1, Lcn/mhook/mhook/R$color;->md_success:I

    .line 179
    const-string/jumbo v2, "\u5f88\u5f3a"

    .line 182
    :goto_0
    iget-object v4, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->pwBar:Landroid/widget/ProgressBar;

    iget-object v5, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->host:Landroid/app/Activity;

    .line 183
    invoke-virtual {v5}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    .line 182
    invoke-static {v5}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 185
    iget-object v4, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvPwHint:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v5, v3, :cond_a

    goto :goto_1

    :cond_a
    move-object v0, v2

    :goto_1
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 186
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvPwHint:Landroid/widget/TextView;

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->host:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 187
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-ge p1, v3, :cond_b

    sget v1, Lcn/mhook/mhook/R$color;->md_danger:I

    .line 186
    :cond_b
    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 142
    :cond_c
    :goto_2
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->pwBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 143
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvPwHint:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvPwHint:Landroid/widget/TextView;

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_d
    :goto_3
    return-void
.end method

.method private checkInvite()V
    .locals 3

    .line 192
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etCode:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->normInvite(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 193
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x10

    if-eq v1, v2, :cond_1

    .line 194
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 195
    const-string/jumbo v0, "\u9080\u8bf7\u7801\u9700\u8981 16 \u4f4d"

    sget v1, Lcn/mhook/mhook/R$color;->md_danger:I

    invoke-direct {p0, v0, v1}, Lcn/mhook/fragment/page/CloudRegisterPage;->hintCode(Ljava/lang/String;I)V

    :cond_0
    return-void

    .line 199
    :cond_1
    const-string/jumbo v1, "\u68c0\u67e5\u4e2d\u2026"

    sget v2, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-direct {p0, v1, v2}, Lcn/mhook/fragment/page/CloudRegisterPage;->hintCode(Ljava/lang/String;I)V

    .line 200
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/mhook/fragment/page/CloudRegisterPage$6;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudRegisterPage$6;-><init>(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 229
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/CloudRegisterPage;
    .locals 1

    .line 43
    new-instance v0, Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-direct {v0, p0, p1}, Lcn/mhook/fragment/page/CloudRegisterPage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 44
    invoke-direct {v0}, Lcn/mhook/fragment/page/CloudRegisterPage;->initViews()V

    return-object v0
.end method

.method private doRegister()V
    .locals 6

    .line 233
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etCode:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->normInvite(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 234
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etName:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 235
    iget-object v2, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etPwd:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    .line 236
    iget-object v3, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etPwd2:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 237
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0x10

    if-eq v4, v5, :cond_0

    .line 238
    const-string/jumbo v0, "\u9080\u8bf7\u7801\u9700\u8981 16 \u4f4d"

    invoke-direct {p0, v0}, Lcn/mhook/fragment/page/CloudRegisterPage;->msg(Ljava/lang/String;)V

    return-void

    .line 241
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 242
    const-string/jumbo v0, "\u8bf7\u586b\u5199\u7528\u6237\u540d"

    invoke-direct {p0, v0}, Lcn/mhook/fragment/page/CloudRegisterPage;->msg(Ljava/lang/String;)V

    return-void

    .line 245
    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x6

    if-ge v4, v5, :cond_2

    .line 246
    const-string/jumbo v0, "\u5bc6\u7801\u81f3\u5c11 6 \u4f4d"

    invoke-direct {p0, v0}, Lcn/mhook/fragment/page/CloudRegisterPage;->msg(Ljava/lang/String;)V

    return-void

    .line 249
    :cond_2
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 250
    const-string/jumbo v0, "\u4e24\u6b21\u8f93\u5165\u7684\u5bc6\u7801\u4e0d\u4e00\u81f4"

    invoke-direct {p0, v0}, Lcn/mhook/fragment/page/CloudRegisterPage;->msg(Ljava/lang/String;)V

    return-void

    :cond_3
    const/4 v3, 0x0

    .line 253
    invoke-direct {p0, v3}, Lcn/mhook/fragment/page/CloudRegisterPage;->msg(Ljava/lang/String;)V

    const/4 v3, 0x1

    .line 254
    invoke-direct {p0, v3}, Lcn/mhook/fragment/page/CloudRegisterPage;->setBusy(Z)V

    .line 255
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lcn/mhook/fragment/page/CloudRegisterPage$7;

    invoke-direct {v4, p0, v0, v1, v2}, Lcn/mhook/fragment/page/CloudRegisterPage$7;-><init>(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 281
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private hintCode(Ljava/lang/String;I)V
    .locals 2

    if-nez p1, :cond_0

    .line 292
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvCodeHint:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 295
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvCodeHint:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 296
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvCodeHint:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p2, :cond_1

    .line 298
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvCodeHint:Landroid/widget/TextView;

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1
    return-void
.end method

.method private initViews()V
    .locals 2

    .line 63
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->et_code:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etCode:Landroid/widget/EditText;

    .line 64
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->et_name:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etName:Landroid/widget/EditText;

    .line 65
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->et_pwd:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etPwd:Landroid/widget/EditText;

    .line 66
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->et_pwd2:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etPwd2:Landroid/widget/EditText;

    .line 67
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_code_hint:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvCodeHint:Landroid/widget/TextView;

    .line 68
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_msg:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvMsg:Landroid/widget/TextView;

    .line 69
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->pw_bar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->pwBar:Landroid/widget/ProgressBar;

    .line 70
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_pw_hint:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvPwHint:Landroid/widget/TextView;

    .line 72
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etCode:Landroid/widget/EditText;

    new-instance v1, Lcn/mhook/fragment/page/CloudRegisterPage$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudRegisterPage$1;-><init>(Lcn/mhook/fragment/page/CloudRegisterPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 95
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etCode:Landroid/widget/EditText;

    new-instance v1, Lcn/mhook/fragment/page/CloudRegisterPage$2;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudRegisterPage$2;-><init>(Lcn/mhook/fragment/page/CloudRegisterPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 104
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->etPwd:Landroid/widget/EditText;

    new-instance v1, Lcn/mhook/fragment/page/CloudRegisterPage$3;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudRegisterPage$3;-><init>(Lcn/mhook/fragment/page/CloudRegisterPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 119
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_register:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudRegisterPage$4;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudRegisterPage$4;-><init>(Lcn/mhook/fragment/page/CloudRegisterPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_to_login:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudRegisterPage$5;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudRegisterPage$5;-><init>(Lcn/mhook/fragment/page/CloudRegisterPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private msg(Ljava/lang/String;)V
    .locals 2

    .line 303
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvMsg:Landroid/widget/TextView;

    if-nez p1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p1, :cond_1

    .line 305
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->tvMsg:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method private setBusy(Z)V
    .locals 2

    .line 285
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_register:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    xor-int/lit8 v1, p1, 0x1

    .line 286
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    if-eqz p1, :cond_0

    .line 287
    const-string/jumbo p1, "\u6ce8\u518c\u4e2d\u2026"

    goto :goto_0

    :cond_0
    const-string/jumbo p1, "\u6ce8\u518c\u5e76\u767b\u5f55"

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 55
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage;->root:Landroid/view/View;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method
