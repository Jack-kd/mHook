.class public Lcn/mhook/rpgmv/RpgmvActivity;
.super Landroid/app/Activity;
.source "RpgmvActivity.java"


# static fields
.field private static final REQ_APK:I = 0x2454


# instance fields
.field private apkName:Ljava/lang/String;

.field private apkUri:Landroid/net/Uri;

.field private btnStart:Landroid/widget/TextView;

.field private busy:Z

.field private detectResult:Lcn/mhook/rpgmv/RpgmvDetector$Result;

.field private final handler:Landroid/os/Handler;

.field private localApk:Ljava/io/File;

.field private final logBuf:Ljava/lang/StringBuilder;

.field private outLog:Landroid/widget/TextView;

.field private outScroll:Landroid/widget/ScrollView;

.field private taskGen:I

.field private tvFileInfo:Landroid/widget/TextView;

.field private tvResult:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetapkUri(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/net/Uri;
    .locals 0

    iget-object p0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->apkUri:Landroid/net/Uri;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbtnStart(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->btnStart:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbusy(Lcn/mhook/rpgmv/RpgmvActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->busy:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetdetectResult(Lcn/mhook/rpgmv/RpgmvActivity;)Lcn/mhook/rpgmv/RpgmvDetector$Result;
    .locals 0

    iget-object p0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->detectResult:Lcn/mhook/rpgmv/RpgmvDetector$Result;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlocalApk(Lcn/mhook/rpgmv/RpgmvActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->localApk:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlogBuf(Lcn/mhook/rpgmv/RpgmvActivity;)Ljava/lang/StringBuilder;
    .locals 0

    iget-object p0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->logBuf:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetoutLog(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->outLog:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetoutScroll(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->outScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettaskGen(Lcn/mhook/rpgmv/RpgmvActivity;)I
    .locals 0

    iget p0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->taskGen:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettvResult(Lcn/mhook/rpgmv/RpgmvActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->tvResult:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcn/mhook/rpgmv/RpgmvActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputdetectResult(Lcn/mhook/rpgmv/RpgmvActivity;Lcn/mhook/rpgmv/RpgmvDetector$Result;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->detectResult:Lcn/mhook/rpgmv/RpgmvDetector$Result;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlocalApk(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/io/File;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->localApk:Ljava/io/File;

    return-void
.end method

.method static bridge synthetic -$$Nest$mexportToMhookDump(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/io/File;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->exportToMhookDump(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mlog(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpickApk(Lcn/mhook/rpgmv/RpgmvActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/rpgmv/RpgmvActivity;->pickApk()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartInject(Lcn/mhook/rpgmv/RpgmvActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/rpgmv/RpgmvActivity;->startInject()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->handler:Landroid/os/Handler;

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->logBuf:Ljava/lang/StringBuilder;

    .line 48
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->apkName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->taskGen:I

    return-void
.end method

.method private detect()V
    .locals 2

    .line 148
    iget-boolean v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 149
    iput-boolean v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->busy:Z

    .line 150
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->btnStart:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 151
    :cond_1
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->tvResult:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const-string/jumbo v1, "\u6b63\u5728\u8bc6\u522b..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 152
    :cond_2
    const-string/jumbo v0, "\u5f00\u59cb\u8bc6\u522b..."

    invoke-direct {p0, v0}, Lcn/mhook/rpgmv/RpgmvActivity;->log(Ljava/lang/String;)V

    .line 154
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/rpgmv/RpgmvActivity$4;

    invoke-direct {v1, p0}, Lcn/mhook/rpgmv/RpgmvActivity$4;-><init>(Lcn/mhook/rpgmv/RpgmvActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 217
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private exportToMhookDump(Ljava/io/File;)Ljava/lang/String;
    .locals 8

    const-string v0, "mhook_dump/"

    const-string v1, "rpgmv_"

    .line 304
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u6b63\u5728\u5bfc\u51fa\u5230 Download/mhook_dump...\uff08"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 305
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x400

    div-long/2addr v3, v5

    div-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " MB \u62f7\u8d1d\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 304
    invoke-direct {p0, v2}, Lcn/mhook/rpgmv/RpgmvActivity;->log(Ljava/lang/String;)V

    .line 307
    :try_start_0
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyyMMdd_HHmmss"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 308
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".apk"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 309
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/high16 v6, 0x10000

    if-lt v2, v3, :cond_3

    .line 310
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 311
    const-string v2, "_display_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    const-string v2, "mime_type"

    const-string v3, "application/vnd.android.package-archive"

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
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

    .line 314
    invoke-virtual {p0}, Lcn/mhook/rpgmv/RpgmvActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 316
    invoke-virtual {p0}, Lcn/mhook/rpgmv/RpgmvActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0

    check-cast v0, Ljava/io/FileOutputStream;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    .line 317
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 318
    :try_start_2
    new-array p1, v6, [B

    .line 320
    :goto_0
    invoke-virtual {v2, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-eq v3, v5, :cond_0

    invoke-virtual {v0, p1, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 321
    :cond_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_1

    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 322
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

    .line 316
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

    .line 325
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

    .line 327
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 328
    :cond_4
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    .line 329
    :try_start_9
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 330
    :try_start_a
    new-array p1, v6, [B

    .line 332
    :goto_3
    invoke-virtual {v1, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-eq v3, v5, :cond_5

    invoke-virtual {v0, p1, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_3

    .line 333
    :cond_5
    :try_start_b
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :try_start_c
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 334
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    return-object p1

    :catchall_4
    move-exception p1

    .line 328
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

    .line 337
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u8f93\u51fa\u5931\u8d25: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->log(Ljava/lang/String;)V

    :cond_6
    const/4 p1, 0x0

    return-object p1
.end method

.method private id(Ljava/lang/String;)I
    .locals 3

    .line 96
    invoke-virtual {p0}, Lcn/mhook/rpgmv/RpgmvActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p0}, Lcn/mhook/rpgmv/RpgmvActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method private log(Ljava/lang/String;)V
    .locals 1

    .line 345
    new-instance v0, Lcn/mhook/rpgmv/RpgmvActivity$7;

    invoke-direct {v0, p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity$7;-><init>(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcn/mhook/rpgmv/RpgmvActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private pickApk()V
    .locals 8

    .line 103
    const-string v0, "*/*"

    const-string v1, "application/vnd.android.package-archive"

    const-string v2, "android.intent.category.OPENABLE"

    const/16 v3, 0x2454

    :try_start_0
    new-instance v4, Landroid/content/Intent;

    const-string v5, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 104
    invoke-virtual {v4, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 105
    invoke-virtual {v4, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 106
    const-string v5, "android.intent.extra.MIME_TYPES"

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v1, v6, v7

    const-string v1, "application/octet-stream"

    const/4 v7, 0x1

    aput-object v1, v6, v7

    const/4 v1, 0x2

    aput-object v0, v6, v1

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 108
    invoke-virtual {p0, v4, v3}, Lcn/mhook/rpgmv/RpgmvActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 111
    :catchall_0
    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v4, "android.intent.action.GET_CONTENT"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 112
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 113
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 114
    invoke-virtual {p0, v1, v3}, Lcn/mhook/rpgmv/RpgmvActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 116
    :catchall_1
    const-string/jumbo v0, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private queryName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    .line 134
    :try_start_0
    invoke-virtual {p0}, Lcn/mhook/rpgmv/RpgmvActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    :try_start_1
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz p1, :cond_2

    .line 135
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 136
    const-string v0, "_display_name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_2

    .line 137
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_0

    .line 139
    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz p1, :cond_1

    .line 134
    :try_start_4
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_5
    invoke-virtual {v2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v2

    :cond_2
    if-eqz p1, :cond_3

    .line 139
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_1

    :catchall_2
    move-object v1, p1

    .line 141
    :catchall_3
    :cond_3
    :goto_1
    invoke-virtual {v1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_4

    .line 142
    const-string p1, ""

    :cond_4
    return-object p1
.end method

.method private startHeartbeat(I)V
    .locals 4

    .line 290
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 291
    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity;->handler:Landroid/os/Handler;

    new-instance v3, Lcn/mhook/rpgmv/RpgmvActivity$6;

    invoke-direct {v3, p0, p1, v0, v1}, Lcn/mhook/rpgmv/RpgmvActivity$6;-><init>(Lcn/mhook/rpgmv/RpgmvActivity;IJ)V

    const-wide/16 v0, 0x1388

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private startInject()V
    .locals 6

    .line 223
    iget-boolean v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 224
    :cond_0
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->localApk:Ljava/io/File;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->detectResult:Lcn/mhook/rpgmv/RpgmvDetector$Result;

    if-eqz v0, :cond_4

    iget-boolean v0, v0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->isRpgmv:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->detectResult:Lcn/mhook/rpgmv/RpgmvDetector$Result;

    iget-object v0, v0, Lcn/mhook/rpgmv/RpgmvDetector$Result;->htmlEntry:Ljava/lang/String;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    .line 229
    iput-boolean v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->busy:Z

    .line 230
    iget v1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->taskGen:I

    add-int/2addr v1, v0

    iput v1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->taskGen:I

    .line 232
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->btnStart:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 234
    :cond_2
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity;->tvResult:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    const-string/jumbo v2, "\u6ce8\u5165\u4e2d...\u8bf7\u52ff\u9000\u51fa\u672c\u9875\uff08\u5927\u5305\u7ea6\u9700\u6570\u5206\u949f\uff09"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 235
    :cond_3
    const-string v0, "\n==== \u5f00\u59cb\u6ce8\u5165 ===="

    invoke-direct {p0, v0}, Lcn/mhook/rpgmv/RpgmvActivity;->log(Ljava/lang/String;)V

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u6e90 APK: "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity;->localApk:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x400

    div-long/2addr v2, v4

    div-long/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " MB\uff0c\u9700\u5b8c\u6574\u91cd\u6253\u5305 + \u91cd\u7b7e\u540d\uff0c\u7ea6\u9700\u6570\u5206\u949f"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/rpgmv/RpgmvActivity;->log(Ljava/lang/String;)V

    .line 238
    invoke-direct {p0, v1}, Lcn/mhook/rpgmv/RpgmvActivity;->startHeartbeat(I)V

    .line 240
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/rpgmv/RpgmvActivity$5;

    invoke-direct {v1, p0}, Lcn/mhook/rpgmv/RpgmvActivity$5;-><init>(Lcn/mhook/rpgmv/RpgmvActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 282
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    .line 226
    :cond_4
    :goto_0
    const-string/jumbo v0, "\u8bf7\u5148\u9009\u62e9\u5e76\u8bc6\u522b APK"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 123
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x2454

    if-ne p1, v0, :cond_2

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    if-eqz p3, :cond_2

    .line 124
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 125
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->apkUri:Landroid/net/Uri;

    .line 126
    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->queryName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->apkName:Ljava/lang/String;

    .line 127
    iget-object p2, p0, Lcn/mhook/rpgmv/RpgmvActivity;->tvFileInfo:Landroid/widget/TextView;

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string/jumbo p1, "\u5df2\u9009\u62e9 APK"

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->apkName:Ljava/lang/String;

    :goto_0
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 128
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\n\u5df2\u9009\u62e9: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcn/mhook/rpgmv/RpgmvActivity;->apkName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->log(Ljava/lang/String;)V

    .line 129
    invoke-direct {p0}, Lcn/mhook/rpgmv/RpgmvActivity;->detect()V

    :cond_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 57
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 58
    invoke-virtual {p0}, Lcn/mhook/rpgmv/RpgmvActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v0, "layout"

    invoke-virtual {p0}, Lcn/mhook/rpgmv/RpgmvActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "activity_rpgmv"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->setContentView(I)V

    .line 60
    const-string p1, "btn_back"

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 61
    new-instance v0, Lcn/mhook/rpgmv/RpgmvActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/rpgmv/RpgmvActivity$1;-><init>(Lcn/mhook/rpgmv/RpgmvActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    :cond_0
    const-string p1, "file_info"

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->tvFileInfo:Landroid/widget/TextView;

    .line 69
    const-string/jumbo p1, "tv_result"

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->tvResult:Landroid/widget/TextView;

    .line 70
    const-string p1, "btn_start"

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->btnStart:Landroid/widget/TextView;

    .line 71
    const-string p1, "out_log"

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->outLog:Landroid/widget/TextView;

    .line 72
    const-string p1, "out_scroll"

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->outScroll:Landroid/widget/ScrollView;

    .line 74
    const-string p1, "btn_choose"

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->id(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 75
    new-instance v0, Lcn/mhook/rpgmv/RpgmvActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/rpgmv/RpgmvActivity$2;-><init>(Lcn/mhook/rpgmv/RpgmvActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    :cond_1
    iget-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->btnStart:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    .line 83
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 84
    iget-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity;->btnStart:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/rpgmv/RpgmvActivity$3;

    invoke-direct {v0, p0}, Lcn/mhook/rpgmv/RpgmvActivity$3;-><init>(Lcn/mhook/rpgmv/RpgmvActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    :cond_2
    const-string/jumbo p1, "\u9009\u62e9\u76ee\u6807 APK \u5f00\u59cb\u8bc6\u522b\uff08\u652f\u6301 RPG Maker MV / MZ / TN \u5c01\u88c5\uff09"

    invoke-direct {p0, p1}, Lcn/mhook/rpgmv/RpgmvActivity;->log(Ljava/lang/String;)V

    return-void
.end method
