.class public Lcn/mhook/fragment/page/CloudUnpackPage;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# static fields
.field private static final CHUNK:I = 0x100000

.field private static final REQ_PICK:I = 0x238d


# instance fields
.field private volatile alive:Z

.field private volatile hasActiveTask:Z

.field private volatile hasAnyTask:Z

.field private final host:Landroid/app/Activity;

.field private listBox:Landroid/widget/LinearLayout;

.field private pb:Landroid/widget/ProgressBar;

.field private final root:Landroid/view/View;

.field private final ticker:Ljava/lang/Runnable;

.field private tvCredits:Landroid/widget/TextView;

.field private tvDevice:Landroid/widget/TextView;

.field private tvEmpty:Landroid/widget/TextView;

.field private tvMeta:Landroid/widget/TextView;

.field private tvProgress:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;

.field private volatile uploading:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetalive(Lcn/mhook/fragment/page/CloudUnpackPage;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->alive:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpb(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/ProgressBar;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->pb:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvCredits(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvCredits:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvDevice(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvDevice:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvMeta(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvMeta:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvProgress(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvProgress:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetuploading(Lcn/mhook/fragment/page/CloudUnpackPage;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->uploading:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mact(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/fragment/page/CloudUnpackPage;->act(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdownload(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/fragment/page/CloudUnpackPage;->download(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadTasks(Lcn/mhook/fragment/page/CloudUnpackPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudUnpackPage;->loadTasks()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpickApk(Lcn/mhook/fragment/page/CloudUnpackPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudUnpackPage;->pickApk()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpollInterval(Lcn/mhook/fragment/page/CloudUnpackPage;)J
    .locals 2

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudUnpackPage;->pollInterval()J

    move-result-wide v0

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcn/mhook/fragment/page/CloudUnpackPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudUnpackPage;->refresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderTasks(Lcn/mhook/fragment/page/CloudUnpackPage;Lcom/alibaba/fastjson/JSONArray;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/CloudUnpackPage;->renderTasks(Lcom/alibaba/fastjson/JSONArray;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowProgress(Lcn/mhook/fragment/page/CloudUnpackPage;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/fragment/page/CloudUnpackPage;->showProgress(ILjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupload(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/fragment/page/CloudUnpackPage;->upload(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smmb(J)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/CloudUnpackPage;->mb(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smstr(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/fragment/page/CloudUnpackPage;->str(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 2

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ui:Landroid/os/Handler;

    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->alive:Z

    .line 87
    new-instance v0, Lcn/mhook/fragment/page/CloudUnpackPage$1;

    invoke-direct {v0, p0}, Lcn/mhook/fragment/page/CloudUnpackPage$1;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;)V

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ticker:Ljava/lang/Runnable;

    .line 67
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    .line 68
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$layout;->page_cloud_unpack:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->root:Landroid/view/View;

    return-void
.end method

.method private act(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 316
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/fragment/page/CloudUnpackPage$9;

    invoke-direct {v1, p0, p2, p1}, Lcn/mhook/fragment/page/CloudUnpackPage$9;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 337
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private buildRow(Lcom/alibaba/fastjson/JSONObject;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 238
    iget-object v2, v0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    invoke-static {v2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v3, Lcn/mhook/mhook/R$layout;->item_cloud_task:I

    iget-object v4, v0, Lcn/mhook/fragment/page/CloudUnpackPage;->listBox:Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v4, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x2

    .line 239
    new-array v4, v3, [Ljava/lang/String;

    const-string v6, "id"

    aput-object v6, v4, v5

    const-string/jumbo v6, "task_id"

    const/4 v7, 0x1

    aput-object v6, v4, v7

    invoke-static {v1, v4}, Lcn/mhook/fragment/page/CloudUnpackPage;->firstNotNull(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x5

    .line 240
    new-array v6, v6, [Ljava/lang/String;

    const-string v8, "name"

    aput-object v8, v6, v5

    const-string v8, "file"

    aput-object v8, v6, v7

    const-string v8, "filename"

    aput-object v8, v6, v3

    const-string v8, "original_name"

    const/4 v9, 0x3

    aput-object v8, v6, v9

    const/4 v8, 0x4

    const-string v10, "apk_name"

    aput-object v10, v6, v8

    invoke-static {v1, v6}, Lcn/mhook/fragment/page/CloudUnpackPage;->str(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 241
    new-array v8, v3, [Ljava/lang/String;

    const-string/jumbo v10, "state"

    aput-object v10, v8, v5

    const-string/jumbo v10, "status"

    aput-object v10, v8, v7

    invoke-static {v1, v8}, Lcn/mhook/fragment/page/CloudUnpackPage;->str(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 242
    new-array v10, v7, [Ljava/lang/String;

    const-string/jumbo v11, "stage_text"

    aput-object v11, v10, v5

    invoke-static {v1, v10}, Lcn/mhook/fragment/page/CloudUnpackPage;->str(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v6, :cond_0

    .line 243
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_1

    .line 244
    :cond_0
    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "\u4efb\u52a1 "

    invoke-direct {v6, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 246
    :cond_1
    new-array v11, v9, [Ljava/lang/String;

    const-string v12, "deliver_bytes"

    aput-object v12, v11, v5

    const-string/jumbo v12, "size"

    aput-object v12, v11, v7

    const-string v12, "file_size"

    aput-object v12, v11, v3

    invoke-static {v1, v11}, Lcn/mhook/fragment/page/CloudUnpackPage;->num(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)J

    move-result-wide v11

    .line 247
    new-array v9, v9, [Ljava/lang/String;

    const-string v13, "created"

    aput-object v13, v9, v5

    const-string v13, "created_at"

    aput-object v13, v9, v7

    const-string v13, "ctime"

    aput-object v13, v9, v3

    invoke-static {v1, v9}, Lcn/mhook/fragment/page/CloudUnpackPage;->num(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)J

    move-result-wide v13

    .line 248
    new-array v3, v7, [Ljava/lang/String;

    const-string v9, "dex_count"

    aput-object v9, v3, v5

    move v9, v5

    move-object v15, v6

    invoke-static {v1, v3}, Lcn/mhook/fragment/page/CloudUnpackPage;->num(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)J

    move-result-wide v5

    long-to-int v3, v5

    .line 249
    new-array v5, v7, [Ljava/lang/String;

    const-string v6, "package"

    aput-object v6, v5, v9

    invoke-static {v1, v5}, Lcn/mhook/fragment/page/CloudUnpackPage;->str(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 251
    sget v6, Lcn/mhook/mhook/R$id;->tv_name:I

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 252
    sget v6, Lcn/mhook/mhook/R$id;->tv_status:I

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    if-eqz v10, :cond_2

    .line 253
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {v8}, Lcn/mhook/fragment/page/CloudUnpackPage;->statusLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 254
    :goto_0
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 255
    iget-object v10, v0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    invoke-virtual {v10}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-static {v8}, Lcn/mhook/fragment/page/CloudUnpackPage;->colorOf(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v10, v15}, Landroid/content/res/Resources;->getColor(I)I

    move-result v10

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 257
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v5, :cond_3

    .line 258
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_3

    .line 259
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    const-wide/16 v15, 0x0

    cmp-long v5, v11, v15

    .line 261
    const-string v10, " \u00b7 "

    const-string v17, ""

    if-lez v5, :cond_5

    .line 262
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_4

    move-object v5, v10

    goto :goto_1

    :cond_4
    move-object/from16 v5, v17

    :goto_1
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 263
    invoke-static {v11, v12}, Lcn/mhook/fragment/page/CloudUnpackPage;->fmtSize(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    if-lez v3, :cond_7

    .line 266
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_6

    move-object v5, v10

    goto :goto_2

    :cond_6
    move-object/from16 v5, v17

    :goto_2
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " \u4e2a dex"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    cmp-long v3, v13, v15

    if-lez v3, :cond_a

    const-wide v11, 0x174876e800L

    cmp-long v3, v13, v11

    if-lez v3, :cond_8

    goto :goto_3

    :cond_8
    const-wide/16 v11, 0x3e8

    mul-long/2addr v13, v11

    .line 270
    :goto_3
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_9

    goto :goto_4

    :cond_9
    move-object/from16 v10, v17

    :goto_4
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    new-instance v5, Ljava/text/SimpleDateFormat;

    const-string v10, "MM-dd HH:mm"

    sget-object v11, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    invoke-direct {v5, v10, v11}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v10, Ljava/util/Date;

    invoke-direct {v10, v13, v14}, Ljava/util/Date;-><init>(J)V

    .line 272
    invoke-virtual {v5, v10}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    .line 271
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    :cond_a
    sget v3, Lcn/mhook/mhook/R$id;->tv_meta:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 276
    const-string v3, "done"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_c

    const-string/jumbo v3, "success"

    invoke-virtual {v3, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    goto :goto_5

    :cond_b
    move v3, v9

    goto :goto_6

    :cond_c
    :goto_5
    move v3, v7

    .line 277
    :goto_6
    const-string v5, "running"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_e

    const-string v5, "queued"

    invoke-virtual {v5, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_e

    const-string v5, "pending"

    .line 278
    invoke-virtual {v5, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d

    goto :goto_7

    :cond_d
    move v5, v9

    goto :goto_8

    :cond_e
    :goto_7
    move v5, v7

    .line 279
    :goto_8
    const-string v6, "failed"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_10

    const-string v6, "error"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_f

    goto :goto_9

    :cond_f
    move v7, v9

    .line 281
    :cond_10
    :goto_9
    sget v6, Lcn/mhook/mhook/R$id;->btn_dl:I

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    .line 282
    sget v8, Lcn/mhook/mhook/R$id;->btn_cancel:I

    invoke-virtual {v2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    .line 283
    sget v10, Lcn/mhook/mhook/R$id;->btn_retry:I

    invoke-virtual {v2, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v10

    const/16 v11, 0x8

    if-eqz v3, :cond_11

    move v3, v9

    goto :goto_a

    :cond_11
    move v3, v11

    .line 284
    :goto_a
    invoke-virtual {v6, v3}, Landroid/view/View;->setVisibility(I)V

    if-eqz v5, :cond_12

    move v3, v9

    goto :goto_b

    :cond_12
    move v3, v11

    .line 285
    :goto_b
    invoke-virtual {v8, v3}, Landroid/view/View;->setVisibility(I)V

    if-eqz v7, :cond_13

    move v5, v9

    goto :goto_c

    :cond_13
    move v5, v11

    .line 286
    :goto_c
    invoke-virtual {v10, v5}, Landroid/view/View;->setVisibility(I)V

    .line 288
    new-instance v3, Lcn/mhook/fragment/page/CloudUnpackPage$5;

    invoke-direct {v3, v0, v4, v1}, Lcn/mhook/fragment/page/CloudUnpackPage$5;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-virtual {v6, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    new-instance v1, Lcn/mhook/fragment/page/CloudUnpackPage$6;

    invoke-direct {v1, v0, v4}, Lcn/mhook/fragment/page/CloudUnpackPage$6;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    new-instance v1, Lcn/mhook/fragment/page/CloudUnpackPage$7;

    invoke-direct {v1, v0, v4}, Lcn/mhook/fragment/page/CloudUnpackPage$7;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 306
    sget v1, Lcn/mhook/mhook/R$id;->btn_del:I

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v3, Lcn/mhook/fragment/page/CloudUnpackPage$8;

    invoke-direct {v3, v0, v4}, Lcn/mhook/fragment/page/CloudUnpackPage$8;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v2
.end method

.method private claim(Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 568
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x493e0

    add-long/2addr v0, v2

    .line 570
    :goto_0
    iget-object v2, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    invoke-static {v2, p1}, Lcn/mhook/cloud/CloudApi;->uploadClaim(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 571
    const-string v3, "ok"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    .line 574
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v3, v3, v0

    if-gtz v3, :cond_4

    const/4 v3, 0x0

    if-nez v2, :cond_1

    move v4, v3

    goto :goto_1

    .line 577
    :cond_1
    const-string v4, "ahead"

    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v4

    :goto_1
    if-nez v2, :cond_2

    const/4 v2, 0x5

    goto :goto_2

    .line 578
    :cond_2
    const-string v5, "eta"

    invoke-virtual {v2, v5}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v2

    .line 579
    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u6392\u961f\u4e2d"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-lez v4, :cond_3

    new-instance v6, Ljava/lang/StringBuilder;

    const-string/jumbo v7, "\uff0c\u524d\u9762\u8fd8\u6709 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, " \u4e2a"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :cond_3
    const-string v4, ""

    :goto_3
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string/jumbo v5, "\uff0c\u7ea6 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u79d2"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lcn/mhook/fragment/page/CloudUnpackPage;->uiPost(ILjava/lang/String;)V

    const/16 v3, 0xa

    .line 581
    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    .line 575
    :cond_4
    new-instance p1, Ljava/lang/Exception;

    const-string/jumbo v0, "\u6392\u961f\u8d85\u65f6\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static colorOf(Ljava/lang/String;)I
    .locals 2

    if-nez p0, :cond_0

    .line 679
    sget p0, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    return p0

    .line 681
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "running"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_1
    const-string/jumbo v0, "unpacking"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_2
    const-string v0, "error"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_3
    const-string v0, "done"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_4
    const-string v0, "failed"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_5
    const-string/jumbo v0, "success"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 692
    sget p0, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    return p0

    .line 690
    :pswitch_0
    sget p0, Lcn/mhook/mhook/R$color;->md_primary:I

    return p0

    .line 687
    :pswitch_1
    sget p0, Lcn/mhook/mhook/R$color;->md_danger:I

    return p0

    .line 684
    :pswitch_2
    sget p0, Lcn/mhook/mhook/R$color;->md_success:I

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6f4abffd -> :sswitch_5
        -0x4c696bc3 -> :sswitch_4
        0x2f2382 -> :sswitch_3
        0x5c4d208 -> :sswitch_2
        0x35ed5670 -> :sswitch_1
        0x5c6f15bf -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/CloudUnpackPage;
    .locals 1

    .line 61
    new-instance v0, Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-direct {v0, p0, p1}, Lcn/mhook/fragment/page/CloudUnpackPage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 62
    invoke-direct {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->initViews()V

    return-object v0
.end method

.method private download(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "cloud_"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_1
    const-string v1, "(?i)\\.apk$"

    const-string v2, ""

    .line 342
    invoke-virtual {p2, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "_unpacked.zip"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 343
    const-string/jumbo v1, "\u51c6\u5907\u4e0b\u8f7d\u2026"

    invoke-direct {p0, v0, v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->showProgress(ILjava/lang/String;)V

    .line 344
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/fragment/page/CloudUnpackPage$10;

    invoke-direct {v1, p0, p2, p1}, Lcn/mhook/fragment/page/CloudUnpackPage$10;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 431
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static varargs firstNotNull(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 707
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 708
    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 713
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method private static fmtSize(J)Ljava/lang/String;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    .line 731
    const-string p0, ""

    return-object p0

    :cond_0
    const-wide/16 v0, 0x400

    cmp-long v0, p0, v0

    if-gez v0, :cond_1

    .line 734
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

    :cond_1
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-gez v0, :cond_2

    .line 737
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f KB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 739
    :cond_2
    sget-object v0, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initViews()V
    .locals 2

    .line 108
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_device:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvDevice:Landroid/widget/TextView;

    .line 109
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_credits:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvCredits:Landroid/widget/TextView;

    .line 110
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_meta:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvMeta:Landroid/widget/TextView;

    .line 111
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_progress:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvProgress:Landroid/widget/TextView;

    .line 112
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->tv_empty:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvEmpty:Landroid/widget/TextView;

    .line 113
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->pb:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->pb:Landroid/widget/ProgressBar;

    .line 114
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->list_box:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->listBox:Landroid/widget/LinearLayout;

    .line 116
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_pick:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudUnpackPage$2;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudUnpackPage$2;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudUnpackPage;->refresh()V

    return-void
.end method

.method private static isActiveStatus(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 231
    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 232
    const-string v1, "queue"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string/jumbo v1, "wait"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "pending"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "running"

    .line 233
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "process"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string/jumbo v1, "unpack"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string/jumbo v1, "upload"

    .line 234
    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "claim"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private loadDevice()V
    .locals 2

    .line 151
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/fragment/page/CloudUnpackPage$3;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudUnpackPage$3;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 184
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private loadTasks()V
    .locals 2

    .line 188
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/fragment/page/CloudUnpackPage$4;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudUnpackPage$4;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 202
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static mb(J)Ljava/lang/String;
    .locals 2

    long-to-double p0, p0

    const-wide/high16 v0, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v0

    .line 436
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1fMB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static varargs num(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)J
    .locals 6

    .line 717
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    const-wide/16 v2, 0x0

    if-ge v1, v0, :cond_1

    aget-object v4, p1, v1

    .line 719
    :try_start_0
    invoke-virtual {p0, v4}, Lcom/alibaba/fastjson/JSONObject;->getLongValue(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    cmp-long v2, v4, v2

    if-eqz v2, :cond_0

    return-wide v4

    :catch_0
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-wide v2
.end method

.method private pickApk()V
    .locals 3

    .line 442
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 443
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 444
    const-string v1, "application/vnd.android.package-archive"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v1, 0x238d

    .line 446
    :try_start_0
    iget-object v2, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    invoke-virtual {v2, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 449
    :catchall_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 450
    const-string v2, "*/*"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 451
    iget-object v2, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    invoke-virtual {v2, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 453
    :catchall_1
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private pollInterval()J
    .locals 2

    .line 101
    iget-boolean v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->hasActiveTask:Z

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x1388

    return-wide v0

    .line 104
    :cond_0
    iget-boolean v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->hasAnyTask:Z

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x7530

    return-wide v0

    :cond_1
    const-wide/32 v0, 0xea60

    return-wide v0
.end method

.method private queryName(Landroid/net/Uri;)Ljava/lang/String;
    .locals 7

    .line 610
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    .line 611
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz p1, :cond_2

    .line 612
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 613
    const-string v0, "_display_name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_2

    .line 615
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    .line 618
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_0
    return-object v0

    :catchall_0
    move-exception v0

    move-object v1, v0

    if-eqz p1, :cond_1

    .line 610
    :try_start_3
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_4
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v1

    :cond_2
    if-eqz p1, :cond_3

    .line 618
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method private refresh()V
    .locals 4

    .line 134
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->loggedIn(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 135
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvDevice:Landroid/widget/TextView;

    const-string/jumbo v1, "\u672a\u767b\u5f55"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 136
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvCredits:Landroid/widget/TextView;

    const-string/jumbo v1, "\u79ef\u5206 \u2014"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvMeta:Landroid/widget/TextView;

    const-string/jumbo v1, "\u70b9\u5de6\u4e0a\u89d2 mHook \u5361\u7247\u767b\u5f55\u540e\u4f7f\u7528\u4e91\u8131\u58f3"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 138
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvEmpty:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 139
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvEmpty:Landroid/widget/TextView;

    const-string/jumbo v1, "\u767b\u5f55\u540e\u53ef\u67e5\u770b\u4e91\u7aef\u4efb\u52a1"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 142
    :cond_0
    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudUnpackPage;->loadDevice()V

    .line 143
    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudUnpackPage;->loadTasks()V

    .line 144
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 145
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ticker:Ljava/lang/Runnable;

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudUnpackPage;->pollInterval()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private renderTasks(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 7

    .line 206
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->listBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move v1, v0

    goto :goto_0

    .line 207
    :cond_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v1

    :goto_0
    const/4 v2, 0x1

    if-lez v1, :cond_1

    move v3, v2

    goto :goto_1

    :cond_1
    move v3, v0

    .line 208
    :goto_1
    iput-boolean v3, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->hasAnyTask:Z

    .line 209
    iput-boolean v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->hasActiveTask:Z

    .line 210
    iget-object v3, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvEmpty:Landroid/widget/TextView;

    if-nez v1, :cond_2

    move v4, v0

    goto :goto_2

    :cond_2
    const/16 v4, 0x8

    :goto_2
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 211
    iget-object v3, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvEmpty:Landroid/widget/TextView;

    const-string/jumbo v4, "\u8fd8\u6ca1\u6709\u4e91\u7aef\u4efb\u52a1"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move v3, v0

    :goto_3
    if-ge v3, v1, :cond_5

    .line 213
    invoke-virtual {p1, v3}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_4

    const/4 v5, 0x2

    .line 215
    new-array v5, v5, [Ljava/lang/String;

    const-string/jumbo v6, "state"

    aput-object v6, v5, v0

    const-string/jumbo v6, "status"

    aput-object v6, v5, v2

    invoke-static {v4, v5}, Lcn/mhook/fragment/page/CloudUnpackPage;->str(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/mhook/fragment/page/CloudUnpackPage;->isActiveStatus(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 216
    iput-boolean v2, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->hasActiveTask:Z

    .line 218
    :cond_3
    iget-object v5, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->listBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v4}, Lcn/mhook/fragment/page/CloudUnpackPage;->buildRow(Lcom/alibaba/fastjson/JSONObject;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 222
    :cond_5
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 223
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ticker:Ljava/lang/Runnable;

    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudUnpackPage;->pollInterval()J

    move-result-wide v1

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private saveToDownloads(Ljava/lang/String;[B)Ljava/lang/String;
    .locals 3

    .line 625
    :try_start_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 626
    const-string v1, "_display_name"

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 627
    const-string v1, "mime_type"

    const-string v2, "application/zip"

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 628
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Landroid/provider/MediaStore$Downloads;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 630
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 631
    :try_start_1
    invoke-virtual {v0, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_0

    .line 632
    :try_start_2
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_0
    return-object p1

    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    .line 630
    :try_start_3
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 638
    :catchall_2
    :cond_2
    :try_start_5
    new-instance v0, Ljava/io/File;

    const-string v1, "/sdcard/Download/mhook_cloud"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 639
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_3

    .line 640
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 642
    :cond_3
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 643
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 644
    :try_start_6
    invoke-virtual {p1, p2}, Ljava/io/OutputStream;->write([B)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 645
    :try_start_7
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    .line 646
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    return-object p1

    :catchall_3
    move-exception p2

    .line 643
    :try_start_8
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_1

    :catchall_4
    move-exception p1

    :try_start_9
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 648
    :catchall_5
    const-string/jumbo p1, "\u4fdd\u5b58\u5931\u8d25"

    return-object p1
.end method

.method private showProgress(ILjava/lang/String;)V
    .locals 2

    .line 595
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->pb:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 596
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    if-ltz p1, :cond_0

    .line 598
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->pb:Landroid/widget/ProgressBar;

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 600
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->tvProgress:Landroid/widget/TextView;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-gez p1, :cond_1

    .line 602
    iget-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->pb:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_1
    return-void
.end method

.method private static statusLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    .line 654
    const-string/jumbo p0, "\u672a\u77e5"

    return-object p0

    .line 656
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v1, "running"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v2, 0x9

    goto/16 :goto_0

    :sswitch_1
    const-string/jumbo v1, "unpacking"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v2, 0x8

    goto/16 :goto_0

    :sswitch_2
    const-string v1, "cancelled"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x7

    goto :goto_0

    :sswitch_3
    const-string v1, "error"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v2, 0x6

    goto :goto_0

    :sswitch_4
    const-string v1, "done"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x5

    goto :goto_0

    :sswitch_5
    const-string v1, "canceled"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v2, 0x4

    goto :goto_0

    :sswitch_6
    const-string v1, "pending"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v2, 0x3

    goto :goto_0

    :sswitch_7
    const-string v1, "queued"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_0

    :cond_8
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_8
    const-string v1, "failed"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_0

    :cond_9
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_9
    const-string/jumbo v1, "success"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_0

    :cond_a
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    return-object p0

    .line 662
    :pswitch_0
    const-string/jumbo p0, "\u8131\u58f3\u4e2d"

    return-object p0

    .line 671
    :pswitch_1
    const-string/jumbo p0, "\u5df2\u53d6\u6d88"

    return-object p0

    .line 659
    :pswitch_2
    const-string/jumbo p0, "\u6392\u961f\u4e2d"

    return-object p0

    .line 668
    :pswitch_3
    const-string/jumbo p0, "\u5931\u8d25"

    return-object p0

    .line 665
    :pswitch_4
    const-string/jumbo p0, "\u5df2\u5b8c\u6210"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x6f4abffd -> :sswitch_9
        -0x4c696bc3 -> :sswitch_8
        -0x388bf68d -> :sswitch_7
        -0x28af7669 -> :sswitch_6
        -0x7577b67 -> :sswitch_5
        0x2f2382 -> :sswitch_4
        0x5c4d208 -> :sswitch_3
        0x1c682951 -> :sswitch_2
        0x35ed5670 -> :sswitch_1
        0x5c6f15bf -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_4
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method private static varargs str(Lcom/alibaba/fastjson/JSONObject;[Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 697
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 698
    invoke-virtual {p0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 699
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private uiPost(ILjava/lang/String;)V
    .locals 2

    .line 586
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ui:Landroid/os/Handler;

    new-instance v1, Lcn/mhook/fragment/page/CloudUnpackPage$14;

    invoke-direct {v1, p0, p1, p2}, Lcn/mhook/fragment/page/CloudUnpackPage$14;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private upload(Ljava/io/File;Ljava/lang/String;)V
    .locals 17

    move-object/from16 v1, p0

    const/4 v0, 0x1

    .line 494
    iput-boolean v0, v1, Lcn/mhook/fragment/page/CloudUnpackPage;->uploading:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 497
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v6

    long-to-double v4, v6

    const-wide/high16 v8, 0x4130000000000000L    # 1048576.0

    div-double/2addr v4, v8

    .line 498
    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v8, v4

    .line 499
    const-string/jumbo v4, "\u521d\u59cb\u5316\u4e0a\u4f20\u2026"

    invoke-direct {v1, v2, v4}, Lcn/mhook/fragment/page/CloudUnpackPage;->uiPost(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz p2, :cond_1

    .line 500
    :try_start_1
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    move-object/from16 v5, p2

    goto :goto_1

    :catch_0
    move-exception v0

    move v9, v2

    goto/16 :goto_b

    .line 501
    :cond_1
    :goto_0
    :try_start_2
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .line 502
    :goto_1
    iget-object v4, v1, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    const/high16 v9, 0x100000

    invoke-static/range {v4 .. v9}, Lcn/mhook/cloud/CloudApi;->uploadInit(Landroid/content/Context;Ljava/lang/String;JII)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v4

    .line 503
    const-string/jumbo v5, "upload_id"

    invoke-virtual {v4, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz v10, :cond_9

    .line 507
    :try_start_3
    invoke-direct {v1, v10}, Lcn/mhook/fragment/page/CloudUnpackPage;->claim(Ljava/lang/String;)V

    .line 508
    new-instance v3, Ljava/io/RandomAccessFile;

    const-string v4, "r"

    move-object/from16 v5, p1

    invoke-direct {v3, v5, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    const/high16 v4, 0x100000

    .line 509
    :try_start_4
    new-array v12, v4, [B

    move v11, v2

    :goto_2
    if-ge v11, v8, :cond_8

    int-to-long v4, v11

    const-wide/32 v6, 0x100000

    mul-long/2addr v6, v4

    .line 511
    invoke-virtual {v3, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 512
    invoke-virtual {v3, v12}, Ljava/io/RandomAccessFile;->read([B)I

    move-result v14

    if-gtz v14, :cond_2

    goto/16 :goto_7

    :cond_2
    move v6, v2

    :goto_3
    const-wide/16 v15, 0x64

    if-nez v6, :cond_7

    .line 518
    iget-object v9, v1, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    const/4 v13, 0x0

    invoke-static/range {v9 .. v14}, Lcn/mhook/cloud/CloudApi;->uploadChunk(Landroid/content/Context;Ljava/lang/String;I[BII)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_3

    .line 519
    const-string v9, "queued"

    invoke-virtual {v7, v9}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v9, :cond_3

    mul-long/2addr v15, v4

    move-object/from16 p2, v3

    int-to-long v2, v8

    .line 520
    :try_start_5
    div-long v2, v15, v2

    long-to-int v2, v2

    const-string/jumbo v3, "\u6392\u961f\u4e2d\uff0c\u7b49\u5f85\u69fd\u4f4d\u2026"

    invoke-direct {v1, v2, v3}, Lcn/mhook/fragment/page/CloudUnpackPage;->uiPost(ILjava/lang/String;)V

    .line 521
    invoke-direct {v1, v10}, Lcn/mhook/fragment/page/CloudUnpackPage;->claim(Ljava/lang/String;)V

    move-object/from16 v3, p2

    goto :goto_4

    :cond_3
    move-object/from16 p2, v3

    if-eqz v7, :cond_5

    .line 524
    const-string v2, "ok"

    invoke-virtual {v7, v2}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_5

    :cond_4
    move-object/from16 v3, p2

    move v6, v0

    :goto_4
    const/4 v2, 0x0

    goto :goto_3

    .line 525
    :cond_5
    :goto_5
    new-instance v0, Ljava/lang/Exception;

    if-nez v7, :cond_6

    const-string/jumbo v2, "\u5206\u7247\u4e0a\u4f20\u5931\u8d25"

    goto :goto_6

    .line 526
    :cond_6
    const-string v2, "error"

    invoke-virtual {v7, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_6
    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    move-object/from16 p2, v3

    add-int/lit8 v11, v11, 0x1

    int-to-long v2, v11

    mul-long/2addr v2, v15

    int-to-long v4, v8

    .line 530
    div-long/2addr v2, v4

    long-to-int v2, v2

    .line 531
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u4e0a\u4f20\u4e2d "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcn/mhook/fragment/page/CloudUnpackPage;->uiPost(ILjava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v3, p2

    const/4 v2, 0x0

    goto/16 :goto_2

    :catchall_0
    move-exception v0

    goto :goto_8

    :cond_8
    :goto_7
    move-object/from16 p2, v3

    .line 533
    :try_start_6
    invoke-virtual/range {p2 .. p2}, Ljava/io/RandomAccessFile;->close()V

    .line 534
    const-string/jumbo v0, "\u63d0\u4ea4\u4efb\u52a1\u2026"

    const/16 v2, 0x63

    invoke-direct {v1, v2, v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->uiPost(ILjava/lang/String;)V

    .line 535
    iget-object v0, v1, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    invoke-static {v0, v10}, Lcn/mhook/cloud/CloudApi;->uploadFinish(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    const/4 v9, 0x0

    .line 536
    iput-boolean v9, v1, Lcn/mhook/fragment/page/CloudUnpackPage;->uploading:Z

    .line 537
    iget-object v0, v1, Lcn/mhook/fragment/page/CloudUnpackPage;->ui:Landroid/os/Handler;

    new-instance v2, Lcn/mhook/fragment/page/CloudUnpackPage$12;

    invoke-direct {v2, v1}, Lcn/mhook/fragment/page/CloudUnpackPage$12;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    return-void

    :catchall_1
    move-exception v0

    move-object/from16 p2, v3

    :goto_8
    move-object v2, v0

    .line 508
    :try_start_7
    invoke-virtual/range {p2 .. p2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_9

    :catchall_2
    move-exception v0

    :try_start_8
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v2

    :catch_1
    move-exception v0

    move-object v3, v10

    goto :goto_a

    .line 505
    :cond_9
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v2, "\u670d\u52a1\u7aef\u672a\u8fd4\u56de upload_id"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_1

    :catch_2
    move-exception v0

    :goto_a
    const/4 v9, 0x0

    .line 553
    :goto_b
    iput-boolean v9, v1, Lcn/mhook/fragment/page/CloudUnpackPage;->uploading:Z

    if-eqz v3, :cond_a

    .line 555
    iget-object v2, v1, Lcn/mhook/fragment/page/CloudUnpackPage;->host:Landroid/app/Activity;

    invoke-static {v2, v3}, Lcn/mhook/cloud/CloudApi;->uploadAbort(Landroid/content/Context;Ljava/lang/String;)V

    .line 557
    :cond_a
    iget-object v2, v1, Lcn/mhook/fragment/page/CloudUnpackPage;->ui:Landroid/os/Handler;

    new-instance v3, Lcn/mhook/fragment/page/CloudUnpackPage$13;

    invoke-direct {v3, v1, v0}, Lcn/mhook/fragment/page/CloudUnpackPage$13;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/Exception;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 73
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->root:Landroid/view/View;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x238d

    if-ne p1, v0, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    if-eqz p3, :cond_1

    .line 461
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 464
    :cond_0
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 465
    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/CloudUnpackPage;->queryName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    .line 466
    const-string/jumbo v0, "\u6b63\u5728\u8bfb\u53d6\u6587\u4ef6\u2026"

    invoke-direct {p0, p3, v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->showProgress(ILjava/lang/String;)V

    .line 467
    new-instance p3, Ljava/lang/Thread;

    new-instance v0, Lcn/mhook/fragment/page/CloudUnpackPage$11;

    invoke-direct {v0, p0, p1, p2}, Lcn/mhook/fragment/page/CloudUnpackPage$11;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-direct {p3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 490
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method public onRelease()V
    .locals 2

    const/4 v0, 0x0

    .line 78
    iput-boolean v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->alive:Z

    .line 79
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onShow()V
    .locals 0

    .line 84
    invoke-direct {p0}, Lcn/mhook/fragment/page/CloudUnpackPage;->refresh()V

    return-void
.end method
