.class public Lcn/mhook/activity/xp/XpModuleAiActivity;
.super Landroid/app/Activity;
.source "XpModuleAiActivity.java"


# static fields
.field private static final REQ_PICK_APK:I = 0x2334


# instance fields
.field private apkFile:Ljava/io/File;

.field private extractedDump:Ljava/lang/String;

.field private extracting:Z

.field private handler:Landroid/os/Handler;

.field private outputView:Landroid/widget/TextView;

.field private parsedList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/alibaba/fastjson/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private running:Z

.field private scrollView:Landroid/widget/ScrollView;

.field private statusView:Landroid/widget/TextView;

.field private timeFmt:Ljava/text/SimpleDateFormat;


# direct methods
.method static bridge synthetic -$$Nest$fgetapkFile(Lcn/mhook/activity/xp/XpModuleAiActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->apkFile:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetoutputView(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->outputView:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetparsedList(Lcn/mhook/activity/xp/XpModuleAiActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->parsedList:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrollView(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->scrollView:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputapkFile(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/io/File;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->apkFile:Ljava/io/File;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputextractedDump(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->extractedDump:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputextracting(Lcn/mhook/activity/xp/XpModuleAiActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->extracting:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputparsedList(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->parsedList:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrunning(Lcn/mhook/activity/xp/XpModuleAiActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->running:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mappendLog(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcopyUri(Lcn/mhook/activity/xp/XpModuleAiActivity;Landroid/net/Uri;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/xp/XpModuleAiActivity;->copyUri(Landroid/net/Uri;Ljava/io/File;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mextractAndShow(Lcn/mhook/activity/xp/XpModuleAiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->extractAndShow()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mimportAll(Lcn/mhook/activity/xp/XpModuleAiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->importAll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpickApk(Lcn/mhook/activity/xp/XpModuleAiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->pickApk()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mqueryName(Lcn/mhook/activity/xp/XpModuleAiActivity;Landroid/net/Uri;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->queryName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrunAi(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->runAi(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mscrollBottom(Lcn/mhook/activity/xp/XpModuleAiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->scrollBottom()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetStatus(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->setStatus(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowExtractResult(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;J)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcn/mhook/activity/xp/XpModuleAiActivity;->showExtractResult(Ljava/lang/String;J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartAiAnalyze(Lcn/mhook/activity/xp/XpModuleAiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->startAiAnalyze()V

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 44
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 48
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->handler:Landroid/os/Handler;

    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->running:Z

    .line 54
    iput-boolean v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->extracting:Z

    .line 57
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->timeFmt:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 6

    .line 445
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->timeFmt:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 446
    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->outputView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    .line 447
    const-string/jumbo v2, "\u5206\u6790\u8fc7\u7a0b\u5c06\u5728\u8fd9\u91cc\u5b9e\u65f6\u663e\u793a"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, ""

    if-eqz v2, :cond_0

    move-object v1, v3

    .line 448
    :cond_0
    iget-object v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->outputView:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_0

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 449
    invoke-direct {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->scrollBottom()V

    return-void
.end method

.method private copyApk(Landroid/net/Uri;)V
    .locals 2

    .line 139
    const-string/jumbo v0, "\u9009\u62e9\u6a21\u5757 APK\uff0c\u5f00\u59cb\u590d\u5236\u5230\u7f13\u5b58\u2026"

    invoke-direct {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->appendLog(Ljava/lang/String;)V

    .line 140
    const-string/jumbo v0, "\u6b63\u5728\u590d\u5236 APK\u2026"

    invoke-direct {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->setStatus(Ljava/lang/String;)V

    .line 141
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$7;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/xp/XpModuleAiActivity$7;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;Landroid/net/Uri;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 172
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private copyUri(Landroid/net/Uri;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 193
    invoke-virtual {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 194
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 p2, 0x2000

    .line 195
    :try_start_1
    new-array p2, p2, [B

    .line 197
    :goto_0
    invoke-virtual {p1, p2}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_0

    const/4 v2, 0x0

    .line 198
    invoke-virtual {v0, p2, v2, v1}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 200
    :cond_0
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    :cond_1
    return-void

    :catchall_0
    move-exception p2

    .line 193
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p2

    if-eqz p1, :cond_2

    :try_start_5
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p2
.end method

.method private extractAndRunAi()V
    .locals 2

    .line 262
    iget-boolean v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->extracting:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->running:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 263
    iput-boolean v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->running:Z

    const/4 v0, 0x0

    .line 264
    iput-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->parsedList:Ljava/util/List;

    .line 265
    sget v0, Lcn/mhook/mhook/R$id;->xpai_import_btn:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    .line 266
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->outputView:Landroid/widget/TextView;

    const-string/jumbo v1, "\u5206\u6790\u8fc7\u7a0b\u5c06\u5728\u8fd9\u91cc\u5b9e\u65f6\u663e\u793a"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    const-string v0, "[\u63d0\u53d6] \u7528 dexlib2 \u63d0\u53d6 hook \u70b9\u2026"

    invoke-direct {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->appendLog(Ljava/lang/String;)V

    .line 268
    const-string/jumbo v0, "\u6b63\u5728\u63d0\u53d6 hook \u70b9\u2026"

    invoke-direct {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->setStatus(Ljava/lang/String;)V

    .line 269
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$9;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$9;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 295
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private extractAndShow()V
    .locals 2

    .line 225
    iget-boolean v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->extracting:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 226
    iput-boolean v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->extracting:Z

    .line 227
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->outputView:Landroid/widget/TextView;

    const-string/jumbo v1, "\u5206\u6790\u8fc7\u7a0b\u5c06\u5728\u8fd9\u91cc\u5b9e\u65f6\u663e\u793a"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 228
    const-string v0, "[\u63d0\u53d6] \u7528 dexlib2 \u63d0\u53d6 hook \u70b9\u2026"

    invoke-direct {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->appendLog(Ljava/lang/String;)V

    .line 229
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$8;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$8;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 258
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private importAll()V
    .locals 12

    .line 402
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->parsedList:Ljava/util/List;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 407
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->parsedList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/alibaba/fastjson/JSONObject;

    .line 408
    const-string v5, "appPkg"

    invoke-virtual {v4, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 409
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 413
    :cond_1
    const-string v5, ""

    invoke-static {v6, v6, v5, v4}, Lcn/mhook/ai/ResultParser;->buildHookConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v10

    .line 414
    const-string/jumbo v4, "time"

    invoke-static {}, Lcom/tamsiree/rxkit/RxTimeTool;->getCurTimeString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v4, v5}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 415
    invoke-virtual {v10}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5ToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 416
    const-string v4, "keyStr"

    invoke-virtual {v10, v4, v9}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v4, 0x1

    .line 417
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-static/range {v6 .. v11}, Lcn/mhook/mhook/contentprovider/jsonCfg;->addCfg(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object v4

    .line 418
    sget-object v5, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 420
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5bfc\u5165\u5b8c\u6210\uff1a\u65b0\u589e "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " \u4e2a\uff0c\u8df3\u8fc7 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " \u4e2a\uff08\u5df2\u5b58\u5728\u6216\u65e0\u6548\uff09\u3002"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->appendLog(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 421
    iput-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->parsedList:Ljava/util/List;

    .line 422
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 423
    const-string/jumbo v0, "\u5bfc\u5165\u5b8c\u6210\u3002"

    invoke-direct {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->setStatus(Ljava/lang/String;)V

    return-void

    .line 403
    :cond_4
    :goto_2
    const-string/jumbo v0, "\u6ca1\u6709\u53ef\u5bfc\u5165\u7684\u914d\u7f6e"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private initView()V
    .locals 2

    .line 68
    sget v0, Lcn/mhook/mhook/R$id;->xpai_status:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->statusView:Landroid/widget/TextView;

    .line 69
    sget v0, Lcn/mhook/mhook/R$id;->xpai_output:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->outputView:Landroid/widget/TextView;

    .line 70
    sget v0, Lcn/mhook/mhook/R$id;->xpai_scroll:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    iput-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->scrollView:Landroid/widget/ScrollView;

    .line 72
    sget v0, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$1;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$1;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 78
    sget v0, Lcn/mhook/mhook/R$id;->xpai_clear:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$2;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$2;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 85
    sget v0, Lcn/mhook/mhook/R$id;->xpai_select_btn:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$3;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$3;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    sget v0, Lcn/mhook/mhook/R$id;->xpai_run_btn:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$4;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$4;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    sget v0, Lcn/mhook/mhook/R$id;->xpai_import_btn:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$5;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$5;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    sget v0, Lcn/mhook/mhook/R$id;->xpai_title:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$6;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$6;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private openAiSettings()V
    .locals 3

    .line 427
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "AI \u8bbe\u7f6e"

    .line 428
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u8bf7\u5148\u5728 AI \u8bbe\u7f6e\u91cc\u914d\u7f6e base_url / API Key / \u6a21\u578b\u540d\u3002"

    .line 429
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$11;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$11;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    .line 430
    const-string/jumbo v2, "\u53bb\u8bbe\u7f6e"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 440
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 441
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private pickApk()V
    .locals 5

    .line 112
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 113
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 114
    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v3, 0x2334

    .line 116
    :try_start_0
    invoke-virtual {p0, v0, v3}, Lcn/mhook/activity/xp/XpModuleAiActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 120
    :catchall_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 121
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 122
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 123
    invoke-virtual {p0, v0, v3}, Lcn/mhook/activity/xp/XpModuleAiActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 125
    :catchall_1
    const-string/jumbo v0, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private queryName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    .line 177
    :try_start_0
    invoke-virtual {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 178
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 179
    const-string v0, "_display_name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    .line 181
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 182
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    return-object v0

    .line 185
    :cond_0
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 189
    :catchall_0
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "apk_"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private runAi(Ljava/lang/String;)V
    .locals 3

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[\u6b65\u9aa4 1/2] \u8c03\u7528 AI \u5206\u6790\uff08\u6a21\u578b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->model(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\uff09\u2026"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->appendLog(Ljava/lang/String;)V

    .line 335
    const-string v0, "AI \u5206\u6790\u4e2d\u2026"

    invoke-direct {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->setStatus(Ljava/lang/String;)V

    .line 336
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->apkFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/ai/AiPrompt;->buildModule(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 337
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "XP \u6a21\u5757 APK \u63d0\u53d6\u7ed3\u679c\uff08\u6587\u4ef6 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->apkFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff09\uff1a\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 339
    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$10;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$10;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    invoke-static {p0, v0, p1, v1}, Lcn/mhook/ai/AiSession;->run(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiSession$Listener;)V

    return-void
.end method

.method private scrollBottom()V
    .locals 2

    .line 454
    :try_start_0
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->scrollView:Landroid/widget/ScrollView;

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$12;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$12;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private setStatus(Ljava/lang/String;)V
    .locals 1

    .line 465
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->statusView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showExtractResult(Ljava/lang/String;J)V
    .locals 8

    .line 299
    const-string v0, "\n"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 301
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 302
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v6, p1, v3

    .line 303
    const-string v7, "HOOK "

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    add-int/lit8 v4, v4, 0x1

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 304
    :cond_0
    const-string v7, "### CALLBACK "

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    add-int/lit8 v5, v5, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 306
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u2713 \u63d0\u53d6\u5b8c\u6210\uff1a\u68c0\u6d4b\u5230 "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 307
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " \u4e2a hook \u70b9 / "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " \u4e2a\u56de\u8c03\uff08\u7528\u65f6 "

    .line 308
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    long-to-double p2, p2

    const-wide v5, 0x408f400000000000L    # 1000.0

    div-double/2addr p2, v5

    invoke-virtual {v3, p2, p3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string/jumbo p3, "s\uff09\n"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 309
    sget-boolean p2, Lcn/mhook/analyze/XpExtract;->heavyObfuscation:Z

    const/16 p3, 0xa

    if-eqz p2, :cond_4

    .line 310
    const-string/jumbo p2, "\u26a0 \u68c0\u6d4b\u5230\u9ad8\u5f3a\u5ea6\u6df7\u6dc6\uff1ahook \u76ee\u6807\u5b57\u7b26\u4e32\u52a0\u5bc6/\u88ab\u6df7\u6dc6\uff0c\u9759\u6001\u5206\u6790\u53ef\u80fd\u65e0\u6cd5\u8fd8\u539f\u3002\n"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 311
    array-length p2, p1

    move v3, v2

    :goto_1
    if-ge v3, p2, :cond_5

    aget-object v5, p1, v3

    .line 312
    const-string v6, "=>"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 315
    :cond_4
    const-string/jumbo p1, "\u2713 \u672a\u68c0\u6d4b\u5230\u660e\u663e\u6df7\u6dc6\u3002\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 317
    :cond_5
    :goto_2
    const-string/jumbo p1, "\u2014\u2014 \u63d0\u53d6\u7ed3\u679c\u9884\u89c8 \u2014\u2014\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 318
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    const/16 p2, 0xf

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-ge v2, p1, :cond_6

    .line 319
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 321
    :cond_6
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, p2, :cond_7

    const-string p1, "  \u2026 \u5171 "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u6761\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 322
    :cond_7
    iget-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->outputView:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    invoke-direct {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->scrollBottom()V

    .line 324
    sget-boolean p1, Lcn/mhook/analyze/XpExtract;->heavyObfuscation:Z

    if-eqz p1, :cond_8

    .line 325
    const-string/jumbo p1, "\u63d0\u53d6\u5b8c\u6210\uff08\u542b\u9ad8\u5f3a\u5ea6\u6df7\u6dc6\u63d0\u793a\uff09\uff0c\u53ef\u300c\u5f00\u59cbAI\u5206\u6790\u300d\u5c1d\u8bd5\uff0c\u6216\u76f4\u63a5\u653e\u5f03"

    invoke-direct {p0, p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->setStatus(Ljava/lang/String;)V

    .line 326
    const-string/jumbo p1, "\u68c0\u6d4b\u5230\u9ad8\u5f3a\u5ea6\u6df7\u6dc6\uff0chook \u76ee\u6807\u53ef\u80fd\u65e0\u6cd5\u9759\u6001\u8fd8\u539f"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 328
    :cond_8
    const-string/jumbo p1, "\u63d0\u53d6\u5b8c\u6210\uff0c\u53ef\u70b9\u51fb\u300c\u5f00\u59cbAI\u5206\u6790\u300d\u751f\u6210\u914d\u7f6e"

    invoke-direct {p0, p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->setStatus(Ljava/lang/String;)V

    .line 329
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u63d0\u53d6\u5b8c\u6210\uff1a"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u4e2a hook \u70b9"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private startAiAnalyze()V
    .locals 1

    .line 204
    iget-boolean v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->running:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->extracting:Z

    if-eqz v0, :cond_0

    goto :goto_2

    .line 208
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->apkFile:Ljava/io/File;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 212
    :cond_1
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->baseUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->apiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->model(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 217
    :cond_2
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity;->extractedDump:Ljava/lang/String;

    if-eqz v0, :cond_3

    .line 218
    invoke-direct {p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->runAi(Ljava/lang/String;)V

    return-void

    .line 220
    :cond_3
    invoke-direct {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->extractAndRunAi()V

    return-void

    .line 213
    :cond_4
    :goto_0
    const-string/jumbo v0, "\u8bf7\u5148\u5b8c\u6210 AI \u8bbe\u7f6e"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    .line 214
    invoke-direct {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->openAiSettings()V

    return-void

    .line 209
    :cond_5
    :goto_1
    const-string/jumbo v0, "\u8bf7\u5148\u9009\u62e9 APK"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 205
    :cond_6
    :goto_2
    const-string/jumbo v0, "\u6b63\u5728\u5904\u7406\u4e2d\u2026"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 132
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x2334

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    .line 133
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 134
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->copyApk(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 61
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 62
    sget p1, Lcn/mhook/mhook/R$layout;->activity_xp_module_ai:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->setContentView(I)V

    .line 63
    invoke-direct {p0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->initView()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 470
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 471
    invoke-static {}, Lcn/mhook/ai/AiSession;->stop()V

    return-void
.end method
