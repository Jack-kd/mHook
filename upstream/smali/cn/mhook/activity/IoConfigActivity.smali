.class public Lcn/mhook/activity/IoConfigActivity;
.super Landroid/app/Activity;
.source "IoConfigActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/activity/IoConfigActivity$IoConfig;
    }
.end annotation


# static fields
.field public static final EXTRA_CONFIG:Ljava/lang/String; = "io_config"


# instance fields
.field private cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

.field private optDebug:Landroid/widget/TextView;

.field private optIo:Landroid/widget/TextView;

.field private optLevel:Landroid/widget/TextView;

.field private optReuse:Landroid/widget/TextView;

.field private optScheme:Landroid/widget/TextView;

.field private shareUid:Landroid/widget/EditText;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private render()V
    .locals 6

    .line 125
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->optLevel:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    invoke-virtual {v2}, Lcn/mhook/activity/IoConfigActivity$IoConfig;->levelName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "   [\u70b9\u6309\u4fee\u6539]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 126
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->optScheme:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    invoke-virtual {v3}, Lcn/mhook/activity/IoConfigActivity$IoConfig;->schemeName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 127
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->optIo:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u8def\u5f84\u91cd\u5b9a\u5411   ["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-boolean v2, v2, Lcn/mhook/activity/IoConfigActivity$IoConfig;->io:Z

    const-string/jumbo v3, "\u5f00\u542f"

    const-string/jumbo v4, "\u5173\u95ed"

    if-eqz v2, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_0
    move-object v2, v4

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 128
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->optReuse:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u6570\u636e\u590d\u7528\u4f18\u5316   ["

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-boolean v5, v5, Lcn/mhook/activity/IoConfigActivity$IoConfig;->reuse:Z

    if-eqz v5, :cond_1

    move-object v5, v3

    goto :goto_1

    :cond_1
    move-object v5, v4

    :goto_1
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 129
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->optDebug:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u53ef\u8c03\u8bd5(debuggable)   ["

    invoke-direct {v1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-boolean v5, v5, Lcn/mhook/activity/IoConfigActivity$IoConfig;->debuggable:Z

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    move-object v3, v4

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private syncIoFromLevel()V
    .locals 3

    .line 117
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget v0, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->level:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 118
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->io:Z

    return-void

    .line 119
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget v0, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->level:I

    const/4 v2, 0x2

    if-lt v0, v2, :cond_1

    .line 120
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iput-boolean v1, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->io:Z

    :cond_1
    return-void
.end method


# virtual methods
.method synthetic lambda$onCreate$0$cn-mhook-activity-IoConfigActivity(Landroid/view/View;)V
    .locals 0

    .line 56
    invoke-virtual {p0}, Lcn/mhook/activity/IoConfigActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$1$cn-mhook-activity-IoConfigActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 71
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    add-int/lit8 p2, p2, 0x1

    iput p2, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->level:I

    .line 72
    invoke-direct {p0}, Lcn/mhook/activity/IoConfigActivity;->syncIoFromLevel()V

    .line 73
    invoke-direct {p0}, Lcn/mhook/activity/IoConfigActivity;->render()V

    .line 74
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method synthetic lambda$onCreate$2$cn-mhook-activity-IoConfigActivity(Landroid/view/View;)V
    .locals 4

    .line 66
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v0, "\u9009\u62e9\u5f3a\u5ea6"

    .line 67
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Lv.1 \u2013 PMS Hook"

    aput-object v2, v0, v1

    const-string v1, "Lv.2 \u2013 IO Hook + PMS Hook"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v1, 0x2

    const-string v3, "Lv.3 \u2013 More Hook"

    aput-object v3, v0, v1

    const/4 v1, 0x3

    const-string v3, "Lv.4 \u2013 SVC Hook"

    aput-object v3, v0, v1

    iget-object v1, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget v1, v1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->level:I

    sub-int/2addr v1, v2

    new-instance v2, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda0;-><init>(Lcn/mhook/activity/IoConfigActivity;)V

    .line 68
    invoke-virtual {p1, v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 76
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 77
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$onCreate$3$cn-mhook-activity-IoConfigActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 85
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->ibinder:Z

    .line 86
    invoke-direct {p0}, Lcn/mhook/activity/IoConfigActivity;->render()V

    .line 87
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method

.method synthetic lambda$onCreate$4$cn-mhook-activity-IoConfigActivity(Landroid/view/View;)V
    .locals 3

    .line 80
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v0, "\u7b7e\u540d\u9a8c\u8bc1\u65b9\u6848"

    .line 81
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "IBinder \u4ee3\u7406"

    aput-object v2, v0, v1

    const-string v1, "Creator \u4ee3\u7406"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 83
    iget-object v1, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-boolean v1, v1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->ibinder:Z

    xor-int/2addr v1, v2

    new-instance v2, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda1;-><init>(Lcn/mhook/activity/IoConfigActivity;)V

    .line 82
    invoke-virtual {p1, v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    .line 89
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 90
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$onCreate$5$cn-mhook-activity-IoConfigActivity(Landroid/view/View;)V
    .locals 1

    .line 93
    iget-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-boolean v0, p1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->io:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->io:Z

    .line 94
    invoke-direct {p0}, Lcn/mhook/activity/IoConfigActivity;->render()V

    return-void
.end method

.method synthetic lambda$onCreate$6$cn-mhook-activity-IoConfigActivity(Landroid/view/View;)V
    .locals 1

    .line 97
    iget-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-boolean v0, p1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->reuse:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->reuse:Z

    .line 98
    invoke-direct {p0}, Lcn/mhook/activity/IoConfigActivity;->render()V

    return-void
.end method

.method synthetic lambda$onCreate$7$cn-mhook-activity-IoConfigActivity(Landroid/view/View;)V
    .locals 1

    .line 101
    iget-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-boolean v0, p1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->debuggable:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->debuggable:Z

    .line 102
    invoke-direct {p0}, Lcn/mhook/activity/IoConfigActivity;->render()V

    return-void
.end method

.method synthetic lambda$onCreate$8$cn-mhook-activity-IoConfigActivity(Landroid/view/View;)V
    .locals 2

    .line 105
    iget-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->shareUid:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->shareUserId:Ljava/lang/String;

    .line 106
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 107
    const-string v0, "io_config"

    iget-object v1, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const/4 v0, -0x1

    .line 108
    invoke-virtual {p0, v0, p1}, Lcn/mhook/activity/IoConfigActivity;->setResult(ILandroid/content/Intent;)V

    .line 109
    invoke-virtual {p0}, Lcn/mhook/activity/IoConfigActivity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 48
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 49
    sget p1, Lcn/mhook/mhook/R$layout;->activity_io_config:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/IoConfigActivity;->setContentView(I)V

    .line 50
    new-instance p1, Lcn/mhook/activity/IoConfigActivity$IoConfig;

    invoke-direct {p1}, Lcn/mhook/activity/IoConfigActivity$IoConfig;-><init>()V

    iput-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    .line 51
    invoke-virtual {p0}, Lcn/mhook/activity/IoConfigActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 52
    invoke-virtual {p0}, Lcn/mhook/activity/IoConfigActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "io_config"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/IoConfigActivity$IoConfig;

    if-eqz p1, :cond_0

    .line 53
    iput-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    .line 56
    :cond_0
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/IoConfigActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda2;-><init>(Lcn/mhook/activity/IoConfigActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 57
    sget p1, Lcn/mhook/mhook/R$id;->opt_level:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/IoConfigActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->optLevel:Landroid/widget/TextView;

    .line 58
    sget p1, Lcn/mhook/mhook/R$id;->opt_scheme:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/IoConfigActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->optScheme:Landroid/widget/TextView;

    .line 59
    sget p1, Lcn/mhook/mhook/R$id;->opt_io:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/IoConfigActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->optIo:Landroid/widget/TextView;

    .line 60
    sget p1, Lcn/mhook/mhook/R$id;->opt_reuse:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/IoConfigActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->optReuse:Landroid/widget/TextView;

    .line 61
    sget p1, Lcn/mhook/mhook/R$id;->opt_debug:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/IoConfigActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->optDebug:Landroid/widget/TextView;

    .line 62
    sget p1, Lcn/mhook/mhook/R$id;->opt_share_uid:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/IoConfigActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->shareUid:Landroid/widget/EditText;

    .line 63
    iget-object v0, p0, Lcn/mhook/activity/IoConfigActivity;->cfg:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-object v0, v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;->shareUserId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->optLevel:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda3;-><init>(Lcn/mhook/activity/IoConfigActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    iget-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->optScheme:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda4;-><init>(Lcn/mhook/activity/IoConfigActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    iget-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->optIo:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda5;-><init>(Lcn/mhook/activity/IoConfigActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 96
    iget-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->optReuse:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda6;-><init>(Lcn/mhook/activity/IoConfigActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    iget-object p1, p0, Lcn/mhook/activity/IoConfigActivity;->optDebug:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda7;-><init>(Lcn/mhook/activity/IoConfigActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    sget p1, Lcn/mhook/mhook/R$id;->btn_ok:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/IoConfigActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcn/mhook/activity/IoConfigActivity$$ExternalSyntheticLambda8;-><init>(Lcn/mhook/activity/IoConfigActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    invoke-direct {p0}, Lcn/mhook/activity/IoConfigActivity;->render()V

    return-void
.end method
