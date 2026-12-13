.class public Lcn/mhook/fragment/page/RootlessDumpPage;
.super Ljava/lang/Object;
.source "RootlessDumpPage.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# static fields
.field private static final REQ_APK:I = 0x238c


# instance fields
.field private apkName:Ljava/lang/String;

.field private apkUri:Landroid/net/Uri;

.field private btnStart:Landroid/widget/TextView;

.field private busy:Z

.field private fileInfo:Landroid/widget/TextView;

.field private final host:Landroid/app/Activity;

.field private final logBuf:Ljava/lang/StringBuilder;

.field private outLog:Landroid/widget/TextView;

.field private final root:Landroid/view/View;


# direct methods
.method static bridge synthetic -$$Nest$fgetapkUri(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/net/Uri;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->apkUri:Landroid/net/Uri;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbtnStart(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->btnStart:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbusy(Lcn/mhook/fragment/page/RootlessDumpPage;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->busy:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->host:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlogBuf(Lcn/mhook/fragment/page/RootlessDumpPage;)Ljava/lang/StringBuilder;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->logBuf:Ljava/lang/StringBuilder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetoutLog(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->outLog:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetroot(Lcn/mhook/fragment/page/RootlessDumpPage;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->root:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcn/mhook/fragment/page/RootlessDumpPage;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseSelf(Lcn/mhook/fragment/page/RootlessDumpPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/RootlessDumpPage;->closeSelf()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mexportToDownload(Lcn/mhook/fragment/page/RootlessDumpPage;Ljava/io/File;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/RootlessDumpPage;->exportToDownload(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mlog(Lcn/mhook/fragment/page/RootlessDumpPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/RootlessDumpPage;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartPatch(Lcn/mhook/fragment/page/RootlessDumpPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/RootlessDumpPage;->startPatch()V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->apkName:Ljava/lang/String;

    .line 42
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->logBuf:Ljava/lang/StringBuilder;

    .line 51
    iput-object p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->host:Landroid/app/Activity;

    .line 52
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$layout;->page_rootlessdump:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->root:Landroid/view/View;

    return-void
.end method

.method private closeSelf()V
    .locals 0

    return-void
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/RootlessDumpPage;
    .locals 1

    .line 45
    new-instance v0, Lcn/mhook/fragment/page/RootlessDumpPage;

    invoke-direct {v0, p0, p1}, Lcn/mhook/fragment/page/RootlessDumpPage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 46
    invoke-direct {v0}, Lcn/mhook/fragment/page/RootlessDumpPage;->initViews()V

    return-object v0
.end method

.method private exportToDownload(Ljava/io/File;)Ljava/lang/String;
    .locals 8

    const-string v0, "mhook_dump/"

    const-string v1, "rootless_dump_"

    .line 231
    :try_start_0
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyyMMdd_HHmmss"

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 232
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".apk"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 233
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/4 v4, 0x0

    const/4 v5, -0x1

    const/high16 v6, 0x10000

    if-lt v2, v3, :cond_3

    .line 234
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 235
    const-string v2, "_display_name"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    const-string v2, "mime_type"

    const-string v3, "application/vnd.android.package-archive"

    invoke-virtual {v0, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 237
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

    .line 238
    iget-object v2, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->host:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v3, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v2, v3, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 240
    iget-object v2, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->host:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0

    check-cast v0, Ljava/io/FileOutputStream;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    .line 241
    :try_start_1
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 242
    :try_start_2
    new-array p1, v6, [B

    .line 244
    :goto_0
    invoke-virtual {v2, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-eq v3, v5, :cond_0

    invoke-virtual {v0, p1, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 245
    :cond_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_1

    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 246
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

    .line 240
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

    .line 249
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

    .line 251
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 252
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    .line 253
    :try_start_9
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 254
    :try_start_a
    new-array p1, v6, [B

    .line 256
    :goto_3
    invoke-virtual {v1, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v3

    if-eq v3, v5, :cond_4

    invoke-virtual {v0, p1, v4, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_3

    .line 257
    :cond_4
    :try_start_b
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :try_start_c
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 258
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    return-object p1

    :catchall_4
    move-exception p1

    .line 252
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

    .line 261
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5bfc\u51fa\u5f02\u5e38\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/RootlessDumpPage;->log(Ljava/lang/String;)V

    :cond_5
    const/4 p1, 0x0

    return-object p1
.end method

.method private initViews()V
    .locals 2

    .line 65
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->file_info:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->fileInfo:Landroid/widget/TextView;

    .line 66
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->out_log:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->outLog:Landroid/widget/TextView;

    .line 67
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_start:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->btnStart:Landroid/widget/TextView;

    .line 68
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/RootlessDumpPage$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/RootlessDumpPage$1;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_choose:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/RootlessDumpPage$2;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/RootlessDumpPage$2;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->out_clear:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/RootlessDumpPage$3;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/RootlessDumpPage$3;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->btnStart:Landroid/widget/TextView;

    new-instance v1, Lcn/mhook/fragment/page/RootlessDumpPage$4;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/RootlessDumpPage$4;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private log(Ljava/lang/String;)V
    .locals 2

    .line 267
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->host:Landroid/app/Activity;

    new-instance v1, Lcn/mhook/fragment/page/RootlessDumpPage$6;

    invoke-direct {v1, p0, p1}, Lcn/mhook/fragment/page/RootlessDumpPage$6;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private queryName()Ljava/lang/String;
    .locals 7

    .line 126
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->apkUri:Landroid/net/Uri;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x0

    if-eqz v1, :cond_1

    .line 129
    :try_start_1
    const-string v2, "_display_name"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_0

    .line 130
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 132
    :cond_0
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 133
    throw v0

    .line 135
    :cond_1
    :goto_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->apkUri:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_2
    return-object v0

    .line 138
    :catchall_1
    const-string v0, "APK"

    return-object v0
.end method

.method private startPatch()V
    .locals 2

    .line 143
    iget-boolean v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 144
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->apkUri:Landroid/net/Uri;

    if-nez v0, :cond_1

    .line 145
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u8bf7\u5148\u9009\u62e9 APK"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 148
    iput-boolean v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->busy:Z

    .line 149
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->btnStart:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 150
    const-string v0, "\n==== \u5f00\u59cb\u91cd\u6253\u5305\u5206\u6790 ===="

    invoke-direct {p0, v0}, Lcn/mhook/fragment/page/RootlessDumpPage;->log(Ljava/lang/String;)V

    .line 151
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/fragment/page/RootlessDumpPage$5;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/RootlessDumpPage$5;-><init>(Lcn/mhook/fragment/page/RootlessDumpPage;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 226
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 57
    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->root:Landroid/view/View;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x238c

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    .line 115
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 116
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->apkUri:Landroid/net/Uri;

    .line 117
    invoke-direct {p0}, Lcn/mhook/fragment/page/RootlessDumpPage;->queryName()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->apkName:Ljava/lang/String;

    .line 118
    iget-object p1, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->fileInfo:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u5df2\u9009\u62e9\uff1a"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->apkName:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcn/mhook/fragment/page/RootlessDumpPage;->apkName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/RootlessDumpPage;->log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
