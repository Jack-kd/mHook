.class public Lcn/mhook/activity/SignBypassActivity;
.super Landroid/app/Activity;
.source "SignBypassActivity.java"


# static fields
.field private static final MODE_ENGINE:[I

.field private static final MODE_NAMES:[Ljava/lang/String;

.field private static final MODE_PARAM:[I

.field private static final REQ_APK:I = 0x23f0


# instance fields
.field private apkName:Ljava/lang/String;

.field private apkUri:Landroid/net/Uri;

.field private btnStart:Landroid/widget/TextView;

.field private busy:Z

.field private dataReuse:Z

.field private fileInfo:Landroid/widget/TextView;

.field private ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

.field private final logBuf:Ljava/lang/StringBuilder;

.field private modeEngine:I

.field private modeIndex:I

.field private modeInfo:Landroid/widget/TextView;

.field private modeParam:I

.field private outLog:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetapkUri(Lcn/mhook/activity/SignBypassActivity;)Landroid/net/Uri;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SignBypassActivity;->apkUri:Landroid/net/Uri;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbtnStart(Lcn/mhook/activity/SignBypassActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SignBypassActivity;->btnStart:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbusy(Lcn/mhook/activity/SignBypassActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/activity/SignBypassActivity;->busy:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdataReuse(Lcn/mhook/activity/SignBypassActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/activity/SignBypassActivity;->dataReuse:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetioConfig(Lcn/mhook/activity/SignBypassActivity;)Lcn/mhook/activity/IoConfigActivity$IoConfig;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlogBuf(Lcn/mhook/activity/SignBypassActivity;)Ljava/lang/StringBuilder;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SignBypassActivity;->logBuf:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmodeEngine(Lcn/mhook/activity/SignBypassActivity;)I
    .locals 0

    iget p0, p0, Lcn/mhook/activity/SignBypassActivity;->modeEngine:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmodeIndex(Lcn/mhook/activity/SignBypassActivity;)I
    .locals 0

    iget p0, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmodeParam(Lcn/mhook/activity/SignBypassActivity;)I
    .locals 0

    iget p0, p0, Lcn/mhook/activity/SignBypassActivity;->modeParam:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetoutLog(Lcn/mhook/activity/SignBypassActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SignBypassActivity;->outLog:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcn/mhook/activity/SignBypassActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/SignBypassActivity;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputdataReuse(Lcn/mhook/activity/SignBypassActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/SignBypassActivity;->dataReuse:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmodeEngine(Lcn/mhook/activity/SignBypassActivity;I)V
    .locals 0

    iput p1, p0, Lcn/mhook/activity/SignBypassActivity;->modeEngine:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmodeIndex(Lcn/mhook/activity/SignBypassActivity;I)V
    .locals 0

    iput p1, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmodeParam(Lcn/mhook/activity/SignBypassActivity;I)V
    .locals 0

    iput p1, p0, Lcn/mhook/activity/SignBypassActivity;->modeParam:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mexportToMhookDump(Lcn/mhook/activity/SignBypassActivity;Ljava/io/File;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->exportToMhookDump(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mlog(Lcn/mhook/activity/SignBypassActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenIoConfig(Lcn/mhook/activity/SignBypassActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->openIoConfig()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshMode(Lcn/mhook/activity/SignBypassActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->refreshMode()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowModeDialog(Lcn/mhook/activity/SignBypassActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->showModeDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowRawLevelDialog(Lcn/mhook/activity/SignBypassActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->showRawLevelDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowReuseDialog(Lcn/mhook/activity/SignBypassActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->showReuseDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowSrpatchLevelDialog(Lcn/mhook/activity/SignBypassActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->showSrpatchLevelDialog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msrpatchLevelName(Lcn/mhook/activity/SignBypassActivity;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->srpatchLevelName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartPatch(Lcn/mhook/activity/SignBypassActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->startPatch()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetMODE_ENGINE()[I
    .locals 1

    sget-object v0, Lcn/mhook/activity/SignBypassActivity;->MODE_ENGINE:[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMODE_NAMES()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcn/mhook/activity/SignBypassActivity;->MODE_NAMES:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMODE_PARAM()[I
    .locals 1

    sget-object v0, Lcn/mhook/activity/SignBypassActivity;->MODE_PARAM:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x7

    .line 45
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string/jumbo v3, "\u9759\u6001\u6821\u9a8c\u4e2d\u548c(\u57fa\u7840)"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string/jumbo v3, "\u9759\u6001\u6821\u9a8c\u4e2d\u548c(\u9ad8\u7ea7\u00b7\u53cd\u81ea\u6bc1)"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "NPatch \u8fd0\u884c\u65f6"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "IO \u91cd\u5b9a\u5411(\u9700\u539f\u7248APK)"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "D\u65b9\u6848(arm64)"

    aput-object v3, v1, v2

    const/4 v2, 0x5

    const-string v3, "SR\u65b9\u6848(SVC Hook)"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "Fux \u65b9\u6848(\u901a\u7528\u8fc7\u7b7e)"

    aput-object v3, v1, v2

    sput-object v1, Lcn/mhook/activity/SignBypassActivity;->MODE_NAMES:[Ljava/lang/String;

    .line 55
    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lcn/mhook/activity/SignBypassActivity;->MODE_ENGINE:[I

    .line 57
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcn/mhook/activity/SignBypassActivity;->MODE_PARAM:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x1
        0x2
        0x4
        0x5
        0x6
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x1
        0x3
        0x0
        0x0
        0x4
        0x0
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 61
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/SignBypassActivity;->apkName:Ljava/lang/String;

    const/4 v0, 0x2

    .line 62
    iput v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    const/4 v0, 0x0

    .line 63
    iput-boolean v0, p0, Lcn/mhook/activity/SignBypassActivity;->dataReuse:Z

    const/4 v0, 0x1

    .line 64
    iput v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeEngine:I

    const/4 v0, 0x3

    .line 65
    iput v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeParam:I

    .line 66
    new-instance v0, Lcn/mhook/activity/IoConfigActivity$IoConfig;

    invoke-direct {v0}, Lcn/mhook/activity/IoConfigActivity$IoConfig;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    .line 68
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/SignBypassActivity;->logBuf:Ljava/lang/StringBuilder;

    return-void
.end method

.method private cleanupOldOutputs()V
    .locals 11

    .line 507
    :try_start_0
    new-instance v0, Ljava/io/File;

    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v2, "mhook_dump"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 509
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 513
    :cond_0
    array-length v1, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    const-wide/16 v3, -0x1

    move v5, v2

    :goto_0
    const-string v6, ".apk"

    const-string/jumbo v7, "sigbypass_"

    if-ge v5, v1, :cond_2

    :try_start_1
    aget-object v8, v0, v5

    .line 514
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 515
    invoke-virtual {v8}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    cmp-long v6, v6, v3

    if-lez v6, :cond_1

    invoke-virtual {v8}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 518
    :cond_2
    array-length v1, v0

    move v5, v2

    :goto_1
    if-ge v2, v1, :cond_4

    aget-object v8, v0, v2

    .line 519
    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    .line 520
    invoke-virtual {v8}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    cmp-long v9, v9, v3

    if-eqz v9, :cond_3

    .line 521
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    move-result v8

    if-eqz v8, :cond_3

    add-int/lit8 v5, v5, 0x1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_4
    if-lez v5, :cond_5

    .line 524
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "\u5df2\u6e05\u7406\u65e7\u8f93\u51fa "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_5
    :goto_2
    return-void
.end method

.method private exportToMhookDump(Ljava/io/File;)Ljava/lang/String;
    .locals 8

    const-string v0, "mhook_dump/"

    const-string/jumbo v1, "sigbypass_"

    .line 468
    :try_start_0
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyyMMdd_HHmmss"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 469
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".apk"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 470
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/high16 v6, 0x10000

    if-lt v2, v3, :cond_3

    .line 471
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 472
    const-string v2, "_display_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 473
    const-string v2, "mime_type"

    const-string v3, "application/vnd.android.package-archive"

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 474
    const-string v2, "relative_path"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "/mhook_dump"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    invoke-virtual {p0}, Lcn/mhook/activity/SignBypassActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 477
    invoke-virtual {p0}, Lcn/mhook/activity/SignBypassActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0

    check-cast v0, Ljava/io/FileOutputStream;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    .line 478
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 479
    :try_start_2
    new-array p1, v6, [B

    .line 481
    :goto_0
    invoke-virtual {v2, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-eq v3, v5, :cond_0

    invoke-virtual {v0, p1, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 482
    :cond_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_1

    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 483
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Download/mhook_dump/"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_8

    return-object p1

    :catchall_0
    move-exception p1

    .line 477
    :try_start_5
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz v0, :cond_2

    :try_start_7
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1

    .line 486
    :cond_3
    new-instance v2, Ljava/io/File;

    sget-object v3, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v3}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 488
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 489
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    .line 490
    :try_start_9
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 491
    :try_start_a
    new-array p1, v6, [B

    .line 493
    :goto_3
    invoke-virtual {v1, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-eq v3, v5, :cond_4

    invoke-virtual {v0, p1, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_3

    .line 494
    :cond_4
    :try_start_b
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :try_start_c
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 495
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    return-object p1

    :catchall_4
    move-exception p1

    .line 489
    :try_start_d
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v1

    :try_start_e
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    :catchall_6
    move-exception p1

    :try_start_f
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    goto :goto_5

    :catchall_7
    move-exception v0

    :try_start_10
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    :catchall_8
    move-exception p1

    .line 498
    invoke-static {p1}, Lcn/mhook/npatch/Err;->log(Ljava/lang/Throwable;)V

    .line 499
    const-string/jumbo p1, "\u8f93\u51fa\u5931\u8d25\uff0c\u4efb\u52a1\u5df2\u4e2d\u6b62"

    invoke-direct {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V

    :cond_5
    const/4 p1, 0x0

    return-object p1
.end method

.method private log(Ljava/lang/String;)V
    .locals 1

    .line 530
    new-instance v0, Lcn/mhook/activity/SignBypassActivity$11;

    invoke-direct {v0, p0, p1}, Lcn/mhook/activity/SignBypassActivity$11;-><init>(Lcn/mhook/activity/SignBypassActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcn/mhook/activity/SignBypassActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private openIoConfig()V
    .locals 3

    .line 290
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcn/mhook/activity/IoConfigActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 291
    const-string v1, "io_config"

    iget-object v2, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const/16 v1, 0x23f3

    .line 292
    invoke-virtual {p0, v0, v1}, Lcn/mhook/activity/SignBypassActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private queryName()Ljava/lang/String;
    .locals 6

    .line 298
    :try_start_0
    invoke-virtual {p0}, Lcn/mhook/activity/SignBypassActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity;->apkUri:Landroid/net/Uri;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x0

    if-eqz v1, :cond_1

    .line 301
    :try_start_1
    const-string v2, "_display_name"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_0

    .line 302
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 304
    :cond_0
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 305
    throw v0

    .line 307
    :cond_1
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity;->apkUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_2
    return-object v0

    .line 310
    :catchall_1
    const-string v0, "APK"

    return-object v0
.end method

.method private refreshMode()V
    .locals 5

    .line 224
    iget v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeEngine:I

    if-nez v0, :cond_0

    .line 225
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeInfo:Landroid/widget/TextView;

    sget-object v1, Lcn/mhook/activity/SignBypassActivity;->MODE_NAMES:[Ljava/lang/String;

    iget v2, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_0
    const/4 v1, 0x2

    .line 226
    const-string v2, "\n"

    if-ne v0, v1, :cond_4

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcn/mhook/activity/SignBypassActivity;->MODE_NAMES:[Ljava/lang/String;

    iget v3, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    aget-object v1, v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    invoke-virtual {v1}, Lcn/mhook/activity/IoConfigActivity$IoConfig;->levelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    .line 228
    invoke-virtual {v1}, Lcn/mhook/activity/IoConfigActivity$IoConfig;->schemeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 229
    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-boolean v1, v1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->io:Z

    const-string v2, ""

    if-eqz v1, :cond_1

    const-string v1, " / \u8def\u5f84\u91cd\u5b9a\u5411"

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 230
    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-boolean v1, v1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->debuggable:Z

    if-eqz v1, :cond_2

    const-string v1, " / \u53ef\u8c03\u8bd5"

    goto :goto_1

    :cond_2
    move-object v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 231
    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-object v1, v1, Lcn/mhook/activity/IoConfigActivity$IoConfig;->shareUserId:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " / shareUid:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    iget-object v2, v2, Lcn/mhook/activity/IoConfigActivity$IoConfig;->shareUserId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 232
    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity;->modeInfo:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_4
    const/4 v1, 0x4

    if-ne v0, v1, :cond_5

    .line 234
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeInfo:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcn/mhook/activity/SignBypassActivity;->MODE_NAMES:[Ljava/lang/String;

    iget v3, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\ncomponentFactory + \u539f\u751f\u7b7e\u540dHook / \u4ec5 arm64"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_5
    const/4 v1, 0x5

    if-ne v0, v1, :cond_6

    .line 236
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeInfo:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcn/mhook/activity/SignBypassActivity;->MODE_NAMES:[Ljava/lang/String;

    iget v4, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    aget-object v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->srpatchLevelName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " / \u4ec5 arm64"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_6
    const/4 v1, 0x6

    if-ne v0, v1, :cond_7

    .line 238
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeInfo:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcn/mhook/activity/SignBypassActivity;->MODE_NAMES:[Ljava/lang/String;

    iget v3, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u5185\u5d4c\u539f\u5305 + Binder/Parcel/Java \u4e09\u5c42\u7b7e\u540d\u4f2a\u9020 / \u4ec5 arm64"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 240
    :cond_7
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeInfo:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcn/mhook/activity/SignBypassActivity;->MODE_NAMES:[Ljava/lang/String;

    iget v3, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff08Lv."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcn/mhook/activity/SignBypassActivity;->modeParam:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showModeDialog()V
    .locals 4

    .line 168
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u9009\u62e9\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\u6a21\u5f0f"

    .line 169
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget-object v1, Lcn/mhook/activity/SignBypassActivity;->MODE_NAMES:[Ljava/lang/String;

    iget v2, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    new-instance v3, Lcn/mhook/activity/SignBypassActivity$7;

    invoke-direct {v3, p0}, Lcn/mhook/activity/SignBypassActivity$7;-><init>(Lcn/mhook/activity/SignBypassActivity;)V

    .line 170
    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 200
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 201
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showRawLevelDialog()V
    .locals 4

    .line 205
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "NPatch \u8fd0\u884c\u65f6\u7ea7\u522b (1-5)"

    .line 206
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "1 \u57fa\u7840"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "2 \u9ad8"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "3 \u6781"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "4 Seccomp"

    aput-object v3, v1, v2

    const/4 v2, 0x4

    const-string v3, "5 \u9690\u5f62(\u9700NPatch Manager)"

    aput-object v3, v1, v2

    new-instance v2, Lcn/mhook/activity/SignBypassActivity$8;

    invoke-direct {v2, p0}, Lcn/mhook/activity/SignBypassActivity$8;-><init>(Lcn/mhook/activity/SignBypassActivity;)V

    .line 207
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 219
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 220
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showReuseDialog()V
    .locals 5

    .line 274
    new-instance v0, Landroid/widget/CheckBox;

    invoke-direct {v0, p0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 275
    const-string/jumbo v1, "\u4f53\u79ef\u4f18\u5316\uff08\u539f\u5305\u6570\u636e\u590d\u7528\uff0c\u6210\u54c1\u5305\u66f4\u5c0f\uff09"

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 276
    const-string v1, "mhook_sign"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lcn/mhook/activity/SignBypassActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "reuse_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 277
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcn/mhook/activity/SignBypassActivity;->MODE_NAMES:[Ljava/lang/String;

    iget v4, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u9009\u9879"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 278
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 279
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/SignBypassActivity$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/SignBypassActivity$$ExternalSyntheticLambda0;-><init>(Lcn/mhook/activity/SignBypassActivity;Landroid/widget/CheckBox;)V

    .line 280
    const-string/jumbo v0, "\u786e\u5b9a"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 285
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 286
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showSrpatchLevelDialog()V
    .locals 4

    .line 255
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "SR\u65b9\u6848 \u5f3a\u5ea6\u7b49\u7ea7 (1-4)"

    .line 256
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "1 PMS Hook"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "2 IO+PMS Hook"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string v3, "3 \u589e\u5f3a Hook"

    aput-object v3, v1, v2

    const/4 v2, 0x3

    const-string v3, "4 SVC Hook(\u9ed8\u8ba4)"

    aput-object v3, v1, v2

    new-instance v2, Lcn/mhook/activity/SignBypassActivity$9;

    invoke-direct {v2, p0}, Lcn/mhook/activity/SignBypassActivity$9;-><init>(Lcn/mhook/activity/SignBypassActivity;)V

    .line 257
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 268
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 269
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private srpatchLevelName()Ljava/lang/String;
    .locals 2

    .line 245
    iget v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeParam:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    .line 249
    const-string v0, "Lv.4 SVC Hook"

    return-object v0

    .line 248
    :cond_0
    const-string v0, "Lv.3 \u589e\u5f3a Hook"

    return-object v0

    .line 247
    :cond_1
    const-string v0, "Lv.2 IO+PMS Hook"

    return-object v0

    .line 246
    :cond_2
    const-string v0, "Lv.1 PMS Hook"

    return-object v0
.end method

.method private startPatch()V
    .locals 10

    .line 315
    iget-boolean v0, p0, Lcn/mhook/activity/SignBypassActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 316
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity;->apkUri:Landroid/net/Uri;

    if-nez v0, :cond_1

    .line 317
    const-string/jumbo v0, "\u8bf7\u5148\u9009\u62e9 APK"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 320
    iput-boolean v0, p0, Lcn/mhook/activity/SignBypassActivity;->busy:Z

    .line 321
    iget-object v1, p0, Lcn/mhook/activity/SignBypassActivity;->btnStart:Landroid/widget/TextView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 323
    sput-boolean v0, Lcn/mhook/npatch/AntiTamperPatch;->enabled:Z

    .line 324
    iget v1, p0, Lcn/mhook/activity/SignBypassActivity;->modeEngine:I

    if-nez v1, :cond_2

    move v5, v0

    goto :goto_0

    :cond_2
    move v5, v2

    :goto_0
    const/4 v3, 0x2

    if-ne v1, v3, :cond_3

    move v6, v0

    goto :goto_1

    :cond_3
    move v6, v2

    :goto_1
    const/4 v3, 0x4

    if-ne v1, v3, :cond_4

    move v7, v0

    goto :goto_2

    :cond_4
    move v7, v2

    :goto_2
    const/4 v3, 0x5

    if-ne v1, v3, :cond_5

    move v9, v0

    goto :goto_3

    :cond_5
    move v9, v2

    :goto_3
    const/4 v4, 0x6

    if-ne v1, v4, :cond_6

    move v8, v0

    goto :goto_4

    :cond_6
    move v8, v2

    .line 329
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\n==== \u5f00\u59cb\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcn/mhook/activity/SignBypassActivity;->MODE_NAMES:[Ljava/lang/String;

    iget v2, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz v5, :cond_7

    .line 330
    const-string/jumbo v1, "\uff08\u9759\u6001\u6821\u9a8c\u4e2d\u548c\uff09"

    goto :goto_5

    :cond_7
    if-eqz v6, :cond_8

    const-string/jumbo v1, "\uff08IO\u91cd\u5b9a\u5411\uff09"

    goto :goto_5

    :cond_8
    if-eqz v7, :cond_9

    .line 331
    const-string/jumbo v1, "\uff08D\u65b9\u6848\uff09"

    goto :goto_5

    :cond_9
    if-eqz v9, :cond_a

    const-string/jumbo v1, "\uff08SRPatch\uff09"

    goto :goto_5

    :cond_a
    if-eqz v8, :cond_b

    const-string/jumbo v1, "\uff08Fux\uff09"

    goto :goto_5

    .line 332
    :cond_b
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\uff08NPatch Lv."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lcn/mhook/activity/SignBypassActivity;->modeParam:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ===="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 329
    invoke-direct {p0, v0}, Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V

    if-nez v5, :cond_c

    if-nez v6, :cond_c

    if-nez v7, :cond_c

    if-nez v9, :cond_c

    .line 333
    iget v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeParam:I

    if-ne v0, v3, :cond_c

    .line 334
    const-string/jumbo v0, "\u6ce8\u610f\uff1a\u7ea7\u522b5(\u9690\u5f62)\u4e3a manager \u6a21\u5f0f\uff0c\u4ea7\u7269\u8fd0\u884c\u65f6\u9700\u8981 NPatch Manager \u5e94\u7528\uff0c\u5426\u5219\u65e0\u6cd5\u751f\u6548"

    invoke-direct {p0, v0}, Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V

    :cond_c
    if-eqz v6, :cond_d

    .line 337
    const-string/jumbo v0, "\u63d0\u793a\uff1aIO\u91cd\u5b9a\u5411\u9700\u8981\u539f\u7248APK\u505a\u91cd\u5b9a\u5411\u6e90\uff1b\u672a\u63d0\u4f9b\u5219\u7528\u5f53\u524d\u5305\uff08\u4ec5PM\u4ee3\u7406\u751f\u6548\uff09"

    invoke-direct {p0, v0}, Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V

    :cond_d
    if-eqz v7, :cond_e

    .line 340
    const-string/jumbo v0, "\u63d0\u793a\uff1aD\u65b9\u6848 \u4ec5\u652f\u6301 arm64-v8a \u76ee\u6807\uff1b\u4ea7\u7269\u5df2\u7528 mHook \u8bc1\u4e66\u91cd\u7b7e\uff0c\u8fd0\u884c\u671f hook \u8fd4\u56de\u539f\u5305\u7b7e\u540d"

    invoke-direct {p0, v0}, Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V

    :cond_e
    if-eqz v9, :cond_f

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u63d0\u793a\uff1aSR\u65b9\u6848 \u4ec5\u652f\u6301 arm64-v8a \u76ee\u6807\uff1b\u4ea7\u7269\u5df2\u7528 mHook \u8bc1\u4e66\u91cd\u7b7e\uff0c"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->srpatchLevelName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u8fd0\u884c\u671f\u591a\u5c42 hook \u8fd4\u56de\u539f\u5305\u7b7e\u540d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V

    .line 345
    :cond_f
    new-instance v0, Ljava/lang/Thread;

    new-instance v3, Lcn/mhook/activity/SignBypassActivity$10;

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Lcn/mhook/activity/SignBypassActivity$10;-><init>(Lcn/mhook/activity/SignBypassActivity;ZZZZZ)V

    invoke-direct {v0, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 462
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$showReuseDialog$0$cn-mhook-activity-SignBypassActivity(Landroid/widget/CheckBox;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 281
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p2

    iput-boolean p2, p0, Lcn/mhook/activity/SignBypassActivity;->dataReuse:Z

    .line 282
    const-string p2, "mhook_sign"

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p3}, Lcn/mhook/activity/SignBypassActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "reuse_"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcn/mhook/activity/SignBypassActivity;->modeIndex:I

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    invoke-interface {p2, p3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 283
    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string/jumbo p1, "\u5f00"

    goto :goto_0

    :cond_0
    const-string/jumbo p1, "\u5173"

    :goto_0
    const-string/jumbo p2, "\u6570\u636e\u590d\u7528\u4f18\u5316\uff1a"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 149
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x23f0

    const/4 v1, -0x1

    if-ne p1, v0, :cond_0

    if-ne p2, v1, :cond_0

    if-eqz p3, :cond_0

    .line 150
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 151
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity;->apkUri:Landroid/net/Uri;

    .line 152
    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->queryName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity;->apkName:Ljava/lang/String;

    .line 153
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity;->fileInfo:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u5df2\u9009\u62e9\uff1a"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/mhook/activity/SignBypassActivity;->apkName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 154
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcn/mhook/activity/SignBypassActivity;->apkName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V

    return-void

    :cond_0
    const/16 v0, 0x23f3

    if-ne p1, v0, :cond_1

    if-ne p2, v1, :cond_1

    if-eqz p3, :cond_1

    .line 156
    const-string p1, "io_config"

    .line 157
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p1

    check-cast p1, Lcn/mhook/activity/IoConfigActivity$IoConfig;

    if-eqz p1, :cond_1

    .line 160
    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    .line 161
    invoke-direct {p0}, Lcn/mhook/activity/SignBypassActivity;->refreshMode()V

    .line 162
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "IO \u914d\u7f6e\u5df2\u66f4\u65b0\uff1a"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    invoke-virtual {p2}, Lcn/mhook/activity/IoConfigActivity$IoConfig;->levelName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " / "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcn/mhook/activity/SignBypassActivity;->ioConfig:Lcn/mhook/activity/IoConfigActivity$IoConfig;

    invoke-virtual {p2}, Lcn/mhook/activity/IoConfigActivity$IoConfig;->schemeName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->log(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 72
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 73
    sget p1, Lcn/mhook/mhook/R$layout;->activity_sign_bypass:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->setContentView(I)V

    .line 74
    sget p1, Lcn/mhook/mhook/R$id;->file_info:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity;->fileInfo:Landroid/widget/TextView;

    .line 75
    sget p1, Lcn/mhook/mhook/R$id;->mode_info:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity;->modeInfo:Landroid/widget/TextView;

    .line 76
    sget p1, Lcn/mhook/mhook/R$id;->out_log:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity;->outLog:Landroid/widget/TextView;

    const/4 v0, 0x1

    .line 79
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 80
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity;->outLog:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/SignBypassActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/SignBypassActivity$1;-><init>(Lcn/mhook/activity/SignBypassActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 94
    sget p1, Lcn/mhook/mhook/R$id;->btn_start:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/SignBypassActivity;->btnStart:Landroid/widget/TextView;

    .line 95
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/SignBypassActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/SignBypassActivity$2;-><init>(Lcn/mhook/activity/SignBypassActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    sget p1, Lcn/mhook/mhook/R$id;->btn_choose:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/SignBypassActivity$3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/SignBypassActivity$3;-><init>(Lcn/mhook/activity/SignBypassActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    sget p1, Lcn/mhook/mhook/R$id;->btn_mode:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/SignBypassActivity$4;

    invoke-direct {v0, p0}, Lcn/mhook/activity/SignBypassActivity$4;-><init>(Lcn/mhook/activity/SignBypassActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    sget p1, Lcn/mhook/mhook/R$id;->out_clear:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/SignBypassActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/SignBypassActivity$5;

    invoke-direct {v0, p0}, Lcn/mhook/activity/SignBypassActivity$5;-><init>(Lcn/mhook/activity/SignBypassActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 139
    iget-object p1, p0, Lcn/mhook/activity/SignBypassActivity;->btnStart:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/SignBypassActivity$6;

    invoke-direct {v0, p0}, Lcn/mhook/activity/SignBypassActivity$6;-><init>(Lcn/mhook/activity/SignBypassActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
