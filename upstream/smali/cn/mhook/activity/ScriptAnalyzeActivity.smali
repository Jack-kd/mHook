.class public Lcn/mhook/activity/ScriptAnalyzeActivity;
.super Landroid/app/Activity;
.source "ScriptAnalyzeActivity.java"


# static fields
.field private static final REQ_FILE:I = 0x238d

.field private static final REQ_HDR:I = 0x2391

.field private static final REQ_HEX:I = 0x2390

.field private static final REQ_INNER:I = 0x238f


# instance fields
.field private btnEditHeader:Landroid/widget/TextView;

.field private btnEditInner:Landroid/widget/TextView;

.field private btnHexOuter:Landroid/widget/TextView;

.field private btnPack:Landroid/widget/TextView;

.field private btnReplaceInner:Landroid/widget/TextView;

.field private fileInfo:Landroid/widget/TextView;

.field private fileUri:Landroid/net/Uri;

.field private final fullLog:Ljava/lang/StringBuilder;

.field private final handler:Landroid/os/Handler;

.field private headerOverride:Ljava/lang/String;

.field private innerFile:Ljava/io/File;

.field private packerInfo:Lcn/mhook/analyze/SelfExtractScriptPacker$Info;

.field private running:Z

.field private scrollView:Landroid/widget/ScrollView;

.field private templateSh:Ljava/io/File;

.field private tvLog:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->handler:Landroid/os/Handler;

    .line 48
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->fullLog:Ljava/lang/StringBuilder;

    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 387
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->handler:Landroid/os/Handler;

    new-instance v1, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda8;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private copyFile(Ljava/io/File;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 357
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 358
    :try_start_0
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/high16 p2, 0x10000

    .line 359
    :try_start_1
    new-array p2, p2, [B

    .line 361
    :goto_0
    invoke-virtual {v0, p2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 362
    :cond_0
    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-void

    :catchall_0
    move-exception p2

    .line 357
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
.end method

.method private copyUri(Landroid/net/Uri;Ljava/io/File;)Z
    .locals 4

    const/4 v0, 0x0

    .line 344
    :try_start_0
    invoke-virtual {p0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 345
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    if-nez p1, :cond_1

    .line 351
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz p1, :cond_0

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :cond_0
    return v0

    :cond_1
    const/high16 p2, 0x10000

    .line 347
    :try_start_3
    new-array p2, p2, [B

    .line 349
    :goto_0
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2

    invoke-virtual {v1, p2, v0, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 351
    :cond_2
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    const/4 p2, 0x1

    if-eqz p1, :cond_3

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :cond_3
    return p2

    :catchall_0
    move-exception p2

    .line 344
    :try_start_6
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_7
    invoke-virtual {p2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_4

    :try_start_8
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_9
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_2
    throw p2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :catchall_4
    return v0
.end method

.method private doPack()V
    .locals 2

    .line 298
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 302
    :cond_0
    iget-boolean v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->running:Z

    if-eqz v0, :cond_1

    const-string/jumbo v0, "\u6b63\u5728\u5904\u7406\u4e2d"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    .line 303
    iput-boolean v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->running:Z

    .line 304
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnPack:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 305
    const-string v0, "==== \u5f00\u59cb\u6253\u5305 ===="

    invoke-direct {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    .line 306
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda12;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 338
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    .line 299
    :cond_2
    :goto_0
    const-string/jumbo v0, "\u8bf7\u5148\u5206\u6790"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 376
    invoke-virtual {p0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private editHeader()V
    .locals 3

    .line 264
    const-string v0, ""

    iget-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 268
    :cond_0
    iget-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->headerOverride:Ljava/lang/String;

    if-nez v1, :cond_2

    .line 271
    :try_start_0
    iget-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    invoke-static {v1}, Lcn/mhook/analyze/SelfExtractScriptPacker;->inspect(Ljava/io/File;)Lcn/mhook/analyze/SelfExtractScriptPacker$Info;

    move-result-object v1

    .line 272
    iget-object v2, v1, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->headerText:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, v1, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->headerText:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_2
    move-object v0, v1

    .line 277
    :catchall_0
    :goto_0
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcn/mhook/activity/TextEditorActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 278
    const-string/jumbo v2, "te_text"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 279
    const-string/jumbo v0, "te_title"

    const-string/jumbo v2, "\u7f16\u8f91\u5916\u5c42\u811a\u672c"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v0, 0x2391

    .line 280
    invoke-virtual {p0, v1, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 265
    :cond_3
    :goto_1
    const-string/jumbo v0, "\u8bf7\u5148\u5206\u6790"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private ensureStoragePermission()V
    .locals 4

    .line 148
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    .line 0
    const-string v1, "package:"

    .line 148
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_0

    .line 149
    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v0, :cond_1

    .line 151
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 152
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 153
    invoke-virtual {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 155
    :catchall_0
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 159
    :cond_0
    invoke-virtual {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    .line 161
    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/16 v0, 0x238e

    invoke-virtual {p0, v1, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->requestPermissions([Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_1
    :goto_0
    return-void
.end method

.method private static fmtSize(J)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_0

    .line 380
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " B"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    if-gez v0, :cond_1

    .line 381
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f KB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 382
    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    div-double/2addr p0, v1

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.2f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private openHexEditor()V
    .locals 3

    .line 253
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 257
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcn/mhook/activity/HexEditorActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 258
    iget-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "hex_path"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 259
    const-string v1, "hex_title"

    const-string/jumbo v2, "\u7f16\u8f91\u5185\u5c42\u4e8c\u8fdb\u5236"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x2390

    .line 260
    invoke-virtual {p0, v0, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 254
    :cond_1
    :goto_0
    const-string/jumbo v0, "\u8bf7\u5148\u5206\u6790\u51fa\u5185\u5c42\u8f7d\u8377"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private openOuterHex()V
    .locals 3

    .line 285
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 289
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcn/mhook/activity/HexEditorActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 290
    iget-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "hex_path"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 291
    const-string v1, "hex_title"

    const-string/jumbo v2, "\u5916\u5c42 sh\uff08\u5341\u516d\u8fdb\u5236\uff09"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 292
    invoke-virtual {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 286
    :cond_1
    :goto_0
    const-string/jumbo v0, "\u8bf7\u5148\u5206\u6790"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private pickFile(ILjava/lang/String;)V
    .locals 3

    .line 92
    const-string v0, "android.intent.category.OPENABLE"

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 93
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 94
    invoke-virtual {v1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 95
    invoke-virtual {p0, v1, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 98
    :catchall_0
    :try_start_1
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.GET_CONTENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 99
    invoke-virtual {v1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 100
    invoke-virtual {v1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 101
    invoke-virtual {p0, v1, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 103
    :catchall_1
    const-string/jumbo p1, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static readAll(Ljava/io/File;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 366
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x1000000

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 367
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p0, 0x10000

    .line 368
    :try_start_0
    new-array p0, p0, [B

    .line 370
    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 371
    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 372
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    .line 367
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private setActionsEnabled(Z)V
    .locals 5

    .line 169
    sget v0, Lcn/mhook/mhook/R$id;->btn_edit_inner:I

    sget v1, Lcn/mhook/mhook/R$id;->btn_replace_inner:I

    sget v2, Lcn/mhook/mhook/R$id;->btn_edit_header:I

    sget v3, Lcn/mhook/mhook/R$id;->btn_hex_outer:I

    sget v4, Lcn/mhook/mhook/R$id;->btn_pack:I

    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x5

    if-ge v1, v2, :cond_2

    .line 171
    aget v2, v0, v1

    .line 172
    invoke-virtual {p0, v2}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 174
    invoke-virtual {v2, p1}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p1, :cond_0

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_0
    const v3, 0x3ecccccd    # 0.4f

    .line 175
    :goto_1
    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private startAnalyze()V
    .locals 2

    const/4 v0, 0x1

    .line 183
    iput-boolean v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->running:Z

    .line 184
    const-string v0, "==== \u5f00\u59cb\u5206\u6790 ===="

    invoke-direct {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    .line 185
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda11;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 247
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$appendLog$19$cn-mhook-activity-ScriptAnalyzeActivity()V
    .locals 2

    .line 394
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->scrollView:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method synthetic lambda$appendLog$20$cn-mhook-activity-ScriptAnalyzeActivity(Ljava/lang/String;)V
    .locals 3

    .line 388
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->fullLog:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0xa

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 389
    iget-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->fullLog:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 390
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const v1, 0xea60

    if-le v0, v1, :cond_0

    .line 391
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2026\uff08\u524d\u9762\u65e5\u5fd7\u5df2\u7701\u7565\uff09\n"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 393
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->tvLog:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 394
    iget-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->scrollView:Landroid/widget/ScrollView;

    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda0;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$doPack$15$cn-mhook-activity-ScriptAnalyzeActivity(Ljava/lang/String;)V
    .locals 2

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u6253\u5305\u5b8c\u6210\uff1apacked_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".sh"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$doPack$16$cn-mhook-activity-ScriptAnalyzeActivity()V
    .locals 1

    .line 330
    const-string/jumbo v0, "\u6253\u5305\u5931\u8d25"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$doPack$17$cn-mhook-activity-ScriptAnalyzeActivity()V
    .locals 2

    .line 336
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnPack:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    return-void
.end method

.method synthetic lambda$doPack$18$cn-mhook-activity-ScriptAnalyzeActivity()V
    .locals 8

    .line 0
    const-string v0, "packed_"

    const-string/jumbo v1, "\u5185\u5c42\u8f7d\u8377\uff1a"

    const/4 v2, 0x0

    .line 309
    :try_start_0
    iget-object v3, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 310
    iget-object v3, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    invoke-static {v3}, Lcn/mhook/activity/ScriptAnalyzeActivity;->readAll(Ljava/io/File;)[B

    move-result-object v3

    .line 311
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v1, v3

    int-to-long v5, v1

    invoke-static {v5, v6}, Lcn/mhook/activity/ScriptAnalyzeActivity;->fmtSize(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    goto :goto_0

    .line 313
    :cond_0
    const-string/jumbo v1, "\u65e0\u5185\u5c42\u8f7d\u8377\uff0c\u6309\u539f\u8f7d\u8377\u56de\u5199"

    invoke-direct {p0, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    const/4 v3, 0x0

    .line 315
    :goto_0
    new-instance v1, Ljava/io/File;

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v4}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    const-string v5, "mhook_dump"

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 317
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 318
    :cond_1
    new-instance v4, Ljava/text/SimpleDateFormat;

    const-string/jumbo v5, "yyyyMMdd_HHmmss"

    invoke-direct {v4, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/util/Date;

    invoke-direct {v5}, Ljava/util/Date;-><init>()V

    invoke-virtual {v4, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    .line 319
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ".sh"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v5, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 321
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    iget-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->headerOverride:Ljava/lang/String;

    const/4 v6, -0x1

    invoke-static {v0, v1, v3, v5, v6}, Lcn/mhook/analyze/SelfExtractScriptPacker;->packToFile(Ljava/io/File;Ljava/lang/String;[BLjava/io/File;I)Lcn/mhook/analyze/SelfExtractScriptPacker$Result;

    move-result-object v0

    .line 323
    iget-object v1, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Result;->log:Ljava/lang/String;

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    move v6, v2

    :goto_1
    if-ge v6, v3, :cond_2

    aget-object v7, v1, v6

    invoke-direct {p0, v7}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 325
    :cond_2
    iget-boolean v0, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Result;->ok:Z

    if-eqz v0, :cond_3

    .line 326
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 327
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u2705 \u6253\u5305\u6210\u529f\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    .line 328
    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, v4}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda5;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_2

    .line 330
    :cond_3
    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda6;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 335
    :goto_2
    iput-boolean v2, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->running:Z

    .line 336
    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda7;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    :goto_3
    invoke-virtual {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    .line 333
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u6253\u5305\u5f02\u5e38\uff1a"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 335
    iput-boolean v2, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->running:Z

    .line 336
    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda7;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    goto :goto_3

    :catchall_1
    move-exception v0

    .line 335
    iput-boolean v2, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->running:Z

    .line 336
    new-instance v1, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda7;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p0, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 337
    throw v0
.end method

.method synthetic lambda$onActivityResult$8$cn-mhook-activity-ScriptAnalyzeActivity()V
    .locals 1

    .line 127
    const-string/jumbo v0, "\u5185\u5c42\u5df2\u66ff\u6362\uff0c\u53ef\u6253\u5305"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onActivityResult$9$cn-mhook-activity-ScriptAnalyzeActivity(Landroid/net/Uri;)V
    .locals 2

    .line 0
    const-string/jumbo v0, "\u5df2\u66ff\u6362\u5185\u5c42\uff1a"

    .line 125
    :try_start_0
    iget-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    invoke-direct {p0, p1, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->copyUri(Landroid/net/Uri;Ljava/io/File;)Z

    .line 126
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " ("

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->fmtSize(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ")"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    .line 127
    new-instance p1, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda10;

    invoke-direct {p1, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda10;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 129
    :catchall_0
    const-string/jumbo p1, "\u66ff\u6362\u5185\u5c42\u5931\u8d25"

    invoke-direct {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$0$cn-mhook-activity-ScriptAnalyzeActivity(Landroid/view/View;)V
    .locals 0

    .line 62
    invoke-virtual {p0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->finish()V

    return-void
.end method

.method synthetic lambda$onCreate$1$cn-mhook-activity-ScriptAnalyzeActivity(Landroid/view/View;)V
    .locals 1

    .line 0
    const/16 p1, 0x238d

    .line 76
    const-string v0, "*/*"

    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->pickFile(ILjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$2$cn-mhook-activity-ScriptAnalyzeActivity(Landroid/view/View;)V
    .locals 0

    .line 78
    iget-boolean p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->running:Z

    if-eqz p1, :cond_0

    const-string/jumbo p1, "\u6b63\u5728\u5206\u6790\u4e2d"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 79
    :cond_0
    iget-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->fileUri:Landroid/net/Uri;

    if-nez p1, :cond_1

    const-string/jumbo p1, "\u8bf7\u5148\u9009\u62e9\u6587\u4ef6"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 80
    :cond_1
    invoke-direct {p0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->startAnalyze()V

    return-void
.end method

.method synthetic lambda$onCreate$3$cn-mhook-activity-ScriptAnalyzeActivity(Landroid/view/View;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->openHexEditor()V

    return-void
.end method

.method synthetic lambda$onCreate$4$cn-mhook-activity-ScriptAnalyzeActivity(Landroid/view/View;)V
    .locals 1

    .line 0
    const/16 p1, 0x238f

    .line 83
    const-string v0, "*/*"

    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->pickFile(ILjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$5$cn-mhook-activity-ScriptAnalyzeActivity(Landroid/view/View;)V
    .locals 0

    .line 84
    invoke-direct {p0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->editHeader()V

    return-void
.end method

.method synthetic lambda$onCreate$6$cn-mhook-activity-ScriptAnalyzeActivity(Landroid/view/View;)V
    .locals 0

    .line 85
    invoke-direct {p0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->openOuterHex()V

    return-void
.end method

.method synthetic lambda$onCreate$7$cn-mhook-activity-ScriptAnalyzeActivity(Landroid/view/View;)V
    .locals 0

    .line 86
    invoke-direct {p0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->doPack()V

    return-void
.end method

.method synthetic lambda$startAnalyze$10$cn-mhook-activity-ScriptAnalyzeActivity(Ljava/lang/String;)V
    .locals 0

    .line 198
    invoke-direct {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startAnalyze$11$cn-mhook-activity-ScriptAnalyzeActivity()V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 209
    invoke-direct {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->setActionsEnabled(Z)V

    return-void
.end method

.method synthetic lambda$startAnalyze$12$cn-mhook-activity-ScriptAnalyzeActivity()V
    .locals 3

    .line 214
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnEditHeader:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 215
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnEditHeader:Landroid/widget/TextView;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 216
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->packerInfo:Lcn/mhook/analyze/SelfExtractScriptPacker$Info;

    iget v0, v0, Lcn/mhook/analyze/SelfExtractScriptPacker$Info;->payloadOffset:I

    if-lez v0, :cond_0

    .line 217
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnPack:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 218
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnPack:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    :cond_0
    return-void
.end method

.method synthetic lambda$startAnalyze$13$cn-mhook-activity-ScriptAnalyzeActivity()V
    .locals 1

    .line 237
    const-string/jumbo v0, "\u5206\u6790\u5b8c\u6210"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startAnalyze$14$cn-mhook-activity-ScriptAnalyzeActivity()V
    .locals 7

    .line 0
    const-string/jumbo v0, "\u6587\u4ef6\uff1a"

    const/4 v1, 0x0

    .line 187
    :try_start_0
    new-instance v2, Ljava/io/File;

    invoke-virtual {p0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "script_analyze"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 188
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 189
    :cond_0
    new-instance v3, Ljava/io/File;

    const-string/jumbo v4, "template.sh"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v3, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    .line 190
    iget-object v4, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->fileUri:Landroid/net/Uri;

    invoke-direct {p0, v4, v3}, Lcn/mhook/activity/ScriptAnalyzeActivity;->copyUri(Landroid/net/Uri;Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 191
    const-string/jumbo v0, "\u8bfb\u53d6\u6587\u4ef6\u5931\u8d25"

    invoke-direct {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 245
    iput-boolean v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->running:Z

    return-void

    .line 194
    :cond_1
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " ("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcn/mhook/activity/ScriptAnalyzeActivity;->fmtSize(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    .line 196
    new-instance v0, Ljava/io/File;

    const-string v3, "out"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 197
    iget-object v3, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    new-instance v4, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda1;

    invoke-direct {v4, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda1;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-static {v3, v0, v4}, Lcn/mhook/analyze/SelfExtractScriptAnalyzer;->analyze(Ljava/io/File;Ljava/io/File;Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Log;)Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;

    move-result-object v0

    .line 200
    iget-object v3, v0, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;->report:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string v3, "(\u65e0\u7ed3\u679c)"

    goto :goto_0

    :cond_2
    iget-object v3, v0, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;->report:Ljava/lang/String;

    :goto_0
    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v4, v3

    move v5, v1

    :goto_1
    if-ge v5, v4, :cond_3

    aget-object v6, v3, v5

    invoke-direct {p0, v6}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 203
    :cond_3
    iget-object v3, v0, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;->innerPayload:Ljava/io/File;

    if-eqz v3, :cond_4

    iget-object v3, v0, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;->innerPayload:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 204
    new-instance v3, Ljava/io/File;

    const-string v4, "inner.bin"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v3, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    .line 205
    iget-object v0, v0, Lcn/mhook/analyze/SelfExtractScriptAnalyzer$Result;->innerPayload:Ljava/io/File;

    iget-object v2, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    invoke-direct {p0, v0, v2}, Lcn/mhook/activity/ScriptAnalyzeActivity;->copyFile(Ljava/io/File;Ljava/io/File;)V

    const/4 v0, 0x0

    .line 206
    iput-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->headerOverride:Ljava/lang/String;

    .line 207
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    invoke-static {v0}, Lcn/mhook/analyze/SelfExtractScriptPacker;->inspect(Ljava/io/File;)Lcn/mhook/analyze/SelfExtractScriptPacker$Info;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->packerInfo:Lcn/mhook/analyze/SelfExtractScriptPacker$Info;

    .line 208
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u5185\u5c42\u5df2\u5c31\u7eea\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcn/mhook/activity/ScriptAnalyzeActivity;->fmtSize(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, "\uff08\u53ef\u5341\u516d\u8fdb\u5236\u7f16\u8f91\u540e\u56de\u5199\uff09"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    .line 209
    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda2;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_2

    .line 211
    :cond_4
    const-string/jumbo v0, "\u672a\u8fd8\u539f\u51fa\u5185\u5c42\u8f7d\u8377\uff08\u53ef\u80fd\u4e0d\u662f\u81ea\u89e3\u538b sh\uff09\uff1b\u53ef\u76f4\u63a5\u7f16\u8f91\u811a\u672c\u5934\u540e\u6253\u5305"

    invoke-direct {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    .line 212
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->templateSh:Ljava/io/File;

    invoke-static {v0}, Lcn/mhook/analyze/SelfExtractScriptPacker;->inspect(Ljava/io/File;)Lcn/mhook/analyze/SelfExtractScriptPacker$Info;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->packerInfo:Lcn/mhook/analyze/SelfExtractScriptPacker$Info;

    .line 213
    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda3;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 224
    :goto_2
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz v0, :cond_6

    .line 226
    :try_start_2
    new-instance v0, Ljava/io/File;

    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v2}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    const-string v3, "mhook_dump"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 228
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_5

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 229
    :cond_5
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string/jumbo v3, "yyyyMMdd_HHmmss"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    .line 230
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "script_inner_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ".bin"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 231
    iget-object v0, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    invoke-direct {p0, v0, v3}, Lcn/mhook/activity/ScriptAnalyzeActivity;->copyFile(Ljava/io/File;Ljava/io/File;)V

    .line 232
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u5df2\u5bfc\u51fa\u5185\u5c42\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    .line 234
    :try_start_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    .line 237
    :cond_6
    :goto_3
    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda4;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    .line 239
    :try_start_4
    const-string/jumbo v2, "\u53d1\u751f\u9519\u8bef\uff0c\u4efb\u52a1\u5df2\u4e2d\u6b62"

    invoke-direct {p0, v2}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 241
    :try_start_5
    const-string v2, "mhook.internal"

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 245
    :catchall_2
    :goto_4
    iput-boolean v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->running:Z

    return-void

    :catchall_3
    move-exception v0

    iput-boolean v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->running:Z

    .line 246
    throw v0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 110
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_6

    if-nez p3, :cond_0

    goto/16 :goto_1

    :cond_0
    const/16 p2, 0x238d

    if-ne p1, p2, :cond_1

    .line 113
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->fileUri:Landroid/net/Uri;

    if-eqz p1, :cond_6

    .line 115
    iget-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->fileInfo:Landroid/widget/TextView;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u6587\u4ef6\uff1a"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->fileUri:Landroid/net/Uri;

    invoke-virtual {p3}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 116
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u5df2\u9009\u62e9\uff1a"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->fileUri:Landroid/net/Uri;

    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 117
    iput-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->headerOverride:Ljava/lang/String;

    const/4 p1, 0x0

    .line 118
    invoke-direct {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->setActionsEnabled(Z)V

    return-void

    :cond_1
    const/16 p2, 0x238f

    if-ne p1, p2, :cond_3

    .line 121
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 122
    iget-object p2, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    if-nez p2, :cond_2

    goto/16 :goto_1

    .line 123
    :cond_2
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda9;

    invoke-direct {p3, p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda9;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;Landroid/net/Uri;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 131
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    return-void

    :cond_3
    const/16 p2, 0x2390

    if-ne p1, p2, :cond_5

    .line 133
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u5185\u5c42\u5df2\u4fdd\u5b58\u4fee\u6539\uff1a"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->innerFile:Ljava/io/File;

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide p2

    invoke-static {p2, p3}, Lcn/mhook/activity/ScriptAnalyzeActivity;->fmtSize(J)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_4
    const-string p2, "?"

    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    .line 134
    const-string/jumbo p1, "\u5185\u5c42\u4fee\u6539\u5df2\u4fdd\u5b58\uff0c\u53ef\u6253\u5305"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_5
    const/16 p2, 0x2391

    if-ne p1, p2, :cond_6

    .line 136
    const-string/jumbo p1, "te_result"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 138
    iput-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->headerOverride:Ljava/lang/String;

    .line 139
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u811a\u672c\u5934\u5df2\u4fee\u6539\uff08"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string p3, "\n"

    invoke-virtual {p1, p3, v0}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p3

    array-length p3, p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u884c\uff0c"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 140
    invoke-virtual {p1, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    array-length p1, p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5b57\u8282\uff09\uff0c\u6253\u5305\u65f6 tail -n +N \u81ea\u52a8\u6821\u6b63"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 139
    invoke-direct {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->appendLog(Ljava/lang/String;)V

    .line 141
    const-string/jumbo p1, "\u811a\u672c\u5934\u5df2\u66f4\u65b0"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 60
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 61
    sget p1, Lcn/mhook/mhook/R$layout;->activity_script_analyze:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->setContentView(I)V

    .line 62
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda13;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    invoke-direct {p0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->ensureStoragePermission()V

    .line 65
    sget p1, Lcn/mhook/mhook/R$id;->file_info:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->fileInfo:Landroid/widget/TextView;

    .line 66
    sget p1, Lcn/mhook/mhook/R$id;->tv_log:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->tvLog:Landroid/widget/TextView;

    .line 67
    sget p1, Lcn/mhook/mhook/R$id;->scroll_log:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->scrollView:Landroid/widget/ScrollView;

    .line 68
    sget p1, Lcn/mhook/mhook/R$id;->btn_choose:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 69
    sget v0, Lcn/mhook/mhook/R$id;->btn_start:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 70
    sget v1, Lcn/mhook/mhook/R$id;->btn_edit_inner:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnEditInner:Landroid/widget/TextView;

    .line 71
    sget v1, Lcn/mhook/mhook/R$id;->btn_replace_inner:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnReplaceInner:Landroid/widget/TextView;

    .line 72
    sget v1, Lcn/mhook/mhook/R$id;->btn_edit_header:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnEditHeader:Landroid/widget/TextView;

    .line 73
    sget v1, Lcn/mhook/mhook/R$id;->btn_hex_outer:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnHexOuter:Landroid/widget/TextView;

    .line 74
    sget v1, Lcn/mhook/mhook/R$id;->btn_pack:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnPack:Landroid/widget/TextView;

    .line 76
    new-instance v1, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda14;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 77
    new-instance p1, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda15;

    invoke-direct {p1, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda15;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    iget-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnEditInner:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda16;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    iget-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnReplaceInner:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda17;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 84
    iget-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnEditHeader:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda18;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 85
    iget-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnHexOuter:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda19;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 86
    iget-object p1, p0, Lcn/mhook/activity/ScriptAnalyzeActivity;->btnPack:Landroid/widget/TextView;

    new-instance v0, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ScriptAnalyzeActivity$$ExternalSyntheticLambda20;-><init>(Lcn/mhook/activity/ScriptAnalyzeActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p1, 0x0

    .line 87
    invoke-direct {p0, p1}, Lcn/mhook/activity/ScriptAnalyzeActivity;->setActionsEnabled(Z)V

    return-void
.end method
