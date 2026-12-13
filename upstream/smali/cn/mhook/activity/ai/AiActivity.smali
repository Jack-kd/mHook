.class public Lcn/mhook/activity/ai/AiActivity;
.super Landroid/app/Activity;
.source "AiActivity.java"


# static fields
.field private static final REQ_APK:I = 0x238d


# instance fields
.field private aiAppName:Landroid/widget/TextView;

.field private aiInput:Landroid/widget/EditText;

.field private aiOutput:Landroid/widget/TextView;

.field private appName:Ljava/lang/String;

.field private appPkg:Ljava/lang/String;

.field private parsed:Lcom/alibaba/fastjson/JSONObject;

.field private running:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetaiAppName(Lcn/mhook/activity/ai/AiActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/ai/AiActivity;->aiAppName:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetaiOutput(Lcn/mhook/activity/ai/AiActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/ai/AiActivity;->aiOutput:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetappName(Lcn/mhook/activity/ai/AiActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/ai/AiActivity;->appName:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetappPkg(Lcn/mhook/activity/ai/AiActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputappName(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity;->appName:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputappPkg(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputparsed(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity;->parsed:Lcom/alibaba/fastjson/JSONObject;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrunning(Lcn/mhook/activity/ai/AiActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/ai/AiActivity;->running:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mappendThinking(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->appendThinking(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mappendToolEvent(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->appendToolEvent(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoAddConfig(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/ai/AiActivity;->doAddConfig(Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$menableActions(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->enableActions()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfillEditPage(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->fillEditPage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleFixDoneResult(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->handleFixDoneResult(Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderPatchPlan(Lcn/mhook/activity/ai/AiActivity;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->renderPatchPlan(Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveConfig(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->saveConfig()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveSettings(Lcn/mhook/activity/ai/AiActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcn/mhook/activity/ai/AiActivity;->saveSettings(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mscrollBottom(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->scrollBottom()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mselectApp(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->selectApp()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartAnalysis(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->startAnalysis()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartFix(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->startFix()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtestConnection(Lcn/mhook/activity/ai/AiActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->testConnection()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 51
    iput-boolean v0, p0, Lcn/mhook/activity/ai/AiActivity;->running:Z

    return-void
.end method

.method private addSettingField(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;
    .locals 5

    .line 699
    invoke-virtual {p0}, Lcn/mhook/activity/ai/AiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    float-to-int v0, v0

    .line 701
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 702
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 703
    invoke-virtual {p0}, Lcn/mhook/activity/ai/AiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41500000    # 13.0f

    .line 704
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    mul-int/lit8 v2, v0, 0x8

    mul-int/lit8 v3, v0, 0x4

    const/4 v4, 0x0

    .line 705
    invoke-virtual {v1, v4, v2, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 706
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 708
    new-instance v1, Landroid/widget/EditText;

    invoke-direct {v1, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    move-object p2, p3

    .line 709
    :goto_0
    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 710
    invoke-virtual {p0}, Lcn/mhook/activity/ai/AiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v2, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 711
    invoke-virtual {p0}, Lcn/mhook/activity/ai/AiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v2, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setTextColor(I)V

    if-nez p4, :cond_1

    .line 712
    const-string p4, ""

    :cond_1
    invoke-virtual {v1, p4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 713
    sget p2, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {v1, p2}, Landroid/widget/EditText;->setBackgroundResource(I)V

    mul-int/lit8 p2, v0, 0xe

    mul-int/lit8 p4, v0, 0xa

    .line 714
    invoke-virtual {v1, p2, p4, p2, p4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 715
    invoke-virtual {v1, p5}, Landroid/widget/EditText;->setInputType(I)V

    .line 716
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p3, :cond_2

    .line 719
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 720
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 721
    invoke-virtual {p0}, Lcn/mhook/activity/ai/AiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget p4, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {p3, p4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x41300000    # 11.0f

    .line 722
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    mul-int/lit8 v0, v0, 0x2

    .line 723
    invoke-virtual {p2, v4, v3, v4, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 724
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_2
    return-object v1
.end method

.method private appendChanges(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;
    .locals 8

    .line 534
    const-string v0, ""

    :try_start_0
    const-string v1, "changes"

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 535
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 538
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n\n\u3010\u4fee\u6539\u6e05\u5355\u3011\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 539
    :cond_1
    :goto_0
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_6

    .line 540
    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    .line 541
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ". "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 542
    const-string v4, "file"

    invoke-virtual {v3, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lcn/mhook/activity/ai/AiActivity;->strOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 543
    const-string v5, "location"

    invoke-virtual {v3, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lcn/mhook/activity/ai/AiActivity;->strOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 544
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    .line 545
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "  "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 547
    :cond_2
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    .line 548
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    const/16 v4, 0xa

    .line 550
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 551
    const-string v5, "before"

    invoke-virtual {v3, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lcn/mhook/activity/ai/AiActivity;->strOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 552
    const-string v6, "after"

    invoke-virtual {v3, v6}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v0}, Lcn/mhook/activity/ai/AiActivity;->strOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 553
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    .line 554
    const-string v7, "   \u6539\u524d: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 556
    :cond_4
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_5

    .line 557
    const-string v5, "   \u6539\u540e: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 559
    :cond_5
    const-string v5, "desc"

    invoke-virtual {v3, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, Lcn/mhook/activity/ai/AiActivity;->strOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 560
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    .line 561
    const-string v5, "   \u8bf4\u660e: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 564
    :cond_6
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity;->aiOutput:Landroid/widget/TextView;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 565
    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->scrollBottom()V

    .line 566
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    :cond_7
    :goto_1
    return-object v0
.end method

.method private appendThinking(Ljava/lang/String;)V
    .locals 4

    .line 309
    :try_start_0
    new-instance v0, Landroid/text/SpannableString;

    invoke-direct {v0, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 310
    new-instance p1, Landroid/text/style/ForegroundColorSpan;

    const v1, -0x822c04

    invoke-direct {p1, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    .line 311
    invoke-virtual {v0}, Landroid/text/SpannableString;->length()I

    move-result v1

    const/16 v2, 0x21

    const/4 v3, 0x0

    .line 310
    invoke-virtual {v0, p1, v3, v1, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 312
    iget-object p1, p0, Lcn/mhook/activity/ai/AiActivity;->aiOutput:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private appendToolEvent(Ljava/lang/String;)V
    .locals 3

    .line 287
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity;->aiOutput:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n\n\u2014 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    if-eqz p1, :cond_0

    .line 288
    const-string v0, "[MCP \u8fde\u63a5\u65ad\u5f00]"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 289
    const-string p1, "MCP \u670d\u52a1\u8fde\u63a5\u65ad\u5f00\uff0c\u672c\u6b21\u4f1a\u8bdd\u5df2\u7ec8\u6b62"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    .line 291
    :cond_0
    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->scrollBottom()V

    return-void
.end method

.method private buildHookConfig()Lcom/alibaba/fastjson/JSONObject;
    .locals 4

    .line 343
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    iget-object v1, p0, Lcn/mhook/activity/ai/AiActivity;->appName:Ljava/lang/String;

    .line 344
    invoke-static {p0, v0}, Lcom/tamsiree/rxkit/RxAppTool;->getAppVersionName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcn/mhook/activity/ai/AiActivity;->parsed:Lcom/alibaba/fastjson/JSONObject;

    .line 343
    invoke-static {v0, v1, v2, v3}, Lcn/mhook/ai/ResultParser;->buildHookConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 345
    const-string/jumbo v1, "time"

    invoke-static {}, Lcom/tamsiree/rxkit/RxTimeTool;->getCurTimeString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method private confirmOverwrite(Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/alibaba/fastjson/JSONObject;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/alibaba/fastjson/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 371
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u91cd\u590d\u914d\u7f6e"

    .line 372
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 373
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/AiActivity$14;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/AiActivity$14;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    .line 374
    const-string/jumbo v1, "\u8df3\u8fc7"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/AiActivity$13;

    invoke-direct {v0, p0, p3, p4, p2}, Lcn/mhook/activity/ai/AiActivity$13;-><init>(Lcn/mhook/activity/ai/AiActivity;Ljava/lang/String;Ljava/util/List;Lcom/alibaba/fastjson/JSONObject;)V

    .line 380
    const-string/jumbo p2, "\u8986\u76d6"

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 393
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private doAddConfig(Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V
    .locals 6

    .line 397
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    move-object v5, v2

    move-object v4, p1

    move-object v3, p2

    invoke-static/range {v0 .. v5}, Lcn/mhook/mhook/contentprovider/jsonCfg;->addCfg(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p1

    .line 398
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 399
    invoke-static {}, Lcn/mhook/mhook/contentprovider/jsonCfg;->getAllCfg()Lcom/alibaba/fastjson/JSONArray;

    .line 400
    const-string/jumbo p1, "\u4fdd\u5b58\u6210\u529f\uff0c\u5df2\u542f\u7528"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 402
    :cond_0
    const-string/jumbo p1, "\u5df2\u5b58\u5728\u76f8\u540c\u914d\u7f6e"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private enableActions()V
    .locals 4

    .line 323
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity;->parsed:Lcom/alibaba/fastjson/JSONObject;

    if-nez v0, :cond_0

    return-void

    .line 326
    :cond_0
    const-string v1, "action"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 327
    sget v1, Lcn/mhook/mhook/R$id;->aiFill:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "saveHook"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 328
    sget v1, Lcn/mhook/mhook/R$id;->aiSave:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method private fillEditPage()V
    .locals 3

    .line 332
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity;->parsed:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_1

    const-string v1, "action"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "saveHook"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 336
    :cond_0
    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->buildHookConfig()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 337
    new-instance v1, Landroid/content/Intent;

    const-class v2, Lcn/mhook/activity/editcfg/EditHookActivity;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 338
    const-string v2, "AiCfg"

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 339
    invoke-virtual {p0, v1}, Lcn/mhook/activity/ai/AiActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 333
    :cond_1
    :goto_0
    const-string/jumbo v0, "\u5f53\u524d\u7ed3\u679c\u4e0d\u662f Hook \u914d\u7f6e"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private findBuiltApk()Ljava/lang/String;
    .locals 15

    const/4 v0, 0x2

    .line 598
    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "/sdcard/Android/data/bin.mt.plus/mcp"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "/sdcard/Android/data/bin.mt.plus.canary/mcp"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-wide/16 v5, 0x0

    const/4 v2, 0x0

    move-object v8, v2

    move v7, v3

    :goto_0
    if-ge v7, v0, :cond_3

    .line 604
    aget-object v9, v1, v7

    .line 605
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 606
    invoke-virtual {v10}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-virtual {v10}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v9

    goto :goto_1

    :cond_0
    move-object v9, v2

    :goto_1
    if-eqz v9, :cond_2

    .line 608
    array-length v10, v9

    move v11, v3

    :goto_2
    if-ge v11, v10, :cond_2

    aget-object v12, v9, v11

    .line 609
    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v13

    if-eqz v13, :cond_1

    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v13

    const-string v14, "_sign.apk"

    invoke-virtual {v13, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_1

    invoke-virtual {v12}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    cmp-long v13, v13, v5

    if-lez v13, :cond_1

    .line 610
    invoke-virtual {v12}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    .line 611
    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    :cond_1
    add-int/lit8 v11, v11, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    if-eqz v8, :cond_4

    return-object v8

    :cond_4
    const/4 v5, 0x3

    .line 619
    new-array v5, v5, [Ljava/lang/String;

    const-string/jumbo v6, "su"

    aput-object v6, v5, v3

    const-string v6, "-c"

    aput-object v6, v5, v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "ls -t \'"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    aget-object v3, v1, v3

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "/*_sign.apk\' \'"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v1, v1, v4

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/*_sign.apk\' 2>/dev/null | head -n 1"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v5, v0

    invoke-static {v5}, Lcn/mhook/activity/ai/AiActivity;->rootExec([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 621
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    .line 622
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_5
    return-object v2
.end method

.method private getCfgByPkg(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/alibaba/fastjson/JSONObject;",
            ">;"
        }
    .end annotation

    .line 407
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 408
    invoke-static {}, Lcn/mhook/mhook/contentprovider/jsonCfg;->getAllCfg()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    .line 409
    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 410
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    .line 411
    const-string v3, "pkg"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 412
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private handleFixDoneResult(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 7

    const-string/jumbo v0, "\u4fee\u6539\u540e\u7684\u7b7e\u540d APK \u5df2\u4fdd\u5b58\uff1a\n"

    const-string/jumbo v1, "\u5b9a\u4f4d\u5230\u4ea7\u7269\u4f46\u62f7\u8d1d\u5931\u8d25\uff1a"

    const-string v2, "AI \u5df2\u5728 MT \u7aef\u6784\u5efa\u51fa\u7b7e\u540d APK\uff08"

    const-string/jumbo v3, "\u6539\u5305\u672a\u5b8c\u6210\uff1a"

    .line 499
    :try_start_0
    const-string v4, "action"

    invoke-virtual {p1, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 500
    const-string v5, "fixDone"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 501
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "reason"

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 504
    :cond_0
    const-string v3, "outputName"

    invoke-virtual {p1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 505
    const-string v4, "detail"

    invoke-virtual {p1, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_1

    .line 507
    const-string v4, ""

    .line 509
    :cond_1
    invoke-direct {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->appendChanges(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    move-result-object p1

    .line 510
    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->findBuiltApk()Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 511
    const-string v6, "AI \u6539\u5305\u5b8c\u6210"

    if-nez v5, :cond_3

    .line 512
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v3, :cond_2

    .line 513
    const-string/jumbo v3, "\u89c1 MT MCP \u8f93\u51fa\u76ee\u5f55"

    :cond_2
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string/jumbo v0, "\uff09\uff0c\u4f46\u672c\u673a\u672a\u5b9a\u4f4d\u5230\u8be5\u6587\u4ef6\u3002\n\n\u82e5 MT \u4e0e mHook \u4e0d\u5728\u540c\u4e00\u8bbe\u5907\uff0c\u8bf7\u5230 MT \u7ba1\u7406\u5668 MCP \u76ee\u5f55\u53d6\u56de\u8be5 APK \u4f7f\u7528\uff1b\u4fee\u6539\u6458\u8981\uff1a"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 512
    invoke-direct {p0, v6, p1}, Lcn/mhook/activity/ai/AiActivity;->showFixDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 517
    :cond_3
    iget-object v2, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    invoke-direct {p0, v2, v5}, Lcn/mhook/activity/ai/AiActivity;->saveBuiltApk(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_4

    .line 519
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 522
    :cond_4
    invoke-static {p0, v2}, Lcom/tamsiree/rxkit/RxClipboardTool;->copyText(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 523
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\n\u4fee\u6539\u6458\u8981\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\n\n\u53ef\u7528 MT\u7ba1\u7406\u5668/\u7384\u661f\u9006\u6838 \u5b89\u88c5\u6216\u7ee7\u7eed\u4e8c\u6b21\u4fee\u6539\u3002\u8def\u5f84\u5df2\u590d\u5236\u5230\u526a\u8d34\u677f\u3002"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v6, p1}, Lcn/mhook/activity/ai/AiActivity;->showFixDialog(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 528
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5904\u7406\u6539\u5305\u7ed3\u679c\u5931\u8d25\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private handlePickedApk(Landroid/net/Uri;)V
    .locals 2

    .line 145
    const-string/jumbo v0, "\u8bf7\u5c06\u9700\u5206\u6790\u5e94\u7528\u590d\u5236\u5230\u60a8\u6240\u7528\u7684 MCP \u670d\u52a1\u5668\u6307\u5b9a\u76ee\u5f55"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    .line 146
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/ai/AiActivity$10;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/ai/AiActivity$10;-><init>(Lcn/mhook/activity/ai/AiActivity;Landroid/net/Uri;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 192
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private initButtons()V
    .locals 2

    .line 76
    sget v0, Lcn/mhook/mhook/R$id;->aiSelectAppCard:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/ai/AiActivity$3;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ai/AiActivity$3;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    sget v0, Lcn/mhook/mhook/R$id;->aiStart:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/ai/AiActivity$4;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ai/AiActivity$4;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    sget v0, Lcn/mhook/mhook/R$id;->aiStop:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/ai/AiActivity$5;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ai/AiActivity$5;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 95
    sget v0, Lcn/mhook/mhook/R$id;->aiFill:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/ai/AiActivity$6;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ai/AiActivity$6;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    sget v0, Lcn/mhook/mhook/R$id;->aiSave:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/ai/AiActivity$7;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ai/AiActivity$7;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 107
    sget v0, Lcn/mhook/mhook/R$id;->aiFix:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/ai/AiActivity$8;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ai/AiActivity$8;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 113
    sget v0, Lcn/mhook/mhook/R$id;->aiCopy:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/ai/AiActivity$9;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ai/AiActivity$9;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private renderPatchPlan(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 4

    .line 573
    const-string v0, "detail"

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "\u8be5\u4fee\u6539\u65e0\u6cd5\u7528 Hook \u914d\u7f6e\u5b9e\u73b0\uff0c\u9700\u8981\u6539\u5305"

    invoke-static {v0, v1}, Lcn/mhook/activity/ai/AiActivity;->strOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 574
    iget-object v1, p0, Lcn/mhook/activity/ai/AiActivity;->aiOutput:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\n\n\u2014 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u2014\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 575
    invoke-direct {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->appendChanges(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    .line 576
    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->scrollBottom()V

    .line 577
    const-string/jumbo p1, "\u8be5\u9700\u6c42\u65e0\u6cd5\u7528 Hook \u914d\u7f6e\u5b9e\u73b0\uff0c\u5df2\u7ed9\u51fa\u6539\u5305\u65b9\u6848"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static varargs rootExec([Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 642
    :try_start_0
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Runtime;->exec([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object p0

    .line 643
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    .line 644
    invoke-virtual {p0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 645
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 647
    :goto_0
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 648
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 650
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Process;->waitFor()I

    .line 651
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 653
    :catchall_0
    const-string p0, ""

    return-object p0
.end method

.method private saveBuiltApk(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    .line 629
    const-string v0, "\'"

    const-string v1, "-c"

    const-string/jumbo v2, "su"

    .line 0
    const-string v3, "cp -f \'"

    const-string v4, "mkdir -p \'"

    const/4 v5, 0x0

    .line 629
    :try_start_0
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v6, "/\u6210\u54c1"

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 630
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x3

    .line 631
    new-array v8, v7, [Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v2, v8, v9

    const/4 v10, 0x1

    aput-object v1, v8, v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x2

    aput-object p1, v8, v4

    invoke-static {v8}, Lcn/mhook/activity/ai/AiActivity;->rootExec([Ljava/lang/String;)Ljava/lang/String;

    .line 632
    new-array p1, v7, [Ljava/lang/String;

    aput-object v2, p1, v9

    aput-object v1, p1, v10

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\' \'"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    aput-object p2, p1, v4

    invoke-static {p1}, Lcn/mhook/activity/ai/AiActivity;->rootExec([Ljava/lang/String;)Ljava/lang/String;

    .line 633
    invoke-static {}, Lcn/mhook/msu/su;->set777()V

    .line 634
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_0

    return-object v6

    :catchall_0
    :cond_0
    return-object v5
.end method

.method private saveConfig()V
    .locals 5

    .line 350
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity;->parsed:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v0, :cond_3

    const-string v1, "action"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "saveHook"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 354
    :cond_0
    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->buildHookConfig()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 355
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5ToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 356
    const-string v2, "keyStr"

    invoke-virtual {v0, v2, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 357
    invoke-static {v1}, Lcn/mhook/mhook/contentprovider/jsonCfg;->getCfgByKey(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 358
    const-string/jumbo v2, "\u5df2\u5b58\u5728\u76f8\u540c\u914d\u7f6e\uff0c\u662f\u5426\u8986\u76d6\uff1f"

    const/4 v3, 0x0

    invoke-direct {p0, v2, v0, v1, v3}, Lcn/mhook/activity/ai/AiActivity;->confirmOverwrite(Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/util/List;)V

    return-void

    .line 361
    :cond_1
    iget-object v2, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    invoke-direct {p0, v2}, Lcn/mhook/activity/ai/AiActivity;->getCfgByPkg(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    .line 362
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 363
    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/ai/AiActivity;->doAddConfig(Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    return-void

    .line 365
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u8be5\u8f6f\u4ef6\u5df2\u5b58\u5728 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e2a\u914d\u7f6e\uff0c\u662f\u5426\u8986\u76d6\uff1f"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v0, v1, v2}, Lcn/mhook/activity/ai/AiActivity;->confirmOverwrite(Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;Ljava/util/List;)V

    return-void

    .line 351
    :cond_3
    :goto_0
    const-string/jumbo v0, "\u5f53\u524d\u7ed3\u679c\u4e0d\u662f Hook \u914d\u7f6e"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private saveSettings(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    .line 731
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/ai/AiSetting;->setBaseUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 732
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/ai/AiSetting;->setApiKey(Landroid/content/Context;Ljava/lang/String;)V

    .line 733
    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/ai/AiSetting;->setModel(Landroid/content/Context;Ljava/lang/String;)V

    .line 735
    :try_start_0
    invoke-virtual {p4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p0, p1}, Lcn/mhook/ai/AiSetting;->setMaxTokens(Landroid/content/Context;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 739
    :catchall_0
    :try_start_1
    invoke-virtual {p5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p0, p1}, Lcn/mhook/ai/AiSetting;->setMaxSteps(Landroid/content/Context;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    return-void
.end method

.method private scrollBottom()V
    .locals 2

    .line 296
    :try_start_0
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity;->aiOutput:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 297
    new-instance v1, Lcn/mhook/activity/ai/AiActivity$12;

    invoke-direct {v1, p0, v0}, Lcn/mhook/activity/ai/AiActivity$12;-><init>(Lcn/mhook/activity/ai/AiActivity;Landroid/widget/ScrollView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private selectApp()V
    .locals 6

    .line 124
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 125
    const-string v1, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 126
    const-string v2, "application/vnd.android.package-archive"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v3, 0x2

    .line 127
    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const/4 v4, 0x1

    const-string v5, "application/octet-stream"

    aput-object v5, v3, v4

    const-string v4, "android.intent.extra.MIME_TYPES"

    invoke-virtual {v0, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const/16 v3, 0x238d

    .line 130
    :try_start_0
    invoke-virtual {p0, v0, v3}, Lcn/mhook/activity/ai/AiActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 133
    :catchall_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v4, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 134
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 135
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 136
    invoke-virtual {p0, v0, v3}, Lcn/mhook/activity/ai/AiActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    .line 138
    :catchall_1
    const-string/jumbo v0, "\u65e0\u6cd5\u6253\u5f00\u6587\u4ef6\u9009\u62e9\u5668"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private setActionButtonsEnabled(Z)V
    .locals 1

    .line 318
    sget v0, Lcn/mhook/mhook/R$id;->aiFill:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 319
    sget v0, Lcn/mhook/mhook/R$id;->aiSave:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    return-void
.end method

.method private showFixDialog(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 585
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 586
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 587
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcn/mhook/activity/ai/AiActivity$16;

    invoke-direct {p2, p0}, Lcn/mhook/activity/ai/AiActivity$16;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    .line 588
    const-string/jumbo v0, "\u77e5\u9053\u4e86"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 594
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private showMcpSettings()V
    .locals 2

    .line 782
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcn/mhook/activity/ai/McpSettingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 783
    invoke-virtual {p0, v0}, Lcn/mhook/activity/ai/AiActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private showSettings()V
    .locals 14

    .line 658
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 659
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 660
    invoke-virtual {p0}, Lcn/mhook/activity/ai/AiActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    float-to-int v6, v0

    .line 663
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->baseUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    .line 662
    const-string/jumbo v2, "\u63a5\u53e3\u5730\u5740 base_url"

    const-string/jumbo v3, "\u5982 https://api.openai.com/v1"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcn/mhook/activity/ai/AiActivity;->addSettingField(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v9

    .line 665
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->apiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x81

    .line 664
    const-string v2, "API Key"

    const-string/jumbo v3, "\u7528\u4e8e\u8c03\u7528\u63a5\u53e3\u7684\u5bc6\u94a5"

    invoke-direct/range {v0 .. v5}, Lcn/mhook/activity/ai/AiActivity;->addSettingField(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v10

    .line 667
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->model(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    .line 666
    const-string/jumbo v2, "\u6a21\u578b\u540d"

    const-string/jumbo v3, "\u5982 gpt-4o-mini / deepseek-chat"

    invoke-direct/range {v0 .. v5}, Lcn/mhook/activity/ai/AiActivity;->addSettingField(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v11

    .line 669
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->maxTokens(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    .line 668
    const-string/jumbo v2, "\u6700\u5927\u8f93\u51fa Tokens"

    const/4 v3, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcn/mhook/activity/ai/AiActivity;->addSettingField(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v12

    .line 671
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->maxSteps(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 670
    const-string/jumbo v2, "\u6700\u5927\u5de5\u5177\u8c03\u7528\u8f6e\u6570"

    const-string v3, "AI \u53ef\u8fde\u7eed\u8c03\u7528\u5de5\u5177\u7684\u8f6e\u6b21\u4e0a\u9650\uff08\u9ed8\u8ba4 32\uff09"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcn/mhook/activity/ai/AiActivity;->addSettingField(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Landroid/widget/EditText;

    move-result-object v13

    .line 673
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    mul-int/lit8 v3, v6, 0x14

    mul-int/lit8 v6, v6, 0x8

    const/4 v4, 0x0

    .line 674
    invoke-virtual {v2, v3, v6, v3, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 675
    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 677
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "AI \u8bbe\u7f6e"

    .line 678
    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 679
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v7, Lcn/mhook/activity/ai/AiActivity$18;

    move-object v8, v0

    invoke-direct/range {v7 .. v13}, Lcn/mhook/activity/ai/AiActivity$18;-><init>(Lcn/mhook/activity/ai/AiActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 680
    const-string/jumbo v0, "\u8fde\u63a5\u6d4b\u8bd5"

    invoke-virtual {v1, v0, v7}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 687
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v7, Lcn/mhook/activity/ai/AiActivity$17;

    move-object v8, p0

    invoke-direct/range {v7 .. v13}, Lcn/mhook/activity/ai/AiActivity$17;-><init>(Lcn/mhook/activity/ai/AiActivity;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;)V

    .line 688
    const-string/jumbo v1, "\u4fdd\u5b58"

    invoke-virtual {v0, v1, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 695
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private startAnalysis()V
    .locals 5

    .line 204
    iget-boolean v0, p0, Lcn/mhook/activity/ai/AiActivity;->running:Z

    if-eqz v0, :cond_0

    .line 205
    const-string/jumbo v0, "\u6b63\u5728\u5206\u6790\u4e2d\u2026"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 208
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 212
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity;->aiInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 213
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 214
    const-string/jumbo v0, "\u8bf7\u8f93\u5165\u9700\u6c42\u63cf\u8ff0"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 217
    :cond_2
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->baseUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->apiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->model(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    .line 222
    iput-boolean v1, p0, Lcn/mhook/activity/ai/AiActivity;->running:Z

    const/4 v1, 0x0

    .line 223
    iput-object v1, p0, Lcn/mhook/activity/ai/AiActivity;->parsed:Lcom/alibaba/fastjson/JSONObject;

    .line 224
    iget-object v1, p0, Lcn/mhook/activity/ai/AiActivity;->aiOutput:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v1, 0x0

    .line 225
    invoke-direct {p0, v1}, Lcn/mhook/activity/ai/AiActivity;->setActionButtonsEnabled(Z)V

    .line 226
    const-string v1, "AI \u5206\u6790\u4e2d\u2026"

    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    .line 228
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/mhook/activity/ai/AiActivity;->appName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff08"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v3, "\uff09"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcn/mhook/ai/AiPrompt;->build(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 229
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u76ee\u6807\u5e94\u7528\uff1a"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcn/mhook/activity/ai/AiActivity;->appName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "\uff09\n\u9700\u6c42\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 231
    new-instance v2, Lcn/mhook/activity/ai/AiActivity$11;

    invoke-direct {v2, p0}, Lcn/mhook/activity/ai/AiActivity$11;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    invoke-static {p0, v1, v0, v2}, Lcn/mhook/ai/AiSession;->run(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiSession$Listener;)V

    return-void

    .line 218
    :cond_4
    :goto_0
    const-string/jumbo v0, "\u8bf7\u5148\u5b8c\u6210 AI \u8bbe\u7f6e"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    .line 219
    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->showSettings()V

    return-void

    .line 209
    :cond_5
    :goto_1
    const-string/jumbo v0, "\u8bf7\u5148\u9009\u62e9\u76ee\u6807\u5e94\u7528"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private startFix()V
    .locals 6

    .line 419
    iget-boolean v0, p0, Lcn/mhook/activity/ai/AiActivity;->running:Z

    if-eqz v0, :cond_0

    .line 420
    const-string/jumbo v0, "\u6b63\u5728\u5904\u7406\u4e2d\u2026"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 423
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    .line 427
    :cond_1
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->baseUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->apiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->model(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_0

    .line 432
    :cond_2
    invoke-static {p0}, Lcn/mhook/ai/McpSetting;->enabledCount(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_3

    .line 433
    const-string/jumbo v0, "\u8bf7\u5148\u5728 MCP \u8bbe\u7f6e\u4e2d\u542f\u7528 MT \u670d\u52a1\u5668"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    .line 434
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcn/mhook/activity/ai/McpSettingActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcn/mhook/activity/ai/AiActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 437
    :cond_3
    iget-object v0, p0, Lcn/mhook/activity/ai/AiActivity;->aiInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 438
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 439
    const-string/jumbo v0, "\u8bf7\u8f93\u5165\u8981\u4fee\u6539\u7684\u9700\u6c42"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 442
    :cond_4
    iget-object v1, p0, Lcn/mhook/activity/ai/AiActivity;->aiOutput:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    .line 443
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    const-string v3, "AI \u8f93\u51fa\u5c06\u5728\u8fd9\u91cc\u663e\u793a"

    .line 444
    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    :cond_5
    move-object v1, v2

    :cond_6
    const/4 v3, 0x1

    .line 447
    iput-boolean v3, p0, Lcn/mhook/activity/ai/AiActivity;->running:Z

    .line 448
    iput-object v2, p0, Lcn/mhook/activity/ai/AiActivity;->parsed:Lcom/alibaba/fastjson/JSONObject;

    .line 449
    iget-object v2, p0, Lcn/mhook/activity/ai/AiActivity;->aiOutput:Landroid/widget/TextView;

    const-string v3, ""

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 450
    sget v2, Lcn/mhook/mhook/R$id;->aiFill:I

    invoke-virtual {p0, v2}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 451
    sget v2, Lcn/mhook/mhook/R$id;->aiSave:I

    invoke-virtual {p0, v2}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 452
    const-string v2, "AI \u6539\u5305\u4e2d\u2026"

    invoke-static {p0, v2}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    .line 454
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcn/mhook/activity/ai/AiActivity;->appName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "\uff08"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v4, "\uff09"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2, v0}, Lcn/mhook/ai/AiPrompt;->buildFix(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 455
    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u76ee\u6807\u5e94\u7528\uff1a"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lcn/mhook/activity/ai/AiActivity;->appName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcn/mhook/activity/ai/AiActivity;->appPkg:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, "\uff09\n\u9700\u6c42\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\u8bf7\u8c03\u7528 MT MCP \u6253\u5f00\u8be5 APK \u5b8c\u6210\u4fee\u6539\u5e76\u6784\u5efa\u7b7e\u540d APK\u3002"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz v1, :cond_7

    .line 458
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\n\n\u3010\u4e0a\u4e00\u6b21\u5206\u6790\u7684\u7ed3\u8bba\uff08\u5df2\u5b9a\u4f4d\u5230\u4fee\u6539\u65b9\u6cd5\u53ca\u4f4d\u7f6e\uff0c\u76f4\u63a5\u6cbf\u7528\uff0c\u4e0d\u8981\u518d\u4ece\u5934\u5206\u6790\uff09\u3011\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 462
    :cond_7
    new-instance v1, Lcn/mhook/activity/ai/AiActivity$15;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ai/AiActivity$15;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    invoke-static {p0, v2, v0, v1}, Lcn/mhook/ai/AiSession;->run(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiSession$Listener;)V

    return-void

    .line 428
    :cond_8
    :goto_0
    const-string/jumbo v0, "\u8bf7\u5148\u5b8c\u6210 AI \u8bbe\u7f6e"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    .line 429
    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->showSettings()V

    return-void

    .line 424
    :cond_9
    :goto_1
    const-string/jumbo v0, "\u8bf7\u5148\u9009\u62e9\u76ee\u6807\u5e94\u7528"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private static strOr(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_1

    .line 581
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-object p0

    :cond_1
    :goto_0
    return-object p1
.end method

.method private testConnection()V
    .locals 3

    .line 745
    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->baseUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->apiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->model(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 749
    :cond_0
    const-string/jumbo v0, "\u6b63\u5728\u6d4b\u8bd5\u8fde\u63a5\u2026"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    .line 750
    new-instance v0, Lcn/mhook/activity/ai/AiActivity$19;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/AiActivity$19;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    const-string/jumbo v1, "\u4f60\u662f\u8fde\u901a\u6027\u6d4b\u8bd5\u52a9\u624b\uff0c\u53ea\u56de\u590d OK \u5373\u53ef\uff0c\u4e0d\u8981\u8f93\u51fa\u5176\u4ed6\u5185\u5bb9\u3002"

    const-string/jumbo v2, "\u6d4b\u8bd5\u8fde\u63a5\uff0c\u8bf7\u56de\u590d OK\u3002"

    invoke-static {p0, v1, v2, v0}, Lcn/mhook/ai/AiClient;->stream(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiClient$Listener;)V

    return-void

    .line 746
    :cond_1
    :goto_0
    const-string/jumbo v0, "\u8bf7\u5148\u586b\u5199\u63a5\u53e3\u5730\u5740 / API Key / \u6a21\u578b"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 197
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x238d

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    .line 198
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 199
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->handlePickedApk(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 55
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 56
    sget p1, Lcn/mhook/mhook/R$layout;->activity_ai:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->setContentView(I)V

    .line 57
    sget p1, Lcn/mhook/mhook/R$id;->aiAppName:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity;->aiAppName:Landroid/widget/TextView;

    .line 58
    sget p1, Lcn/mhook/mhook/R$id;->aiOutput:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity;->aiOutput:Landroid/widget/TextView;

    .line 59
    sget p1, Lcn/mhook/mhook/R$id;->aiInput:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/ai/AiActivity;->aiInput:Landroid/widget/EditText;

    .line 60
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/AiActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/AiActivity$1;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    sget p1, Lcn/mhook/mhook/R$id;->aiClear:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/AiActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/AiActivity$2;-><init>(Lcn/mhook/activity/ai/AiActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    invoke-direct {p0}, Lcn/mhook/activity/ai/AiActivity;->initButtons()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .line 788
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 789
    invoke-static {}, Lcn/mhook/ai/AiClient;->stop()V

    .line 790
    invoke-static {}, Lcn/mhook/ai/AiSession;->stop()V

    return-void
.end method
