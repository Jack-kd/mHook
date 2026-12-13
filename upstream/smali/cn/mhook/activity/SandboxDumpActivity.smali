.class public Lcn/mhook/activity/SandboxDumpActivity;
.super Landroid/app/Activity;
.source "SandboxDumpActivity.java"


# static fields
.field private static final REQ_APK:I = 0x3e9

.field private static final REQ_SELECT:I = 0x3ea

.field private static sDoneEbpf:Z

.field private static volatile sDoneLog:Ljava/lang/String;

.field private static volatile sDoneStatus:Ljava/lang/String;


# instance fields
.field private apkFile:Ljava/io/File;

.field private btnChoose:Landroid/widget/TextView;

.field private volatile busy:Z

.field private cleanBtn:Landroid/widget/TextView;

.field private volatile currentPkg:Ljava/lang/String;

.field private ebpfDirOverride:Ljava/io/File;

.field private ebpfMode:Z

.field private ebpfTimeUpToast:Z

.field private handler:Landroid/os/Handler;

.field private lastEbpfToast:J

.field private logBuffer:Ljava/lang/StringBuilder;

.field private logView:Landroid/widget/TextView;

.field private sDumpLog:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetapkFile(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SandboxDumpActivity;->apkFile:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbtnChoose(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SandboxDumpActivity;->btnChoose:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbusy(Lcn/mhook/activity/SandboxDumpActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/activity/SandboxDumpActivity;->busy:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcleanBtn(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SandboxDumpActivity;->cleanBtn:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcurrentPkg(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SandboxDumpActivity;->currentPkg:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetebpfMode(Lcn/mhook/activity/SandboxDumpActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/activity/SandboxDumpActivity;->ebpfMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetebpfTimeUpToast(Lcn/mhook/activity/SandboxDumpActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/activity/SandboxDumpActivity;->ebpfTimeUpToast:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SandboxDumpActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastEbpfToast(Lcn/mhook/activity/SandboxDumpActivity;)J
    .locals 2

    iget-wide v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->lastEbpfToast:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetlogBuffer(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/lang/StringBuilder;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SandboxDumpActivity;->logBuffer:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlogView(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SandboxDumpActivity;->logView:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsDumpLog(Lcn/mhook/activity/SandboxDumpActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SandboxDumpActivity;->sDumpLog:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputapkFile(Lcn/mhook/activity/SandboxDumpActivity;Ljava/io/File;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->apkFile:Ljava/io/File;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcn/mhook/activity/SandboxDumpActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcurrentPkg(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->currentPkg:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputebpfDirOverride(Lcn/mhook/activity/SandboxDumpActivity;Ljava/io/File;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->ebpfDirOverride:Ljava/io/File;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputebpfTimeUpToast(Lcn/mhook/activity/SandboxDumpActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->ebpfTimeUpToast:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlastEbpfToast(Lcn/mhook/activity/SandboxDumpActivity;J)V
    .locals 0

    iput-wide p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->lastEbpfToast:J

    return-void
.end method

.method static bridge synthetic -$$Nest$maskSandboxRetry(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/Throwable;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->askSandboxRetry(Ljava/lang/Throwable;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mbringToFront(Lcn/mhook/activity/SandboxDumpActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SandboxDumpActivity;->bringToFront()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchooseInstalledApp(Lcn/mhook/activity/SandboxDumpActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SandboxDumpActivity;->chooseInstalledApp()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcountDex(Lcn/mhook/activity/SandboxDumpActivity;Ljava/io/File;)I
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->countDex(Ljava/io/File;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdeleteDumpDir(Lcn/mhook/activity/SandboxDumpActivity;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->deleteDumpDir(Ljava/io/File;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mexportZip(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/SandboxDumpActivity;->exportZip(Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mlogLine(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->logLine(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpollDump(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->pollDump(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreset(Lcn/mhook/activity/SandboxDumpActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SandboxDumpActivity;->reset()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetStatus(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->setStatus(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartClean(Lcn/mhook/activity/SandboxDumpActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SandboxDumpActivity;->startClean()V

    return-void
.end method

.method static bridge synthetic -$$Nest$muninstallSandboxApp(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->uninstallSandboxApp(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsDoneLog()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcn/mhook/activity/SandboxDumpActivity;->sDoneLog:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsDoneStatus()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcn/mhook/activity/SandboxDumpActivity;->sDoneStatus:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsDoneEbpf(Z)V
    .locals 0

    sput-boolean p0, Lcn/mhook/activity/SandboxDumpActivity;->sDoneEbpf:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsDoneLog(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcn/mhook/activity/SandboxDumpActivity;->sDoneLog:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsDoneStatus(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcn/mhook/activity/SandboxDumpActivity;->sDoneStatus:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$smfilterDumpLog(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcn/mhook/activity/SandboxDumpActivity;->filterDumpLog(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>()V
    .locals 2

    .line 38
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 49
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->logBuffer:Ljava/lang/StringBuilder;

    .line 50
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->sDumpLog:Ljava/lang/String;

    .line 56
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->handler:Landroid/os/Handler;

    return-void
.end method

.method private askSandboxRetry(Ljava/lang/Throwable;)Z
    .locals 4

    .line 949
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 950
    new-array v1, v1, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    .line 951
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 952
    :goto_0
    new-instance v3, Lcn/mhook/activity/SandboxDumpActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1, v1, v0}, Lcn/mhook/activity/SandboxDumpActivity$$ExternalSyntheticLambda2;-><init>(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;[ZLjava/util/concurrent/CountDownLatch;)V

    invoke-virtual {p0, v3}, Lcn/mhook/activity/SandboxDumpActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 964
    :try_start_0
    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->await()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 967
    :catchall_0
    aget-boolean p1, v1, v2

    return p1
.end method

.method private bringToFront()V
    .locals 2

    .line 872
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcn/mhook/activity/SandboxDumpActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x14000000

    .line 873
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 874
    invoke-virtual {p0, v0}, Lcn/mhook/activity/SandboxDumpActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private chooseInstalledApp()V
    .locals 3

    .line 144
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 145
    const-string v1, "appType"

    const-string v2, "all"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    const-class v1, Lcn/mhook/activity/selectapp/SelectActivity;

    const/16 v2, 0x3ea

    invoke-static {p0, v1, v0, v2}, Lcom/tamsiree/rxkit/RxActivityTool;->skipActivityForResult(Landroid/app/Activity;Ljava/lang/Class;Landroid/os/Bundle;I)V

    return-void
.end method

.method private computeRealApp(Ljava/util/List;)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    .line 729
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_5

    .line 731
    :cond_0
    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity;->apkFile:Ljava/io/File;

    if-eqz v1, :cond_3

    .line 732
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    if-eqz v2, :cond_3

    .line 733
    :try_start_1
    new-instance v2, Ljava/util/zip/ZipFile;

    invoke-direct {v2, v1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 734
    :try_start_2
    const-string v1, "AndroidManifest.xml"

    invoke-virtual {v2, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 736
    invoke-virtual {v2, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v1

    .line 737
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v4, 0x10000

    .line 738
    new-array v4, v4, [B

    .line 740
    :goto_0
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_1

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 741
    :cond_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 742
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 743
    invoke-static {v1}, Lcn/mhook/npatch/AxmlPatch;->findApplicationName([B)Ljava/lang/String;

    move-result-object v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 744
    :try_start_3
    invoke-static {v1}, Lcn/mhook/npatch/AxmlPatch;->findPackageName([B)Ljava/lang/String;

    move-result-object v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    goto :goto_2

    :cond_2
    move-object v1, v0

    move-object v3, v1

    .line 746
    :goto_1
    :try_start_4
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    goto :goto_4

    :catchall_1
    move-exception v1

    move-object v3, v0

    .line 733
    :goto_2
    :try_start_5
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v2

    :try_start_6
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :catchall_3
    move-object v1, v0

    goto :goto_4

    :catchall_4
    :cond_3
    move-object v1, v0

    move-object v3, v1

    :catchall_5
    :goto_4
    if-eqz v3, :cond_4

    .line 749
    :try_start_7
    invoke-static {v3}, Lcn/mhook/npatch/DexScanner;->isShellProxyName(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    return-object v3

    .line 752
    :cond_4
    invoke-static {p1}, Lcn/mhook/npatch/DexScanner;->findApplicationHierarchy(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 753
    invoke-static {p1, v3, v1}, Lcn/mhook/npatch/DexScanner;->pickRealApplication(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    if-eqz p1, :cond_5

    move-object v3, p1

    :cond_5
    return-object v3

    :catchall_6
    :cond_6
    :goto_5
    return-object v0
.end method

.method private static containsBytes([B[B)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    move v1, v0

    .line 763
    :goto_0
    array-length v2, p1

    add-int/2addr v2, v1

    array-length v3, p0

    if-gt v2, v3, :cond_3

    move v2, v0

    .line 764
    :goto_1
    array-length v3, p1

    if-ge v2, v3, :cond_2

    add-int v3, v1, v2

    .line 765
    aget-byte v3, p0, v3

    aget-byte v4, p1, v2

    if-eq v3, v4, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_2
    return v0
.end method

.method private countDex(Ljava/io/File;)I
    .locals 5

    if-eqz p1, :cond_0

    .line 679
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    .line 682
    :cond_1
    array-length v1, p1

    move v2, v0

    :goto_1
    if-ge v0, v1, :cond_3

    aget-object v3, p1, v0

    .line 683
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, ".dex"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    add-int/lit8 v2, v2, 0x1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    return v2
.end method

.method private deleteDumpDir(Ljava/io/File;)V
    .locals 5

    if-eqz p1, :cond_0

    .line 700
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    .line 702
    array-length v1, v0

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    .line 703
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    move-result v4

    if-nez v4, :cond_1

    .line 704
    invoke-virtual {v3}, Ljava/io/File;->deleteOnExit()V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    if-eqz p1, :cond_3

    .line 708
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result v0

    if-nez v0, :cond_3

    .line 709
    invoke-virtual {p1}, Ljava/io/File;->deleteOnExit()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_3
    return-void
.end method

.method private exportZip(Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;
    .locals 13

    .line 773
    const-string v0, "real_app.txt"

    const-string v1, ""

    iput-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity;->sDumpLog:Ljava/lang/String;

    .line 775
    const-string v1, "active_load.txt"

    const-string v2, "dump_log.txt"

    const-string v3, "UTF-8"

    const/4 v4, 0x0

    if-eqz p2, :cond_0

    :try_start_0
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v5, v4

    :goto_0
    if-eqz p2, :cond_1

    .line 776
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    move-object v6, v4

    .line 777
    :goto_1
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v6, :cond_2

    .line 778
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_2

    new-instance v8, Ljava/lang/String;

    invoke-static {v6}, Lcn/mhook/activity/SandboxDumpActivity;->readAll(Ljava/io/File;)[B

    move-result-object v6

    invoke-direct {v8, v6, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-static {v8}, Lcn/mhook/activity/SandboxDumpActivity;->summaryOfActive(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    if-eqz v5, :cond_3

    .line 779
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_3

    new-instance v6, Ljava/lang/String;

    invoke-static {v5}, Lcn/mhook/activity/SandboxDumpActivity;->readAll(Ljava/io/File;)[B

    move-result-object v5

    invoke-direct {v6, v5, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 780
    :cond_3
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcn/mhook/activity/SandboxDumpActivity;->sDumpLog:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    if-eqz p2, :cond_4

    .line 784
    :try_start_1
    invoke-virtual {p2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    goto :goto_2

    :catchall_1
    move-exception p1

    goto/16 :goto_b

    :cond_4
    move-object v5, v4

    :goto_2
    if-eqz v5, :cond_19

    .line 785
    array-length v6, v5

    if-nez v6, :cond_5

    goto/16 :goto_c

    .line 786
    :cond_5
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 787
    array-length v7, v5

    const/4 v8, 0x0

    move v9, v8

    :goto_3
    if-ge v9, v7, :cond_8

    aget-object v10, v5, v9

    .line 788
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    const-string v12, ".dex"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_6

    goto :goto_4

    .line 789
    :cond_6
    invoke-static {v10}, Lcn/mhook/activity/SandboxDumpActivity;->isHostDex(Ljava/io/File;)Z

    move-result v11

    if-eqz v11, :cond_7

    goto :goto_4

    .line 790
    :cond_7
    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    .line 794
    :cond_8
    :try_start_2
    invoke-direct {p0, v6}, Lcn/mhook/activity/SandboxDumpActivity;->computeRealApp(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_9

    .line 796
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 797
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 798
    :try_start_3
    invoke-virtual {v5, v3}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V

    goto :goto_5

    :catchall_2
    move-exception v3

    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V

    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :catchall_3
    :cond_9
    :goto_5
    if-eqz p2, :cond_a

    .line 803
    :try_start_5
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_6

    :cond_a
    move-object v3, v4

    :goto_6
    if-eqz v3, :cond_b

    .line 804
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_b

    move-object v3, v4

    :cond_b
    if-eqz p2, :cond_c

    .line 805
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_7

    :cond_c
    move-object v2, v4

    :goto_7
    if-eqz v2, :cond_d

    .line 806
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_d

    move-object v2, v4

    .line 807
    :cond_d
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    if-nez v3, :cond_e

    if-nez v2, :cond_e

    return-object v4

    .line 808
    :cond_e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "sandbox_dump_"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "_"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string/jumbo v5, "yyyyMMdd_HHmmss"

    invoke-direct {v1, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    .line 809
    invoke-virtual {v1, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".zip"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 812
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    const/16 v5, 0x1d

    if-lt v1, v5, :cond_10

    .line 814
    :try_start_6
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 815
    const-string v5, "_display_name"

    invoke-virtual {v1, v5, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 816
    const-string v5, "mime_type"

    const-string v7, "application/zip"

    invoke-virtual {v1, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 817
    const-string v5, "relative_path"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, "/mhook_dump"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v5, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 819
    invoke-virtual {p0}, Lcn/mhook/activity/SandboxDumpActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    sget-object v7, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v5, v7, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 820
    invoke-virtual {p0}, Lcn/mhook/activity/SandboxDumpActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_8

    :cond_f
    move-object v5, v4

    goto :goto_8

    :catchall_4
    :cond_10
    move-object v1, v4

    move-object v5, v1

    .line 826
    :goto_8
    const-string v7, "mhook_dump"

    if-nez v5, :cond_12

    .line 827
    :try_start_7
    new-instance v5, Ljava/io/File;

    sget-object v9, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v9}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    invoke-direct {v5, v9, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 829
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_11

    invoke-virtual {v5}, Ljava/io/File;->mkdirs()Z

    .line 830
    :cond_11
    new-instance v9, Ljava/io/FileOutputStream;

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v5, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v9, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v5, v9

    .line 832
    :cond_12
    new-instance v9, Ljava/util/zip/ZipOutputStream;

    new-instance v10, Ljava/io/BufferedOutputStream;

    invoke-direct {v10, v5}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {v9, v10}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    const/16 v5, 0x2000

    .line 834
    :try_start_8
    new-array v5, v5, [B

    .line 835
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz v3, :cond_13

    .line 836
    invoke-interface {v10, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_13
    if-eqz v2, :cond_14

    .line 837
    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 838
    :cond_14
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 839
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_15

    invoke-interface {v10, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 840
    :cond_15
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_17

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    .line 841
    new-instance v2, Ljava/util/zip/ZipEntry;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 842
    invoke-virtual {v9, v2}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 843
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 846
    :goto_a
    :try_start_9
    invoke-virtual {v2, v5}, Ljava/io/FileInputStream;->read([B)I

    move-result v0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_16

    invoke-virtual {v9, v5, v8, v0}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_a

    .line 848
    :cond_16
    :try_start_a
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 850
    invoke-virtual {v9}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    goto :goto_9

    :catchall_5
    move-exception p1

    .line 848
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    .line 849
    throw p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 854
    :cond_17
    :try_start_b
    invoke-virtual {v9}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :catchall_6
    if-eqz v1, :cond_18

    .line 859
    :try_start_c
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Download/mhook_dump/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 861
    :cond_18
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v0, Ljava/io/File;

    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 862
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    return-object p1

    :catchall_7
    move-exception p1

    .line 854
    :try_start_d
    invoke-virtual {v9}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    .line 857
    :catchall_8
    :try_start_e
    throw p1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 864
    :goto_b
    const-string p2, "SandboxDump"

    const-string v0, "exportZip err"

    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_19
    :goto_c
    return-object v4
.end method

.method private static filterDumpLog(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-nez p0, :cond_0

    .line 530
    const-string p0, ""

    return-object p0

    .line 531
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 532
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p0, v2

    .line 533
    const-string/jumbo v4, "\u4ea7\u51fadex"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2

    const-string/jumbo v4, "\u4e3b\u52a8\u52a0\u8f7d"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    .line 534
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 536
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static isHostDex(Ljava/io/File;)Z
    .locals 3

    .line 718
    const-string v0, "UTF-8"

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0}, Lcn/mhook/activity/SandboxDumpActivity;->readAll(Ljava/io/File;)[B

    move-result-object p0

    if-nez p0, :cond_0

    return v1

    .line 720
    :cond_0
    const-string/jumbo v2, "top/niunaijun/blackbox"

    invoke-virtual {v2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v2

    invoke-static {p0, v2}, Lcn/mhook/activity/SandboxDumpActivity;->containsBytes([B[B)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "cn/mhook/mhook/xposed"

    .line 721
    invoke-virtual {v2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/activity/SandboxDumpActivity;->containsBytes([B[B)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return v1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0

    :catchall_0
    return v1
.end method

.method static synthetic lambda$askSandboxRetry$0([ZLjava/util/concurrent/CountDownLatch;Landroid/content/DialogInterface;I)V
    .locals 0

    const/4 p2, 0x0

    const/4 p3, 0x1

    .line 957
    aput-boolean p3, p0, p2

    .line 958
    invoke-virtual {p1}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method static synthetic lambda$askSandboxRetry$1(Ljava/util/concurrent/CountDownLatch;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 960
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    return-void
.end method

.method private logLine(Ljava/lang/String;)V
    .locals 4

    .line 917
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->logView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 918
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    const-string v1, "\n"

    if-lez v0, :cond_1

    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 919
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->logBuffer:Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm:ss"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "] "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 920
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 921
    array-length v0, p1

    const/16 v2, 0x32

    if-le v0, v2, :cond_4

    .line 922
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 923
    array-length v3, p1

    sub-int/2addr v3, v2

    :goto_0
    array-length v2, p1

    if-ge v3, v2, :cond_3

    .line 924
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 925
    :cond_2
    aget-object v2, p1, v3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 927
    :cond_3
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->logBuffer:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 928
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    .line 930
    :cond_4
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->logView:Landroid/widget/TextView;

    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 931
    sget p1, Lcn/mhook/mhook/R$id;->sb_log_scroll:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    if-eqz p1, :cond_5

    .line 933
    new-instance v0, Lcn/mhook/activity/SandboxDumpActivity$10;

    invoke-direct {v0, p0, p1}, Lcn/mhook/activity/SandboxDumpActivity$10;-><init>(Lcn/mhook/activity/SandboxDumpActivity;Landroid/widget/ScrollView;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_5
    :goto_1
    return-void
.end method

.method private pollDump(Ljava/lang/String;)V
    .locals 9

    .line 540
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->ebpfDirOverride:Ljava/io/File;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Lcn/mhook/activity/SandboxDumpActivity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "sandbox_dump"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_0
    move-object v7, v0

    .line 541
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 543
    new-instance v0, Ljava/lang/Thread;

    new-instance v3, Lcn/mhook/activity/SandboxDumpActivity$9;

    move-object v4, p0

    move-object v8, p1

    invoke-direct/range {v3 .. v8}, Lcn/mhook/activity/SandboxDumpActivity$9;-><init>(Lcn/mhook/activity/SandboxDumpActivity;JLjava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 675
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static readAll(Ljava/io/File;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 900
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 902
    :try_start_0
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    .line 903
    new-array v1, v1, [B

    .line 905
    :goto_0
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 906
    :cond_0
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 908
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    .line 909
    throw p0
.end method

.method private reset()V
    .locals 2

    const/4 v0, 0x0

    .line 943
    iput-boolean v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->busy:Z

    .line 944
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->btnChoose:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method private runEbpfDump(Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x1

    .line 152
    iput-boolean v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->busy:Z

    .line 153
    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity;->btnChoose:Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 154
    :cond_0
    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 155
    iget-object v1, p0, Lcn/mhook/activity/SandboxDumpActivity;->logView:Landroid/widget/TextView;

    const-string v3, ""

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    const-string/jumbo v1, "\u6b65\u9aa4 1/3\uff1a\u51c6\u5907 eBPF \u8131\u58f3..."

    invoke-direct {p0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->setStatus(Ljava/lang/String;)V

    .line 157
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u76ee\u6807\u5e94\u7528\uff1a"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcn/mhook/activity/SandboxDumpActivity;->logLine(Ljava/lang/String;)V

    .line 158
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iput-wide v3, p0, Lcn/mhook/activity/SandboxDumpActivity;->lastEbpfToast:J

    .line 159
    iput-boolean v2, p0, Lcn/mhook/activity/SandboxDumpActivity;->ebpfTimeUpToast:Z

    .line 160
    const-string v1, "eBPF \u6293\u53d6\u5f00\u59cb\uff0890 \u79d2\uff09\n\u8bf7\u8ba9\u76ee\u6807\u5e94\u7528\u4fdd\u6301\u5728\u524d\u53f0\u5e76\u591a\u70b9\u9875\u9762"

    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 161
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 162
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->currentPkg:Ljava/lang/String;

    .line 163
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/SandboxDumpActivity$6;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/SandboxDumpActivity$6;-><init>(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 279
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private setStatus(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method private startClean()V
    .locals 2

    const/4 v0, 0x1

    .line 284
    iput-boolean v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->busy:Z

    .line 285
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->btnChoose:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 286
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->cleanBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 287
    const-string/jumbo v0, "\u6b63\u5728\u6e05\u7406\u6c99\u7bb1..."

    invoke-direct {p0, v0}, Lcn/mhook/activity/SandboxDumpActivity;->setStatus(Ljava/lang/String;)V

    .line 288
    const-string/jumbo v0, "\u5f00\u59cb\u6e05\u7406\u6c99\u7bb1\u5185\u5df2\u88c5\u5e94\u7528"

    invoke-direct {p0, v0}, Lcn/mhook/activity/SandboxDumpActivity;->logLine(Ljava/lang/String;)V

    .line 289
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/SandboxDumpActivity$7;

    invoke-direct {v1, p0}, Lcn/mhook/activity/SandboxDumpActivity$7;-><init>(Lcn/mhook/activity/SandboxDumpActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 319
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private startDump(Landroid/net/Uri;)V
    .locals 3

    const/4 v0, 0x1

    .line 336
    iput-boolean v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->busy:Z

    .line 337
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->btnChoose:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 338
    const-string/jumbo v0, "\u6b65\u9aa4 1/4\uff1a\u6b63\u5728\u51c6\u5907 APK..."

    invoke-direct {p0, v0}, Lcn/mhook/activity/SandboxDumpActivity;->setStatus(Ljava/lang/String;)V

    .line 339
    const-string/jumbo v0, "\u5f00\u59cb\uff1a\u6b63\u5728\u51c6\u5907 APK"

    invoke-direct {p0, v0}, Lcn/mhook/activity/SandboxDumpActivity;->logLine(Ljava/lang/String;)V

    .line 340
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->logView:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 341
    iget-object v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->logBuffer:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 342
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/SandboxDumpActivity$8;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/SandboxDumpActivity$8;-><init>(Lcn/mhook/activity/SandboxDumpActivity;Landroid/net/Uri;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 525
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static summaryOfActive(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    if-eqz p0, :cond_6

    .line 881
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 883
    :cond_0
    const-string/jumbo v0, "\u4e3b\u52a8\u52a0\u8f7d\u7c7b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 884
    const-string v1, "\n"

    if-gez v0, :cond_2

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/16 v2, 0xa

    .line 885
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v3

    const/4 v4, 0x0

    if-ltz v3, :cond_3

    .line 886
    invoke-virtual {p0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_3
    add-int/lit8 v3, v0, 0x18

    .line 887
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {p0, v4, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 888
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 889
    const-string/jumbo v4, "\u52a0\u8f7d\u6210\u529f"

    invoke-virtual {p0, v4, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_5

    .line 891
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    if-ltz v2, :cond_4

    .line 892
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    .line 893
    :cond_4
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 892
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 893
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 895
    :cond_5
    const-string/jumbo p0, "\uff08\u5b8c\u6574\u7c7b\u5217\u8868\u89c1 zip \u5185 active_load.txt\uff09\n"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 896
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 881
    :cond_6
    :goto_2
    const-string p0, ""

    return-object p0
.end method

.method private uninstallSandboxApp(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    .line 693
    :cond_0
    :try_start_0
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Ltop/niunaijun/blackbox/BlackBoxCore;->uninstallPackageAsUser(Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method


# virtual methods
.method synthetic lambda$askSandboxRetry$2$cn-mhook-activity-SandboxDumpActivity(Ljava/lang/String;[ZLjava/util/concurrent/CountDownLatch;)V
    .locals 3

    .line 952
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u9759\u6001\u8fd8\u539f\u5931\u8d25"

    .line 953
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u8be5 360 \u53d8\u79cd\u6682\u672a\u9002\u914d\u9759\u6001\u8fd8\u539f\uff1a\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n\n\u662f\u5426\u6539\u4e3a\u8fd0\u884c\u6c99\u7bb1\u8131\u58f3\uff08\u52a8\u6001 dump\uff09\uff1f"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 954
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/SandboxDumpActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2, p3}, Lcn/mhook/activity/SandboxDumpActivity$$ExternalSyntheticLambda0;-><init>([ZLjava/util/concurrent/CountDownLatch;)V

    .line 956
    const-string/jumbo p2, "\u5c1d\u8bd5\u6c99\u7bb1\u8131\u58f3"

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcn/mhook/activity/SandboxDumpActivity$$ExternalSyntheticLambda1;

    invoke-direct {p2, p3}, Lcn/mhook/activity/SandboxDumpActivity$$ExternalSyntheticLambda1;-><init>(Ljava/util/concurrent/CountDownLatch;)V

    .line 960
    const-string/jumbo p3, "\u53d6\u6d88"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    .line 961
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 962
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 324
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x3e9

    const/4 v1, -0x1

    if-ne p1, v0, :cond_0

    if-ne p2, v1, :cond_0

    if-eqz p3, :cond_0

    .line 325
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 326
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->startDump(Landroid/net/Uri;)V

    return-void

    :cond_0
    const/16 v0, 0x3ea

    if-ne p1, v0, :cond_1

    if-ne p2, v1, :cond_1

    if-eqz p3, :cond_1

    .line 328
    const-string p1, "pkg"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 329
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 330
    invoke-direct {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->runEbpfDump(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 64
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 65
    sget p1, Lcn/mhook/mhook/R$layout;->activity_sandbox_dump:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->setContentView(I)V

    .line 66
    invoke-virtual {p0}, Lcn/mhook/activity/SandboxDumpActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcn/mhook/activity/SandboxDumpActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "ebpf"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :cond_0
    iput-boolean v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->ebpfMode:Z

    if-eqz v0, :cond_4

    .line 68
    sget p1, Lcn/mhook/mhook/R$id;->title:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_1

    .line 69
    const-string v0, "eBPF\u6df1\u5ea6\u8c03\u8bd5\uff08\u9700root\uff09"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 70
    :cond_1
    sget p1, Lcn/mhook/mhook/R$id;->sb_btn_choose:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_2

    .line 71
    const-string/jumbo v0, "\u9009\u62e9\u5df2\u5b89\u88c5\u5e94\u7528\u5f00\u59cb eBPF \u8131\u58f3"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    :cond_2
    sget p1, Lcn/mhook/mhook/R$id;->sb_btn_clean:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_3

    const/16 v0, 0x8

    .line 73
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 74
    :cond_3
    sget p1, Lcn/mhook/mhook/R$id;->sb_hint:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_4

    .line 75
    const-string/jumbo v0, "\u8bf4\u660e\uff1a\u628a eBPF uprobe \u6302\u5230 libart\uff0c\u5728\u5185\u6838\u6001\u88ab\u52a8\u6293\u53d6\u5e94\u7528\u201c\u6267\u884c\u8fc7\u201d\u7684 dex \u4e0e\u65b9\u6cd5\u4f53\uff0c\u9000\u51fa\u65f6\u56de\u586b\u88ab\u62bd\u53d6\u7684\u65b9\u6cd5\u3002\u4e0d\u6ce8\u5165\u76ee\u6807\u8fdb\u7a0b\u3001\u5bf9\u58f3\u57fa\u672c\u9690\u5f62\uff0c\u9002\u5408\u62bd\u53d6\u58f3\u3002\u9700 root\uff1b\u6293\u53d6\u671f\u95f4\u8bf7\u4fdd\u6301\u76ee\u6807\u5e94\u7528\u5728\u524d\u53f0\u5e76\u591a\u5207\u6362\u9875\u9762\u3002"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    :cond_4
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/SandboxDumpActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/SandboxDumpActivity$1;-><init>(Lcn/mhook/activity/SandboxDumpActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    sget p1, Lcn/mhook/mhook/R$id;->sb_btn_choose:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->btnChoose:Landroid/widget/TextView;

    .line 84
    sget p1, Lcn/mhook/mhook/R$id;->sb_btn_clean:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->cleanBtn:Landroid/widget/TextView;

    .line 85
    sget p1, Lcn/mhook/mhook/R$id;->sb_log:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->logView:Landroid/widget/TextView;

    .line 86
    sget p1, Lcn/mhook/mhook/R$id;->sb_clear:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/SandboxDumpActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/SandboxDumpActivity$2;-><init>(Lcn/mhook/activity/SandboxDumpActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    sget-object p1, Lcn/mhook/activity/SandboxDumpActivity;->sDoneStatus:Ljava/lang/String;

    if-eqz p1, :cond_6

    sget-boolean p1, Lcn/mhook/activity/SandboxDumpActivity;->sDoneEbpf:Z

    iget-boolean v0, p0, Lcn/mhook/activity/SandboxDumpActivity;->ebpfMode:Z

    if-ne p1, v0, :cond_6

    .line 95
    sget-object p1, Lcn/mhook/activity/SandboxDumpActivity;->sDoneStatus:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcn/mhook/activity/SandboxDumpActivity;->setStatus(Ljava/lang/String;)V

    .line 96
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->logView:Landroid/widget/TextView;

    sget-object v0, Lcn/mhook/activity/SandboxDumpActivity;->sDoneLog:Ljava/lang/String;

    if-eqz v0, :cond_5

    sget-object v0, Lcn/mhook/activity/SandboxDumpActivity;->sDoneLog:Ljava/lang/String;

    goto :goto_0

    :cond_5
    const-string v0, ""

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 98
    :cond_6
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->btnChoose:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/SandboxDumpActivity$3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/SandboxDumpActivity$3;-><init>(Lcn/mhook/activity/SandboxDumpActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->cleanBtn:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/SandboxDumpActivity$4;

    invoke-direct {v0, p0}, Lcn/mhook/activity/SandboxDumpActivity$4;-><init>(Lcn/mhook/activity/SandboxDumpActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    iget-boolean p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->ebpfMode:Z

    if-eqz p1, :cond_7

    .line 132
    iget-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity;->btnChoose:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/SandboxDumpActivity$5;

    invoke-direct {v0, p0}, Lcn/mhook/activity/SandboxDumpActivity$5;-><init>(Lcn/mhook/activity/SandboxDumpActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_7
    return-void
.end method
