.class public Lcn/mhook/fragment/page/SoDumpPage;
.super Ljava/lang/Object;
.source "SoDumpPage.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# static fields
.field private static final REQ_PICK:I = 0x2332


# instance fields
.field private btnStart:Landroid/view/View;

.field private btnStop:Landroid/view/View;

.field private volatile cancel:Z

.field private cbDex:Landroid/widget/CheckBox;

.field private cbRepair:Landroid/widget/CheckBox;

.field private cbSo:Landroid/widget/CheckBox;

.field private final host:Landroid/app/Activity;

.field private pb:Landroid/widget/ProgressBar;

.field private pkg:Ljava/lang/String;

.field private final root:Landroid/view/View;

.field private volatile running:Z

.field private tvLog:Landroid/widget/TextView;

.field private tvStatus:Landroid/widget/TextView;

.field private tvTarget:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgetcancel(Lcn/mhook/fragment/page/SoDumpPage;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/fragment/page/SoDumpPage;->cancel:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/SoDumpPage;->host:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpb(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/widget/ProgressBar;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/SoDumpPage;->pb:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrunning(Lcn/mhook/fragment/page/SoDumpPage;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/fragment/page/SoDumpPage;->running:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettvStatus(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/SoDumpPage;->tvStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lcn/mhook/fragment/page/SoDumpPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/SoDumpPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcancel(Lcn/mhook/fragment/page/SoDumpPage;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/fragment/page/SoDumpPage;->cancel:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrunning(Lcn/mhook/fragment/page/SoDumpPage;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/fragment/page/SoDumpPage;->running:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mappend(Lcn/mhook/fragment/page/SoDumpPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/SoDumpPage;->append(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetButtonsEnabled(Lcn/mhook/fragment/page/SoDumpPage;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/SoDumpPage;->setButtonsEnabled(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstart(Lcn/mhook/fragment/page/SoDumpPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/SoDumpPage;->start()V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 2

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->ui:Landroid/os/Handler;

    .line 55
    iput-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage;->host:Landroid/app/Activity;

    .line 56
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$layout;->page_sodump:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    return-void
.end method

.method private append(Ljava/lang/String;)V
    .locals 4

    if-nez p1, :cond_0

    return-void

    .line 220
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->tvLog:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 221
    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/16 v2, 0x2ee0

    if-le v1, v2, :cond_1

    .line 222
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage;->tvLog:Landroid/widget/TextView;

    const/4 v2, 0x0

    const/16 v3, 0xfa0

    invoke-interface {v0, v2, v3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 224
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->tvLog:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/SoDumpPage;
    .locals 1

    .line 49
    new-instance v0, Lcn/mhook/fragment/page/SoDumpPage;

    invoke-direct {v0, p0, p1}, Lcn/mhook/fragment/page/SoDumpPage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 50
    invoke-direct {v0}, Lcn/mhook/fragment/page/SoDumpPage;->initViews()V

    return-object v0
.end method

.method private initViews()V
    .locals 2

    .line 76
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_target:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->tvTarget:Landroid/widget/TextView;

    .line 77
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_status:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->tvStatus:Landroid/widget/TextView;

    .line 78
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_log:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->tvLog:Landroid/widget/TextView;

    .line 79
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->pb:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->pb:Landroid/widget/ProgressBar;

    .line 80
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_start:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->btnStart:Landroid/view/View;

    .line 81
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_stop:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->btnStop:Landroid/view/View;

    .line 82
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->cb_so:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->cbSo:Landroid/widget/CheckBox;

    .line 83
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->cb_dex:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->cbDex:Landroid/widget/CheckBox;

    .line 84
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->cb_repair:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/CheckBox;

    iput-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->cbRepair:Landroid/widget/CheckBox;

    .line 86
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_pick:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/SoDumpPage$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/SoDumpPage$1;-><init>(Lcn/mhook/fragment/page/SoDumpPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->btnStart:Landroid/view/View;

    new-instance v1, Lcn/mhook/fragment/page/SoDumpPage$2;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/SoDumpPage$2;-><init>(Lcn/mhook/fragment/page/SoDumpPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->btnStop:Landroid/view/View;

    new-instance v1, Lcn/mhook/fragment/page/SoDumpPage$3;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/SoDumpPage$3;-><init>(Lcn/mhook/fragment/page/SoDumpPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 116
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->cbDex:Landroid/widget/CheckBox;

    new-instance v1, Lcn/mhook/fragment/page/SoDumpPage$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/SoDumpPage$$ExternalSyntheticLambda0;-><init>(Lcn/mhook/fragment/page/SoDumpPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method private setButtonsEnabled(Z)V
    .locals 4

    .line 228
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->btnStart:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 229
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->btnStart:Landroid/view/View;

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f000000    # 0.5f

    if-eqz p1, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    .line 230
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->btnStop:Landroid/view/View;

    xor-int/lit8 v3, p1, 0x1

    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 231
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->btnStop:Landroid/view/View;

    if-eqz p1, :cond_1

    move v1, v2

    :cond_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 232
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_pick:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method private start()V
    .locals 4

    .line 125
    iget-boolean v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 128
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->pkg:Ljava/lang/String;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 132
    :cond_1
    new-instance v0, Lcn/mhook/sodump/SoDumpRunner$Config;

    invoke-direct {v0}, Lcn/mhook/sodump/SoDumpRunner$Config;-><init>()V

    .line 133
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage;->pkg:Ljava/lang/String;

    iput-object v1, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->pkg:Ljava/lang/String;

    .line 134
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage;->cbSo:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    iput-boolean v1, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->so:Z

    .line 135
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage;->cbDex:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    iput-boolean v1, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->dex:Z

    .line 136
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage;->cbDex:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage;->cbRepair:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    move v1, v3

    :goto_0
    iput-boolean v1, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->repair:Z

    .line 137
    iget-boolean v1, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->so:Z

    if-nez v1, :cond_3

    iget-boolean v1, v0, Lcn/mhook/sodump/SoDumpRunner$Config;->dex:Z

    if-nez v1, :cond_3

    .line 138
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u81f3\u5c11\u5f00\u542f\u4e00\u4e2a\u6a21\u5f0f"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 142
    :cond_3
    iput-boolean v2, p0, Lcn/mhook/fragment/page/SoDumpPage;->running:Z

    .line 143
    iput-boolean v3, p0, Lcn/mhook/fragment/page/SoDumpPage;->cancel:Z

    .line 144
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage;->tvLog:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 145
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage;->pb:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 146
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage;->pb:Landroid/widget/ProgressBar;

    invoke-virtual {v1, v3}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 147
    iget-object v1, p0, Lcn/mhook/fragment/page/SoDumpPage;->tvStatus:Landroid/widget/TextView;

    const-string/jumbo v2, "\u51c6\u5907\u4e2d\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 148
    invoke-direct {p0, v3}, Lcn/mhook/fragment/page/SoDumpPage;->setButtonsEnabled(Z)V

    .line 150
    new-instance v1, Lcn/mhook/fragment/page/SoDumpPage$4;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/SoDumpPage$4;-><init>(Lcn/mhook/fragment/page/SoDumpPage;)V

    invoke-static {v1}, Lcn/mhook/sodump/SoDumpHook;->set(Lcn/mhook/sodump/SoDumpHook$Listener;)V

    .line 179
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/mhook/fragment/page/SoDumpPage$5;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/SoDumpPage$5;-><init>(Lcn/mhook/fragment/page/SoDumpPage;Lcn/mhook/sodump/SoDumpRunner$Config;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 213
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void

    .line 129
    :cond_4
    :goto_1
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u8bf7\u5148\u9009\u62e9\u76ee\u6807\u5e94\u7528"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 61
    iget-object v0, p0, Lcn/mhook/fragment/page/SoDumpPage;->root:Landroid/view/View;

    return-object v0
.end method

.method synthetic lambda$initViews$0$cn-mhook-fragment-page-SoDumpPage(Landroid/widget/CompoundButton;Z)V
    .locals 0

    .line 117
    iget-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage;->cbRepair:Landroid/widget/CheckBox;

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setEnabled(Z)V

    if-nez p2, :cond_0

    .line 119
    iget-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage;->cbRepair:Landroid/widget/CheckBox;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    :cond_0
    return-void
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x2332

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    .line 67
    const-string p1, "pkg"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 68
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    .line 69
    iput-object p1, p0, Lcn/mhook/fragment/page/SoDumpPage;->pkg:Ljava/lang/String;

    .line 70
    iget-object p2, p0, Lcn/mhook/fragment/page/SoDumpPage;->tvTarget:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method
