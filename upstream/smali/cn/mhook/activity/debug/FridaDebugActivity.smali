.class public Lcn/mhook/activity/debug/FridaDebugActivity;
.super Landroid/app/Activity;
.source "FridaDebugActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/activity/debug/FridaDebugActivity$Task;,
        Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;,
        Lcn/mhook/activity/debug/FridaDebugActivity$AppPickAdapter;
    }
.end annotation


# instance fields
.field private busy:Z

.field private floatView:Landroid/view/View;

.field private floatWm:Landroid/view/WindowManager;

.field private final main:Landroid/os/Handler;

.field private scrollLog:Landroid/widget/ScrollView;

.field private scrollOut:Landroid/widget/ScrollView;

.field private selectedAppName:Ljava/lang/String;

.field private selectedPkg:Ljava/lang/String;

.field private tvAppLog:Landroid/widget/TextView;

.field private tvLog:Landroid/widget/TextView;

.field private tvStatus:Landroid/widget/TextView;

.field private tvTargetApp:Landroid/widget/TextView;

.field private tvTargetPkg:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetfloatView(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->floatView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfloatWm(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/view/WindowManager;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->floatWm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrollOut(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->scrollOut:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetselectedAppName(Lcn/mhook/activity/debug/FridaDebugActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->selectedAppName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetselectedPkg(Lcn/mhook/activity/debug/FridaDebugActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->selectedPkg:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvAppLog(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvAppLog:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvStatus(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcn/mhook/activity/debug/FridaDebugActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputfloatView(Lcn/mhook/activity/debug/FridaDebugActivity;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->floatView:Landroid/view/View;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputfloatWm(Lcn/mhook/activity/debug/FridaDebugActivity;Landroid/view/WindowManager;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->floatWm:Landroid/view/WindowManager;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputselectedAppName(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->selectedAppName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputselectedPkg(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->selectedPkg:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdownloadFrida(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;ZZ)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcn/mhook/activity/debug/FridaDebugActivity;->downloadFrida(Ljava/lang/String;ZZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadInstalledApps(Lcn/mhook/activity/debug/FridaDebugActivity;)Ljava/util/List;
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->loadInstalledApps()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mlogger(Lcn/mhook/activity/debug/FridaDebugActivity;)Lcn/mhook/debug/FridaServerManager$Progress;
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->logger()Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mreadOutput(Lcn/mhook/activity/debug/FridaDebugActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->readOutput()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshStatus(Lcn/mhook/activity/debug/FridaDebugActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->refreshStatus()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrunTask(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;Lcn/mhook/activity/debug/FridaDebugActivity$Task;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/debug/FridaDebugActivity;->runTask(Ljava/lang/String;Lcn/mhook/activity/debug/FridaDebugActivity$Task;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowAppPicker(Lcn/mhook/activity/debug/FridaDebugActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->showAppPicker()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowDownloadDialog(Lcn/mhook/activity/debug/FridaDebugActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->showDownloadDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateTargetLabel(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/debug/FridaDebugActivity;->updateTargetLabel(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 41
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 50
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->selectedPkg:Ljava/lang/String;

    .line 51
    iput-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->selectedAppName:Ljava/lang/String;

    .line 52
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->main:Landroid/os/Handler;

    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 2

    .line 601
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcn/mhook/activity/debug/FridaDebugActivity$21;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity$21;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private downloadFrida(Ljava/lang/String;ZZ)V
    .locals 2

    .line 277
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u4e0b\u8f7d frida \u7ec4\u4ef6("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/debug/FridaDebugActivity$14;

    invoke-direct {v1, p0, p2, p1, p3}, Lcn/mhook/activity/debug/FridaDebugActivity$14;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;ZLjava/lang/String;Z)V

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->runTask(Ljava/lang/String;Lcn/mhook/activity/debug/FridaDebugActivity$Task;)V

    return-void
.end method

.method private loadInstalledApps()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;",
            ">;"
        }
    .end annotation

    .line 459
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 461
    :try_start_0
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v2, 0x0

    .line 462
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v2

    .line 463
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

    .line 464
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    if-nez v4, :cond_1

    goto :goto_0

    .line 467
    :cond_1
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 471
    :cond_2
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 474
    :cond_3
    new-instance v4, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity-IA;)V

    .line 475
    iget-object v6, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v6, v4, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->pkg:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 477
    :try_start_1
    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v6

    if-nez v6, :cond_4

    .line 478
    iget-object v6, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    goto :goto_1

    :cond_4
    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_1
    iput-object v6, v4, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->name:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 480
    :catchall_0
    :try_start_2
    iget-object v6, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v6, v4, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->name:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 483
    :goto_2
    :try_start_3
    invoke-virtual {v1, v3}, Landroid/content/pm/PackageManager;->getApplicationIcon(Landroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iput-object v3, v4, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->icon:Landroid/graphics/drawable/Drawable;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    .line 485
    :catchall_1
    :try_start_4
    iput-object v5, v4, Lcn/mhook/activity/debug/FridaDebugActivity$AppInfo;->icon:Landroid/graphics/drawable/Drawable;

    .line 487
    :goto_3
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 489
    :cond_5
    new-instance v1, Lcn/mhook/activity/debug/FridaDebugActivity$19;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$19;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception v1

    .line 496
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u52a0\u8f7d\u5e94\u7528\u5217\u8868\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->appendLog(Ljava/lang/String;)V

    :goto_4
    return-object v0
.end method

.method private logger()Lcn/mhook/debug/FridaServerManager$Progress;
    .locals 1

    .line 303
    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$15;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$15;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    return-object v0
.end method

.method private readOutput()V
    .locals 2

    .line 546
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/debug/FridaDebugActivity$20;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$20;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 597
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private refreshStatus()V
    .locals 2

    .line 339
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/debug/FridaDebugActivity$17;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$17;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 386
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private runTask(Ljava/lang/String;Lcn/mhook/activity/debug/FridaDebugActivity$Task;)V
    .locals 2

    .line 312
    iget-boolean v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->busy:Z

    if-eqz v0, :cond_0

    .line 313
    const-string/jumbo p1, "\u6b63\u5728\u6267\u884c\uff0c\u8bf7\u7a0d\u5019"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 316
    iput-boolean v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->busy:Z

    .line 317
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "==== "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ===="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->appendLog(Ljava/lang/String;)V

    .line 318
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$16;

    invoke-direct {v0, p0, p2}, Lcn/mhook/activity/debug/FridaDebugActivity$16;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;Lcn/mhook/activity/debug/FridaDebugActivity$Task;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 335
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private showAppPicker()V
    .locals 2

    .line 425
    const-string/jumbo v0, "\u6b63\u5728\u52a0\u8f7d\u5df2\u5b89\u88c5\u5e94\u7528 ..."

    invoke-direct {p0, v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->appendLog(Ljava/lang/String;)V

    .line 426
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/debug/FridaDebugActivity$18;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$18;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 455
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private showDownloadDialog()V
    .locals 7

    .line 252
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->isSupported()Z

    move-result v0

    if-nez v0, :cond_0

    .line 253
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u4e0d\u652f\u6301\u7684\u67b6\u6784\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->abiDisplay()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 256
    :cond_0
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->abiTag()Ljava/lang/String;

    move-result-object v0

    .line 257
    invoke-static {p0, v0}, Lcn/mhook/debug/FridaAssetDownloader;->serverXzReady(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    .line 258
    invoke-static {p0, v0}, Lcn/mhook/debug/FridaAssetDownloader;->gadgetXzReady(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x3

    .line 259
    new-array v3, v3, [Ljava/lang/String;

    .line 260
    const-string v4, ""

    if-eqz v1, :cond_1

    if-eqz v2, :cond_1

    const-string/jumbo v5, "\uff08\u5747\u5df2\u5b58\u5728\uff09"

    goto :goto_0

    :cond_1
    move-object v5, v4

    :goto_0
    const-string/jumbo v6, "\u5168\u90e8\u4e0b\u8f7d\uff08frida-server + gadget\uff09"

    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v3, v6

    .line 261
    const-string/jumbo v5, "\uff08\u5df2\u5b58\u5728\uff09"

    if-eqz v1, :cond_2

    move-object v1, v5

    goto :goto_1

    :cond_2
    move-object v1, v4

    :goto_1
    const-string/jumbo v6, "\u4ec5 frida-server"

    invoke-virtual {v6, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x1

    aput-object v1, v3, v6

    if-eqz v2, :cond_3

    move-object v4, v5

    .line 262
    :cond_3
    const-string/jumbo v1, "\u4ec5 frida-gadget"

    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v3, v2

    .line 264
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u4e0b\u8f7d frida \u7ec4\u4ef6 \u00b7 "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u00b7 v16.5.2"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 265
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaDebugActivity$13;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/debug/FridaDebugActivity$13;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V

    .line 266
    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 272
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 273
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private updateFloatView()V
    .locals 3

    .line 405
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->floatView:Landroid/view/View;

    if-nez v0, :cond_0

    goto :goto_1

    .line 409
    :cond_0
    :try_start_0
    sget v1, Lcn/mhook/mhook/R$id;->float_target:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    .line 411
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->selectedPkg:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string/jumbo v1, "\u672a\u9009\u62e9\u76ee\u6807"

    goto :goto_0

    .line 412
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->selectedAppName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->selectedPkg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 411
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_1
    return-void
.end method

.method private updateTargetLabel(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_2

    .line 390
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 397
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvTargetApp:Landroid/widget/TextView;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    move-object p2, p1

    :goto_0
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 398
    iget-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvTargetApp:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 399
    iget-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvTargetPkg:Landroid/widget/TextView;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 400
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvTargetPkg:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 401
    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->updateFloatView()V

    return-void

    .line 391
    :cond_2
    :goto_1
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvTargetApp:Landroid/widget/TextView;

    const-string/jumbo p2, "\u70b9\u51fb\u9009\u62e9\u76ee\u6807\u5e94\u7528"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 392
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvTargetApp:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 393
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvTargetPkg:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 394
    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->updateFloatView()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 63
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 64
    sget p1, Lcn/mhook/mhook/R$layout;->activity_frida_debug:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->setContentView(I)V

    .line 65
    sget p1, Lcn/mhook/mhook/R$id;->tv_status:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvStatus:Landroid/widget/TextView;

    .line 66
    sget p1, Lcn/mhook/mhook/R$id;->tv_applog:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvAppLog:Landroid/widget/TextView;

    .line 67
    sget p1, Lcn/mhook/mhook/R$id;->tv_target_app:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvTargetApp:Landroid/widget/TextView;

    .line 68
    sget p1, Lcn/mhook/mhook/R$id;->tv_target_pkg:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->tvTargetPkg:Landroid/widget/TextView;

    .line 69
    sget p1, Lcn/mhook/mhook/R$id;->scroll_log:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->scrollLog:Landroid/widget/ScrollView;

    .line 70
    sget p1, Lcn/mhook/mhook/R$id;->scroll_out:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity;->scrollOut:Landroid/widget/ScrollView;

    .line 72
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$1;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    sget p1, Lcn/mhook/mhook/R$id;->btn_clear:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$2;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 84
    sget p1, Lcn/mhook/mhook/R$id;->btn_inject:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$3;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    sget p1, Lcn/mhook/mhook/R$id;->btn_uninject:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$4;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$4;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 121
    sget p1, Lcn/mhook/mhook/R$id;->btn_download_frida:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$5;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$5;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 127
    sget p1, Lcn/mhook/mhook/R$id;->btn_readout:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$6;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$6;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    sget p1, Lcn/mhook/mhook/R$id;->btn_pick:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$7;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$7;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    sget p1, Lcn/mhook/mhook/R$id;->btn_task:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$8;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$8;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 153
    sget p1, Lcn/mhook/mhook/R$id;->btn_native:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$9;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$9;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    sget p1, Lcn/mhook/mhook/R$id;->btn_ai_assist:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$10;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$10;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    sget p1, Lcn/mhook/mhook/R$id;->btn_float:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$11;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$11;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 227
    sget p1, Lcn/mhook/mhook/R$id;->btn_breakpoints:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaDebugActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaDebugActivity$12;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$12;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 242
    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->refreshStatus()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 247
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 248
    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaDebugActivity;->refreshStatus()V

    return-void
.end method
