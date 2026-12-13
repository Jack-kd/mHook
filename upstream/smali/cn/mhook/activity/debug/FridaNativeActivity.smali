.class public Lcn/mhook/activity/debug/FridaNativeActivity;
.super Landroid/app/Activity;
.source "FridaNativeActivity.java"


# static fields
.field private static final MAX_SCRIPT_BYTES:J = 0x200000L

.field private static final REQ_SCRIPT_FILE:I = 0x245e


# instance fields
.field private appName:Ljava/lang/String;

.field private busy:Z

.field private etFilter:Landroid/widget/EditText;

.field private etModule:Landroid/widget/EditText;

.field private etScan:Landroid/widget/EditText;

.field private etScript:Landroid/widget/EditText;

.field private etSize:Landroid/widget/EditText;

.field private etSymbol:Landroid/widget/EditText;

.field private filterMode:Ljava/lang/String;

.field private final main:Landroid/os/Handler;

.field private pkg:Ljava/lang/String;

.field private scrollLog:Landroid/widget/ScrollView;

.field private scrollOut:Landroid/widget/ScrollView;

.field private tvOut:Landroid/widget/TextView;

.field private tvTarget:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetappName(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->appName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetFilter(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etFilter:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetModule(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etModule:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetScan(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScan:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetScript(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScript:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetSize(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etSize:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetSymbol(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etSymbol:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfilterMode(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->filterMode:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->pkg:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrollLog(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->scrollLog:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrollOut(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->scrollOut:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvOut(Lcn/mhook/activity/debug/FridaNativeActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->tvOut:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcn/mhook/activity/debug/FridaNativeActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoInject(Lcn/mhook/activity/debug/FridaNativeActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaNativeActivity;->doInject()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgen(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->gen(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogger(Lcn/mhook/activity/debug/FridaNativeActivity;)Lcn/mhook/debug/FridaServerManager$Progress;
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaNativeActivity;->logger()Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpasteIntoScript(Lcn/mhook/activity/debug/FridaNativeActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaNativeActivity;->pasteIntoScript()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpickScriptFile(Lcn/mhook/activity/debug/FridaNativeActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaNativeActivity;->pickScriptFile()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadOut(Lcn/mhook/activity/debug/FridaNativeActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaNativeActivity;->readOut()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrunTask(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/debug/FridaNativeActivity;->runTask(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetMode(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->setMode(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 22
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 28
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->main:Landroid/os/Handler;

    .line 30
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->pkg:Ljava/lang/String;

    .line 31
    const-string v1, "all"

    iput-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->filterMode:Ljava/lang/String;

    .line 32
    iput-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->appName:Ljava/lang/String;

    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 2

    .line 602
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcn/mhook/activity/debug/FridaNativeActivity$33;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity$33;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private bindScriptTools()V
    .locals 3

    .line 340
    sget v0, Lcn/mhook/mhook/R$id;->tv_script_len:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 341
    sget v1, Lcn/mhook/mhook/R$id;->btn_import_script:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaNativeActivity$25;

    invoke-direct {v2, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$25;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 347
    sget v1, Lcn/mhook/mhook/R$id;->btn_paste_script:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaNativeActivity$26;

    invoke-direct {v2, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$26;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 353
    sget v1, Lcn/mhook/mhook/R$id;->btn_clear_script:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaNativeActivity$27;

    invoke-direct {v2, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$27;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 359
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScript:Landroid/widget/EditText;

    new-instance v2, Lcn/mhook/activity/debug/FridaNativeActivity$28;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/debug/FridaNativeActivity$28;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    if-eqz v0, :cond_0

    .line 376
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-interface {v2}, Landroid/text/Editable;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u5b57\u7b26"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private doInject()V
    .locals 2

    .line 529
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->pkg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 530
    const-string/jumbo v0, "\u65e0\u76ee\u6807\u5e94\u7528"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 533
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 534
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 535
    const-string/jumbo v0, "\u811a\u672c\u4e3a\u7a7a\uff0c\u5148\u70b9\u4e0a\u9762\u4efb\u4e00\u64cd\u4f5c\u751f\u6210"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 538
    :cond_1
    new-instance v1, Lcn/mhook/activity/debug/FridaNativeActivity$30;

    invoke-direct {v1, p0, v0}, Lcn/mhook/activity/debug/FridaNativeActivity$30;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    const-string/jumbo v0, "\u6ce8\u5165\u5e76\u8fd0\u884c"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->runTask(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private gen(Ljava/lang/String;)V
    .locals 1

    .line 524
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 525
    const-string/jumbo p1, "\u5df2\u751f\u6210\u811a\u672c\uff08\u53ef\u7f16\u8f91\u540e\u6ce8\u5165\uff09"

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method private static isScriptName(Ljava/lang/String;)Z
    .locals 1

    .line 509
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 510
    const-string v0, ".js"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".txt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".json"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".ts"

    .line 511
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, ".mjs"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private loadScriptFromUri(Landroid/net/Uri;)V
    .locals 11

    const-string/jumbo v0, "\u4e0d\u662f\u811a\u672c\u6587\u4ef6\uff1a"

    const-string/jumbo v1, "\u6587\u4ef6\u8fc7\u5927\uff1a"

    .line 452
    :try_start_0
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaNativeActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, p1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x0

    const-wide/16 v4, -0x1

    if-eqz p1, :cond_2

    .line 455
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 456
    const-string v6, "_display_name"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 457
    const-string v7, "_size"

    invoke-interface {p1, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    if-ltz v6, :cond_0

    .line 459
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    :cond_0
    if-ltz v7, :cond_1

    .line 461
    invoke-interface {p1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-nez v6, :cond_1

    .line 462
    invoke-interface {p1, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 466
    :cond_1
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 467
    throw v0

    :cond_2
    :goto_0
    if-eqz v2, :cond_3

    .line 469
    invoke-static {v2}, Lcn/mhook/activity/debug/FridaNativeActivity;->isScriptName(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 470
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string/jumbo v0, "\uff08\u4ec5\u652f\u6301 .js/.txt/.json\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_3
    const-wide/32 v6, 0x200000

    cmp-long p1, v4, v6

    if-lez p1, :cond_4

    .line 474
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-wide/16 v0, 0x400

    div-long/2addr v4, v0

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " KB\uff08\u4e0a\u9650 2048 KB\uff09"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 477
    :cond_4
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaNativeActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 478
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 479
    new-array v1, v1, [B

    const-wide/16 v2, 0x0

    .line 482
    :goto_1
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    const/4 v8, 0x0

    if-eq v4, v5, :cond_6

    int-to-long v9, v4

    add-long/2addr v2, v9

    cmp-long v5, v2, v6

    if-lez v5, :cond_5

    .line 485
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 486
    const-string/jumbo p1, "\u6587\u4ef6\u8fc7\u5927\uff08\u4e0a\u9650 2048 KB\uff09"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 489
    :cond_5
    invoke-virtual {v0, v1, v8, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 491
    :cond_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 492
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 493
    array-length v0, p1

    :goto_2
    if-ge v8, v0, :cond_8

    aget-byte v1, p1, v8

    if-nez v1, :cond_7

    .line 495
    const-string/jumbo p1, "\u4e0d\u662f\u6587\u672c\u811a\u672c\uff08\u4e8c\u8fdb\u5236\u6587\u4ef6\uff09"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 499
    :cond_8
    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 500
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 501
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 502
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "\u5df2\u5bfc\u5165 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u5b57\u7b26"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    move-object p1, v0

    .line 504
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u8bfb\u53d6\u6587\u4ef6\u5931\u8d25\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private logger()Lcn/mhook/debug/FridaServerManager$Progress;
    .locals 1

    .line 515
    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$29;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$29;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    return-object v0
.end method

.method private pasteIntoScript()V
    .locals 5

    .line 383
    :try_start_0
    const-string v0, "clipboard"

    .line 384
    invoke-virtual {p0, v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 385
    const-string/jumbo v1, "\u526a\u8d34\u677f\u4e3a\u7a7a"

    if-eqz v0, :cond_5

    :try_start_1
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 389
    :cond_0
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 390
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    .line 391
    :goto_0
    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 392
    invoke-virtual {v0, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v4

    invoke-virtual {v4, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 394
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 397
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 398
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 399
    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 402
    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    int-to-long v1, v1

    const-wide/32 v3, 0x200000

    cmp-long v1, v1, v3

    if-lez v1, :cond_4

    .line 403
    const-string/jumbo v0, "\u526a\u8d34\u677f\u5185\u5bb9\u8fc7\u5927\uff08\u4e0a\u9650 2048 KB\uff09"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 406
    :cond_4
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 407
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 408
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "\u5df2\u7c98\u8d34 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5b57\u7b26"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 386
    :cond_5
    :goto_1
    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 410
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u7c98\u8d34\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private pickScriptFile()V
    .locals 7

    .line 420
    const-string v0, "android.intent.category.OPENABLE"

    const/16 v1, 0x245e

    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 421
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 422
    const-string v3, "*/*"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 423
    const-string v3, "android.intent.extra.MIME_TYPES"

    const/4 v4, 0x5

    new-array v4, v4, [Ljava/lang/String;

    const-string/jumbo v5, "text/plain"

    const/4 v6, 0x0

    aput-object v5, v4, v6

    const-string/jumbo v5, "text/javascript"

    const/4 v6, 0x1

    aput-object v5, v4, v6

    const-string v5, "application/javascript"

    const/4 v6, 0x2

    aput-object v5, v4, v6

    const-string v5, "application/x-javascript"

    const/4 v6, 0x3

    aput-object v5, v4, v6

    const-string v5, "application/json"

    const/4 v6, 0x4

    aput-object v5, v4, v6

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 426
    invoke-virtual {p0, v2, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 429
    :catchall_0
    :try_start_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.GET_CONTENT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 430
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 431
    const-string/jumbo v0, "text/*"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 432
    invoke-virtual {p0, v2, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    .line 434
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private readOut()V
    .locals 2

    .line 562
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/debug/FridaNativeActivity$31;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$31;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 577
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private runTask(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 2

    .line 581
    iget-boolean v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->busy:Z

    if-eqz v0, :cond_0

    .line 582
    const-string/jumbo p1, "\u6b63\u5728\u6267\u884c\uff0c\u8bf7\u7a0d\u5019"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 585
    iput-boolean v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->busy:Z

    .line 586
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

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->appendLog(Ljava/lang/String;)V

    .line 587
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$32;

    invoke-direct {v0, p0, p2}, Lcn/mhook/activity/debug/FridaNativeActivity$32;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/Runnable;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 598
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private setMode(Ljava/lang/String;)V
    .locals 4

    .line 552
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->filterMode:Ljava/lang/String;

    .line 553
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaNativeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 554
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaNativeActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 555
    sget v2, Lcn/mhook/mhook/R$id;->btn_mode_all:I

    invoke-virtual {p0, v2}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const-string v3, "all"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v0

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 556
    sget v2, Lcn/mhook/mhook/R$id;->btn_mode_call:I

    invoke-virtual {p0, v2}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const-string v3, "call"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v3, v0

    goto :goto_1

    :cond_1
    move v3, v1

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 557
    sget v2, Lcn/mhook/mhook/R$id;->btn_mode_return:I

    invoke-virtual {p0, v2}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const-string v3, "return"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    move v3, v0

    goto :goto_2

    :cond_2
    move v3, v1

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 558
    sget v2, Lcn/mhook/mhook/R$id;->btn_mode_error:I

    invoke-virtual {p0, v2}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const-string v3, "error"

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    move v0, v1

    :goto_3
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 441
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x245e

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    .line 442
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 443
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->loadScriptFromUri(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 36
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 37
    sget p1, Lcn/mhook/mhook/R$layout;->activity_frida_native:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->setContentView(I)V

    .line 39
    sget p1, Lcn/mhook/mhook/R$id;->tv_target:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->tvTarget:Landroid/widget/TextView;

    .line 40
    sget p1, Lcn/mhook/mhook/R$id;->tv_out:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->tvOut:Landroid/widget/TextView;

    .line 41
    sget p1, Lcn/mhook/mhook/R$id;->et_module:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etModule:Landroid/widget/EditText;

    .line 42
    sget p1, Lcn/mhook/mhook/R$id;->et_symbol:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etSymbol:Landroid/widget/EditText;

    .line 43
    sget p1, Lcn/mhook/mhook/R$id;->et_scan:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScan:Landroid/widget/EditText;

    .line 44
    sget p1, Lcn/mhook/mhook/R$id;->et_script:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etScript:Landroid/widget/EditText;

    .line 45
    sget p1, Lcn/mhook/mhook/R$id;->et_size:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etSize:Landroid/widget/EditText;

    .line 46
    sget p1, Lcn/mhook/mhook/R$id;->et_filter:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->etFilter:Landroid/widget/EditText;

    .line 47
    sget p1, Lcn/mhook/mhook/R$id;->scroll_log:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->scrollLog:Landroid/widget/ScrollView;

    .line 48
    sget p1, Lcn/mhook/mhook/R$id;->scroll_out:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->scrollOut:Landroid/widget/ScrollView;

    .line 49
    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaNativeActivity;->bindScriptTools()V

    .line 51
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaNativeActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 52
    const-string v0, "pkg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->pkg:Ljava/lang/String;

    .line 53
    const-string v0, "name"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->appName:Ljava/lang/String;

    .line 54
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->pkg:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 55
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->pkg:Ljava/lang/String;

    .line 57
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->tvTarget:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->appName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "  \u00b7  "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->pkg:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity;->pkg:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$1;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    sget p1, Lcn/mhook/mhook/R$id;->btn_modules:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$2;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    sget p1, Lcn/mhook/mhook/R$id;->btn_exports:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$3;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    sget p1, Lcn/mhook/mhook/R$id;->btn_hook_sym:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$4;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$4;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    sget p1, Lcn/mhook/mhook/R$id;->btn_hook_off:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$5;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$5;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    sget p1, Lcn/mhook/mhook/R$id;->btn_calls:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$6;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$6;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 118
    sget p1, Lcn/mhook/mhook/R$id;->btn_hex:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$7;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$7;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 129
    sget p1, Lcn/mhook/mhook/R$id;->btn_memdiff:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$8;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$8;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    sget p1, Lcn/mhook/mhook/R$id;->btn_export_json:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$9;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$9;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    sget p1, Lcn/mhook/mhook/R$id;->btn_mode_all:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$10;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$10;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    sget p1, Lcn/mhook/mhook/R$id;->btn_mode_call:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$11;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$11;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 163
    sget p1, Lcn/mhook/mhook/R$id;->btn_mode_return:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$12;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$12;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 169
    sget p1, Lcn/mhook/mhook/R$id;->btn_mode_error:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$13;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$13;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 175
    sget p1, Lcn/mhook/mhook/R$id;->btn_scan:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$14;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$14;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 186
    sget p1, Lcn/mhook/mhook/R$id;->btn_bypass:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$15;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$15;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 193
    sget p1, Lcn/mhook/mhook/R$id;->btn_dump:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$16;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$16;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 205
    sget p1, Lcn/mhook/mhook/R$id;->btn_write:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$17;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$17;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    sget p1, Lcn/mhook/mhook/R$id;->btn_export_dump:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$18;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$18;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 233
    sget p1, Lcn/mhook/mhook/R$id;->btn_jdwp_on:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$19;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$19;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 244
    sget p1, Lcn/mhook/mhook/R$id;->btn_jdwp_off:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$20;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$20;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 255
    sget p1, Lcn/mhook/mhook/R$id;->btn_dex_zip:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$21;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$21;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 313
    sget p1, Lcn/mhook/mhook/R$id;->btn_inject:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$22;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$22;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 319
    sget p1, Lcn/mhook/mhook/R$id;->btn_uninject:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$23;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$23;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 330
    sget p1, Lcn/mhook/mhook/R$id;->btn_readout:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaNativeActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaNativeActivity$24;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaNativeActivity$24;-><init>(Lcn/mhook/activity/debug/FridaNativeActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
