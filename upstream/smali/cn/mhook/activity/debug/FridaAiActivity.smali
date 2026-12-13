.class public Lcn/mhook/activity/debug/FridaAiActivity;
.super Landroid/app/Activity;
.source "FridaAiActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;,
        Lcn/mhook/activity/debug/FridaAiActivity$AppPickAdapter;
    }
.end annotation


# instance fields
.field private aiAppName:Landroid/widget/TextView;

.field private aiInput:Landroid/widget/EditText;

.field private aiOutput:Landroid/widget/TextView;

.field private appName:Ljava/lang/String;

.field private appPkg:Ljava/lang/String;

.field private running:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetaiOutput(Lcn/mhook/activity/debug/FridaAiActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaAiActivity;->aiOutput:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputappName(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputappPkg(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appPkg:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrunning(Lcn/mhook/activity/debug/FridaAiActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->running:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mappend(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->append(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadInstalledApps(Lcn/mhook/activity/debug/FridaAiActivity;)Ljava/util/List;
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaAiActivity;->loadInstalledApps()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msend(Lcn/mhook/activity/debug/FridaAiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaAiActivity;->send()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowAppPicker(Lcn/mhook/activity/debug/FridaAiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaAiActivity;->showAppPicker()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateTitle(Lcn/mhook/activity/debug/FridaAiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaAiActivity;->updateTitle()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 36
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appPkg:Ljava/lang/String;

    .line 37
    iput-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Lcn/mhook/activity/debug/FridaAiActivity;->running:Z

    return-void
.end method

.method private append(Ljava/lang/String;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 150
    :cond_0
    new-instance v0, Lcn/mhook/activity/debug/FridaAiActivity$7;

    invoke-direct {v0, p0, p1}, Lcn/mhook/activity/debug/FridaAiActivity$7;-><init>(Lcn/mhook/activity/debug/FridaAiActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcn/mhook/activity/debug/FridaAiActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadInstalledApps()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;",
            ">;"
        }
    .end annotation

    .line 201
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 203
    :try_start_0
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaAiActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    .line 204
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v2

    .line 205
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ApplicationInfo;

    if-eqz v3, :cond_0

    .line 206
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    if-nez v4, :cond_1

    goto :goto_0

    .line 209
    :cond_1
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaAiActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 212
    :cond_2
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 215
    :cond_3
    new-instance v4, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;-><init>(Lcn/mhook/activity/debug/FridaAiActivity-IA;)V

    .line 216
    iget-object v6, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v6, v4, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;->pkg:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 218
    :try_start_1
    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v6

    if-nez v6, :cond_4

    .line 219
    iget-object v6, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    goto :goto_1

    :cond_4
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_1
    iput-object v6, v4, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;->name:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 221
    :catchall_0
    :try_start_2
    iget-object v6, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v6, v4, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;->name:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 224
    :goto_2
    :try_start_3
    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iput-object v3, v4, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    .line 226
    :catchall_1
    :try_start_4
    iput-object v5, v4, Lcn/mhook/activity/debug/FridaAiActivity$AppInfo;->icon:Landroid/graphics/drawable/Drawable;

    .line 228
    :goto_3
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 230
    :cond_5
    new-instance v1, Lcn/mhook/activity/debug/FridaAiActivity$9;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/FridaAiActivity$9;-><init>(Lcn/mhook/activity/debug/FridaAiActivity;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    return-object v0
.end method

.method private send()V
    .locals 3

    .line 99
    iget-boolean v0, p0, Lcn/mhook/activity/debug/FridaAiActivity;->running:Z

    if-eqz v0, :cond_0

    .line 100
    const-string/jumbo v0, "\u6b63\u5728\u6267\u884c\uff0c\u8bf7\u7a0d\u5019"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 103
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity;->aiInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 104
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 107
    :cond_1
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appPkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 108
    const-string/jumbo v0, "\u8bf7\u5148\u9009\u62e9\u76ee\u6807\u5e94\u7528"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 111
    :cond_2
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appPkg:Ljava/lang/String;

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appName:Ljava/lang/String;

    invoke-static {p0, v1, v2}, Lcn/mhook/debug/FridaTools;->setTarget(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->aiInput:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    .line 113
    iput-boolean v1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->running:Z

    .line 114
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n\n> "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcn/mhook/activity/debug/FridaAiActivity;->append(Ljava/lang/String;)V

    .line 116
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appPkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcn/mhook/debug/FridaAiPrompt;->build(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 117
    new-instance v2, Lcn/mhook/activity/debug/FridaAiActivity$6;

    invoke-direct {v2, p0}, Lcn/mhook/activity/debug/FridaAiActivity$6;-><init>(Lcn/mhook/activity/debug/FridaAiActivity;)V

    invoke-static {p0, v1, v0, v2}, Lcn/mhook/ai/AiSession;->run(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiSession$Listener;)V

    return-void
.end method

.method private showAppPicker()V
    .locals 2

    .line 170
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/debug/FridaAiActivity$8;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/FridaAiActivity$8;-><init>(Lcn/mhook/activity/debug/FridaAiActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 197
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private updateTitle()V
    .locals 3

    .line 92
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity;->aiAppName:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 93
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appPkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "AI \u8c03\u8bd5\u52a9\u624b\uff08\u672a\u9009\u76ee\u6807\uff09"

    goto :goto_0

    .line 94
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AI \u8c03\u8bd5\u52a9\u624b \u00b7 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appPkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 93
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 42
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 43
    sget p1, Lcn/mhook/mhook/R$layout;->activity_ai:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->setContentView(I)V

    .line 44
    sget p1, Lcn/mhook/mhook/R$id;->aiAppName:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->aiAppName:Landroid/widget/TextView;

    .line 45
    sget p1, Lcn/mhook/mhook/R$id;->aiOutput:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->aiOutput:Landroid/widget/TextView;

    .line 46
    sget p1, Lcn/mhook/mhook/R$id;->aiInput:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->aiInput:Landroid/widget/EditText;

    .line 48
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaAiActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "pkg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appPkg:Ljava/lang/String;

    .line 49
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaAiActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "name"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appName:Ljava/lang/String;

    .line 50
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appPkg:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    .line 51
    iput-object v1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appPkg:Ljava/lang/String;

    :cond_0
    if-nez p1, :cond_1

    .line 54
    iput-object v1, p0, Lcn/mhook/activity/debug/FridaAiActivity;->appName:Ljava/lang/String;

    .line 56
    :cond_1
    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaAiActivity;->updateTitle()V

    .line 58
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaAiActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaAiActivity$1;-><init>(Lcn/mhook/activity/debug/FridaAiActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    sget p1, Lcn/mhook/mhook/R$id;->aiClear:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaAiActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaAiActivity$2;-><init>(Lcn/mhook/activity/debug/FridaAiActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    sget p1, Lcn/mhook/mhook/R$id;->aiSelectAppCard:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaAiActivity$3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaAiActivity$3;-><init>(Lcn/mhook/activity/debug/FridaAiActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    sget p1, Lcn/mhook/mhook/R$id;->aiStart:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaAiActivity$4;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaAiActivity$4;-><init>(Lcn/mhook/activity/debug/FridaAiActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    sget p1, Lcn/mhook/mhook/R$id;->aiStop:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaAiActivity$5;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaAiActivity$5;-><init>(Lcn/mhook/activity/debug/FridaAiActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
