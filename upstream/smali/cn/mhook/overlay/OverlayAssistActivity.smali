.class public Lcn/mhook/overlay/OverlayAssistActivity;
.super Landroid/app/Activity;
.source "OverlayAssistActivity.java"


# instance fields
.field private log:Landroid/widget/TextView;

.field private scroll:Landroid/widget/ScrollView;

.field private status:Landroid/widget/TextView;

.field private tvMaxLen:Landroid/widget/TextView;

.field private tvThreshold:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 3

    .line 151
    iget-object v0, p0, Lcn/mhook/overlay/OverlayAssistActivity;->log:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_0

    .line 154
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/mhook/overlay/OverlayAssistActivity;->log:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 155
    iget-object p1, p0, Lcn/mhook/overlay/OverlayAssistActivity;->scroll:Landroid/widget/ScrollView;

    if-eqz p1, :cond_1

    .line 156
    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda0;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private openAccessibility()V
    .locals 3

    .line 105
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.ACCESSIBILITY_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcn/mhook/overlay/OverlayAssistActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 107
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u65e0\u6cd5\u6253\u5f00\u65e0\u969c\u788d\u8bbe\u7f6e\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/overlay/OverlayAssistActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method private openOverlaySettings()V
    .locals 4

    const-string v0, "package:"

    .line 114
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 115
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 116
    invoke-virtual {p0, v1}, Lcn/mhook/overlay/OverlayAssistActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 118
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u65e0\u6cd5\u6253\u5f00\u60ac\u6d6e\u7a97\u8bbe\u7f6e\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/overlay/OverlayAssistActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method private refreshParams()V
    .locals 2

    .line 87
    iget-object v0, p0, Lcn/mhook/overlay/OverlayAssistActivity;->tvThreshold:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 88
    sget v1, Lcn/mhook/overlay/LineDetector;->threshold:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 90
    :cond_0
    iget-object v0, p0, Lcn/mhook/overlay/OverlayAssistActivity;->tvMaxLen:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 91
    sget v1, Lcn/mhook/overlay/LineDetector;->maxLen:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method private refreshStatus()V
    .locals 5

    .line 96
    invoke-static {}, Lcn/mhook/overlay/AssistService;->isConnected()Z

    move-result v0

    .line 97
    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->overlayAllowed(Landroid/content/Context;)Z

    move-result v1

    .line 98
    iget-object v2, p0, Lcn/mhook/overlay/OverlayAssistActivity;->status:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u65e0\u969c\u788d\u670d\u52a1\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz v0, :cond_0

    const-string/jumbo v0, "\u5df2\u5f00\u542f \u2705"

    goto :goto_0

    :cond_0
    const-string/jumbo v0, "\u672a\u5f00\u542f \u274c"

    :goto_0
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\u60ac\u6d6e\u7a97\u6743\u9650\uff1a"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v1, :cond_1

    .line 99
    const-string/jumbo v1, "\u5df2\u6388\u6743 \u2705"

    goto :goto_1

    :cond_1
    const-string/jumbo v1, "\u672a\u6388\u6743 \u274c"

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u72b6\u6001\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 100
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->isRunning()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string/jumbo v1, "\u8fd0\u884c\u4e2d"

    goto :goto_2

    :cond_2
    const-string/jumbo v1, "\u5df2\u505c\u6b62"

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 98
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private startAssist()V
    .locals 1

    .line 124
    invoke-static {}, Lcn/mhook/overlay/AssistService;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    .line 125
    const-string/jumbo v0, "\u8bf7\u5148\u5f00\u542f\u65e0\u969c\u788d\u670d\u52a1"

    invoke-direct {p0, v0}, Lcn/mhook/overlay/OverlayAssistActivity;->appendLog(Ljava/lang/String;)V

    .line 126
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->openAccessibility()V

    return-void

    .line 129
    :cond_0
    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->overlayAllowed(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 130
    const-string/jumbo v0, "\u8bf7\u5148\u6388\u6743\u60ac\u6d6e\u7a97\u6743\u9650"

    invoke-direct {p0, v0}, Lcn/mhook/overlay/OverlayAssistActivity;->appendLog(Ljava/lang/String;)V

    .line 131
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->openOverlaySettings()V

    return-void

    .line 134
    :cond_1
    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->start(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 135
    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->showPanel(Landroid/content/Context;)Z

    .line 136
    const-string/jumbo v0, "\u5df2\u5f00\u59cb\uff0c\u5e76\u5f39\u51fa\u60ac\u6d6e\u63a7\u5236\u6761\uff08\u5f00\u59cb/\u9608\u503c/\u8c03\u6846/\u2715\uff09"

    invoke-direct {p0, v0}, Lcn/mhook/overlay/OverlayAssistActivity;->appendLog(Ljava/lang/String;)V

    .line 137
    const-string/jumbo v0, "\u7784\u51c6\u65f6\u81ea\u52a8\u8bc6\u522b\uff1a\u84dd=\u865a\u7403\u5706\uff0c\u6d0b\u7ea2=\u6bcd\u7403\uff0c\u6a59=\u76ee\u6807\u7403\uff0c\u7ea2=\u76ee\u6807\u7403\u51fa\u5c04\u7ebf\uff0c\u7eff\u865a\u7ebf=\u6bcd\u7403\u51fa\u5c04\u7ebf"

    invoke-direct {p0, v0}, Lcn/mhook/overlay/OverlayAssistActivity;->appendLog(Ljava/lang/String;)V

    goto :goto_0

    .line 139
    :cond_2
    const-string/jumbo v0, "\u542f\u52a8\u5931\u8d25"

    invoke-direct {p0, v0}, Lcn/mhook/overlay/OverlayAssistActivity;->appendLog(Ljava/lang/String;)V

    .line 141
    :goto_0
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->refreshStatus()V

    return-void
.end method

.method private stopAssist()V
    .locals 1

    .line 145
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->stop()V

    .line 146
    const-string/jumbo v0, "\u5df2\u505c\u6b62"

    invoke-direct {p0, v0}, Lcn/mhook/overlay/OverlayAssistActivity;->appendLog(Ljava/lang/String;)V

    .line 147
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->refreshStatus()V

    return-void
.end method


# virtual methods
.method synthetic lambda$appendLog$11$cn-mhook-overlay-OverlayAssistActivity()V
    .locals 2

    .line 156
    iget-object v0, p0, Lcn/mhook/overlay/OverlayAssistActivity;->scroll:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method synthetic lambda$onCreate$0$cn-mhook-overlay-OverlayAssistActivity(Landroid/view/View;)V
    .locals 0

    .line 32
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$1$cn-mhook-overlay-OverlayAssistActivity(Landroid/view/View;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->openAccessibility()V

    return-void
.end method

.method synthetic lambda$onCreate$10$cn-mhook-overlay-OverlayAssistActivity(Landroid/view/View;)V
    .locals 1

    .line 74
    sget p1, Lcn/mhook/overlay/LineDetector;->maxLen:I

    add-int/lit8 p1, p1, 0x64

    const/16 v0, 0x960

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    sput p1, Lcn/mhook/overlay/LineDetector;->maxLen:I

    .line 75
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->refreshParams()V

    return-void
.end method

.method synthetic lambda$onCreate$2$cn-mhook-overlay-OverlayAssistActivity(Landroid/view/View;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->openOverlaySettings()V

    return-void
.end method

.method synthetic lambda$onCreate$3$cn-mhook-overlay-OverlayAssistActivity(Landroid/view/View;)V
    .locals 0

    .line 42
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->startAssist()V

    return-void
.end method

.method synthetic lambda$onCreate$4$cn-mhook-overlay-OverlayAssistActivity(Landroid/view/View;)Z
    .locals 0

    .line 45
    invoke-static {p0}, Lcn/mhook/overlay/AssistCore;->showPanel(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 46
    const-string/jumbo p1, "\u5df2\u663e\u793a\u60ac\u6d6e\u63a7\u5236\u6761\uff08\u5f00\u59cb/\u6bcd\u7403/\u8c03\u53c2/\u2715\uff09"

    invoke-direct {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->appendLog(Ljava/lang/String;)V

    goto :goto_0

    .line 48
    :cond_0
    const-string/jumbo p1, "\u9700\u8981\u5148\u5728\u7cfb\u7edf\u8bbe\u7f6e\u91cc\u6388\u6743\u300c\u663e\u793a\u5728\u5176\u4ed6\u5e94\u7528\u4e0a\u5c42\u300d"

    invoke-direct {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->appendLog(Ljava/lang/String;)V

    .line 49
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->openOverlaySettings()V

    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$onCreate$5$cn-mhook-overlay-OverlayAssistActivity(Landroid/view/View;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->stopAssist()V

    return-void
.end method

.method synthetic lambda$onCreate$6$cn-mhook-overlay-OverlayAssistActivity(Landroid/view/View;)V
    .locals 0

    .line 55
    invoke-static {}, Lcn/mhook/overlay/AssistCore;->view()Lcn/mhook/overlay/OverlayView;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 57
    invoke-virtual {p1}, Lcn/mhook/overlay/OverlayView;->clear()V

    .line 59
    :cond_0
    const-string/jumbo p1, "\u5df2\u6e05\u7a7a\u753b\u9762"

    invoke-direct {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$7$cn-mhook-overlay-OverlayAssistActivity(Landroid/view/View;)V
    .locals 1

    .line 62
    sget p1, Lcn/mhook/overlay/LineDetector;->threshold:I

    add-int/lit8 p1, p1, -0x5

    const/16 v0, 0x8

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sput p1, Lcn/mhook/overlay/LineDetector;->threshold:I

    .line 63
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->refreshParams()V

    return-void
.end method

.method synthetic lambda$onCreate$8$cn-mhook-overlay-OverlayAssistActivity(Landroid/view/View;)V
    .locals 1

    .line 66
    sget p1, Lcn/mhook/overlay/LineDetector;->threshold:I

    add-int/lit8 p1, p1, 0x5

    const/16 v0, 0x78

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    sput p1, Lcn/mhook/overlay/LineDetector;->threshold:I

    .line 67
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->refreshParams()V

    return-void
.end method

.method synthetic lambda$onCreate$9$cn-mhook-overlay-OverlayAssistActivity(Landroid/view/View;)V
    .locals 1

    .line 70
    sget p1, Lcn/mhook/overlay/LineDetector;->maxLen:I

    add-int/lit8 p1, p1, -0x64

    const/16 v0, 0xc8

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sput p1, Lcn/mhook/overlay/LineDetector;->maxLen:I

    .line 71
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->refreshParams()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 30
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 31
    sget p1, Lcn/mhook/mhook/R$layout;->activity_overlay_assist:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->setContentView(I)V

    .line 32
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda3;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 34
    sget p1, Lcn/mhook/mhook/R$id;->oa_status:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/overlay/OverlayAssistActivity;->status:Landroid/widget/TextView;

    .line 35
    sget p1, Lcn/mhook/mhook/R$id;->oa_log:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/overlay/OverlayAssistActivity;->log:Landroid/widget/TextView;

    .line 36
    sget p1, Lcn/mhook/mhook/R$id;->oa_log_scroll:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcn/mhook/overlay/OverlayAssistActivity;->scroll:Landroid/widget/ScrollView;

    .line 37
    sget p1, Lcn/mhook/mhook/R$id;->oa_threshold:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/overlay/OverlayAssistActivity;->tvThreshold:Landroid/widget/TextView;

    .line 38
    sget p1, Lcn/mhook/mhook/R$id;->oa_maxlen:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/overlay/OverlayAssistActivity;->tvMaxLen:Landroid/widget/TextView;

    .line 40
    sget p1, Lcn/mhook/mhook/R$id;->oa_btn_accessibility:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda5;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 41
    sget p1, Lcn/mhook/mhook/R$id;->oa_btn_overlay:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda6;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 42
    sget p1, Lcn/mhook/mhook/R$id;->oa_btn_start:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda7;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 44
    sget p1, Lcn/mhook/mhook/R$id;->oa_btn_overlay:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda8;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 53
    sget p1, Lcn/mhook/mhook/R$id;->oa_btn_stop:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda9;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    sget p1, Lcn/mhook/mhook/R$id;->oa_btn_clear:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda10;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    sget p1, Lcn/mhook/mhook/R$id;->oa_thr_minus:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda11;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    sget p1, Lcn/mhook/mhook/R$id;->oa_thr_plus:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda1;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    sget p1, Lcn/mhook/mhook/R$id;->oa_len_minus:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda2;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    sget p1, Lcn/mhook/mhook/R$id;->oa_len_plus:I

    invoke-virtual {p0, p1}, Lcn/mhook/overlay/OverlayAssistActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcn/mhook/overlay/OverlayAssistActivity$$ExternalSyntheticLambda4;-><init>(Lcn/mhook/overlay/OverlayAssistActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->refreshParams()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 82
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 83
    invoke-direct {p0}, Lcn/mhook/overlay/OverlayAssistActivity;->refreshStatus()V

    return-void
.end method
