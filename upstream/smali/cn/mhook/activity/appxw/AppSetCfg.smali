.class public Lcn/mhook/activity/appxw/AppSetCfg;
.super Landroid/app/Activity;
.source "AppSetCfg.java"


# instance fields
.field private container:Landroid/widget/LinearLayout;

.field private pkg:Ljava/lang/String;

.field private probeValue:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetpkg(Lcn/mhook/activity/appxw/AppSetCfg;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/appxw/AppSetCfg;->pkg:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mformatProbeList(Lcn/mhook/activity/appxw/AppSetCfg;Lcom/alibaba/fastjson/JSONArray;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->formatProbeList(Lcom/alibaba/fastjson/JSONArray;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetLevelCfg(Lcn/mhook/activity/appxw/AppSetCfg;Ljava/lang/String;)I
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->getLevelCfg(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgetTextCfg(Lcn/mhook/activity/appxw/AppSetCfg;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->getTextCfg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrefreshLevelStatus(Lcn/mhook/activity/appxw/AppSetCfg;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/appxw/AppSetCfg;->refreshLevelStatus(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshProbeDetail(Lcn/mhook/activity/appxw/AppSetCfg;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->refreshProbeDetail()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshStatus(Lcn/mhook/activity/appxw/AppSetCfg;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/appxw/AppSetCfg;->refreshStatus(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshTextStatus(Lcn/mhook/activity/appxw/AppSetCfg;Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/appxw/AppSetCfg;->refreshTextStatus(Landroid/widget/TextView;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowMethodReturnDialog(Lcn/mhook/activity/appxw/AppSetCfg;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->showMethodReturnDialog()V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private addAppRow()V
    .locals 4

    .line 128
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->newRow()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 129
    const-string/jumbo v1, "\u5e94\u7528\uff08\u70b9\u51fb\u542f\u52a8\uff09"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 130
    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowValue(Landroid/widget/LinearLayout;)Landroid/widget/TextView;

    move-result-object v1

    .line 131
    iget-object v2, p0, Lcn/mhook/activity/appxw/AppSetCfg;->pkg:Ljava/lang/String;

    invoke-static {p0, v2}, Lcom/tamsiree/rxkit/RxAppTool;->getAppName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 132
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 133
    new-instance v1, Lcn/mhook/activity/appxw/AppSetCfg$2;

    invoke-direct {v1, p0}, Lcn/mhook/activity/appxw/AppSetCfg$2;-><init>(Lcn/mhook/activity/appxw/AppSetCfg;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addLevelRow(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 224
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->newRow()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 225
    invoke-direct {p0, v0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 226
    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowValue(Landroid/widget/LinearLayout;)Landroid/widget/TextView;

    move-result-object v1

    .line 227
    invoke-direct {p0, v1, p2}, Lcn/mhook/activity/appxw/AppSetCfg;->refreshLevelStatus(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 228
    new-instance v2, Lcn/mhook/activity/appxw/AppSetCfg$5;

    invoke-direct {v2, p0, p2, p1, v1}, Lcn/mhook/activity/appxw/AppSetCfg$5;-><init>(Lcn/mhook/activity/appxw/AppSetCfg;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 252
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addProbeRow()V
    .locals 2

    .line 305
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->newRow()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 306
    const-string/jumbo v1, "\u65b9\u6cd5\u8fd4\u56de\u503c\u63a2\u6d4b"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 307
    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowValue(Landroid/widget/LinearLayout;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg;->probeValue:Landroid/widget/TextView;

    .line 308
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->refreshProbeDetail()V

    .line 309
    new-instance v1, Lcn/mhook/activity/appxw/AppSetCfg$7;

    invoke-direct {v1, p0}, Lcn/mhook/activity/appxw/AppSetCfg$7;-><init>(Lcn/mhook/activity/appxw/AppSetCfg;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg;->container:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addRowTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 108
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 109
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 110
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v1, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41700000    # 15.0f

    .line 111
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 112
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p2

    const/4 v1, 0x1

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 113
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {p2, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private addRowValue(Landroid/widget/LinearLayout;)Landroid/widget/TextView;
    .locals 3

    .line 118
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 119
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41500000    # 13.0f

    .line 120
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 121
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private addSectionTitle(Ljava/lang/String;)V
    .locals 4

    .line 77
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 78
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 80
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 81
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    const/4 p1, 0x4

    .line 82
    invoke-direct {p0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v1

    const/16 v2, 0xe

    invoke-direct {p0, v2}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {p0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 83
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg;->container:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addShowSigRow(Ljava/lang/String;)V
    .locals 2

    .line 274
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->newRow()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 275
    invoke-direct {p0, v0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 276
    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowValue(Landroid/widget/LinearLayout;)Landroid/widget/TextView;

    move-result-object p1

    .line 277
    new-instance v1, Lcn/mhook/activity/appxw/AppSetCfg$6;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/appxw/AppSetCfg$6;-><init>(Lcn/mhook/activity/appxw/AppSetCfg;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 301
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addTextRow(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 173
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->newRow()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 174
    invoke-direct {p0, v0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 175
    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowValue(Landroid/widget/LinearLayout;)Landroid/widget/TextView;

    move-result-object v1

    .line 176
    invoke-direct {p0, v1, p2}, Lcn/mhook/activity/appxw/AppSetCfg;->refreshTextStatus(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 177
    new-instance v2, Lcn/mhook/activity/appxw/AppSetCfg$4;

    invoke-direct {v2, p0, p2, p1, v1}, Lcn/mhook/activity/appxw/AppSetCfg$4;-><init>(Lcn/mhook/activity/appxw/AppSetCfg;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 201
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addToggleRow(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 150
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->newRow()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 151
    invoke-direct {p0, v0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowTitle(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/TextView;

    .line 152
    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addRowValue(Landroid/widget/LinearLayout;)Landroid/widget/TextView;

    move-result-object p1

    .line 153
    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/appxw/AppSetCfg;->refreshStatus(Landroid/widget/TextView;Ljava/lang/String;)V

    .line 154
    new-instance v1, Lcn/mhook/activity/appxw/AppSetCfg$3;

    invoke-direct {v1, p0, p2, p1}, Lcn/mhook/activity/appxw/AppSetCfg$3;-><init>(Lcn/mhook/activity/appxw/AppSetCfg;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    iget-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg;->container:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private dp(I)I
    .locals 2

    int-to-float p1, p1

    .line 444
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private formatProbeList(Lcom/alibaba/fastjson/JSONArray;)Ljava/lang/String;
    .locals 4

    if-eqz p1, :cond_2

    .line 423
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 424
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 425
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 426
    check-cast v1, Lcom/alibaba/fastjson/JSONObject;

    .line 427
    const-string v2, "className"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "methodName"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 429
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 423
    :cond_2
    :goto_1
    const-string/jumbo p1, "\uff08\u6682\u65e0\uff09"

    return-object p1
.end method

.method private getLevelCfg(Ljava/lang/String;)I
    .locals 2

    .line 263
    :try_start_0
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg;->pkg:Ljava/lang/String;

    invoke-static {v0}, Lcn/mhook/mhook/contentprovider/appCfg;->getAppCfg(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 264
    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 265
    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    :cond_0
    const/4 p1, 0x3

    return p1
.end method

.method private getMethodReturnConfig()Lcom/alibaba/fastjson/JSONArray;
    .locals 3

    .line 328
    const-string v0, "methodReturn"

    :try_start_0
    iget-object v1, p0, Lcn/mhook/activity/appxw/AppSetCfg;->pkg:Ljava/lang/String;

    invoke-static {v1}, Lcn/mhook/mhook/contentprovider/appCfg;->getAppCfg(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 329
    invoke-virtual {v1, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 330
    invoke-virtual {v1, v0}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 334
    :catchall_0
    :cond_0
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    return-object v0
.end method

.method private getTextCfg(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 213
    :try_start_0
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg;->pkg:Ljava/lang/String;

    invoke-static {v0}, Lcn/mhook/mhook/contentprovider/appCfg;->getAppCfg(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 214
    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 215
    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 219
    :catchall_0
    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method private initView()V
    .locals 2

    .line 46
    const-string/jumbo v0, "\u57fa\u672c"

    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addSectionTitle(Ljava/lang/String;)V

    .line 47
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->addAppRow()V

    .line 48
    const-string/jumbo v0, "\u603b\u5f00\u5173"

    const-string v1, "appCfgEnable"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    const-string v0, "UI"

    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addSectionTitle(Ljava/lang/String;)V

    .line 51
    const-string/jumbo v0, "\u5bf9\u8bdd\u6846"

    const-string v1, "dialog"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    const-string v0, "Toast"

    const-string/jumbo v1, "toast"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    const-string/jumbo v0, "\u5f39\u7a97"

    const-string/jumbo v1, "show_view"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    const-string/jumbo v0, "\u754c\u9762\u8df3\u8f6c"

    const-string v1, "activity_goto"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    const-string/jumbo v0, "\u754c\u9762\u5173\u95ed"

    const-string v1, "activity_finish"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    const-string/jumbo v0, "\u70b9\u51fb\u4e8b\u4ef6"

    const-string v1, "button"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    const-string/jumbo v0, "\u6570\u636e"

    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addSectionTitle(Ljava/lang/String;)V

    .line 59
    const-string/jumbo v0, "\u8bbf\u95ee\u5b58\u50a8\u64cd\u4f5c"

    const-string v1, "file"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    const-string v0, "JSON\u6dfb\u52a0"

    const-string v1, "putJson"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    const-string/jumbo v0, "\u7f51\u7edc"

    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addSectionTitle(Ljava/lang/String;)V

    .line 63
    const-string/jumbo v0, "\u4ee3\u7406\u68c0\u6d4b\u53ca\u5c4f\u853d"

    const-string v1, "cProperty"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    const-string/jumbo v0, "\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b"

    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addSectionTitle(Ljava/lang/String;)V

    .line 66
    const-string/jumbo v0, "\u8fd0\u884c\u65f6\u7b7e\u540d\u7ed5\u8fc7"

    const-string/jumbo v1, "signBypass"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addToggleRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    const-string/jumbo v0, "\u6b63\u7248\u7b7e\u540d(hex/base64)"

    const-string/jumbo v1, "signBypassSig"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addTextRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    const-string/jumbo v0, "\u6b63\u7248APK\u8def\u5f84(\u53ef\u9009)"

    const-string/jumbo v1, "signBypassApk"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addTextRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    const-string/jumbo v0, "\u7ed5\u8fc7\u7ea7\u522b(1-4)"

    const-string/jumbo v1, "signBypassLevel"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->addLevelRow(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    const-string/jumbo v0, "\u67e5\u770b\u5f53\u524d\u5e94\u7528\u7b7e\u540d"

    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addShowSigRow(Ljava/lang/String;)V

    .line 72
    const-string/jumbo v0, "\u81ea\u5b9a\u4e49"

    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->addSectionTitle(Ljava/lang/String;)V

    .line 73
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->addProbeRow()V

    return-void
.end method

.method private newRow()Landroid/widget/LinearLayout;
    .locals 6

    .line 89
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 90
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 91
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 92
    sget v2, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/4 v2, 0x1

    .line 93
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 94
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 95
    new-instance v3, Landroid/util/TypedValue;

    invoke-direct {v3}, Landroid/util/TypedValue;-><init>()V

    .line 96
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    const v5, 0x101030e

    invoke-virtual {v4, v5, v3, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 97
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    iget v3, v3, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    invoke-static {v2, v3, v4}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 98
    invoke-direct {p0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v2

    invoke-direct {p0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v3

    invoke-direct {p0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v4

    invoke-direct {p0, v1}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 99
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x8

    .line 102
    invoke-direct {p0, v2}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 103
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private refreshLevelStatus(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 2

    .line 256
    invoke-direct {p0, p2}, Lcn/mhook/activity/appxw/AppSetCfg;->getLevelCfg(Ljava/lang/String;)I

    move-result p2

    .line 257
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Lv."

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 258
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v0, Lcn/mhook/mhook/R$color;->md_success:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private refreshProbeDetail()V
    .locals 5

    .line 319
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg;->probeValue:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 320
    :cond_0
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getMethodReturnConfig()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 321
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    .line 322
    :goto_1
    iget-object v2, p0, Lcn/mhook/activity/appxw/AppSetCfg;->probeValue:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    const-string/jumbo v0, "\u672a\u914d\u7f6e"

    goto :goto_2

    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u5df2\u914d\u7f6e "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u4e2a\u65b9\u6cd5"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg;->probeValue:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz v1, :cond_4

    sget v1, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    goto :goto_3

    :cond_4
    sget v1, Lcn/mhook/mhook/R$color;->md_success:I

    :goto_3
    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private refreshStatus(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 1

    .line 166
    invoke-virtual {p0, p2}, Lcn/mhook/activity/appxw/AppSetCfg;->getEnable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 167
    const-string/jumbo v0, "\u5df2\u5f00\u542f"

    goto :goto_0

    :cond_0
    const-string/jumbo v0, "\u672a\u5f00\u542f"

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz p2, :cond_1

    sget p2, Lcn/mhook/mhook/R$color;->md_success:I

    goto :goto_1

    :cond_1
    sget p2, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    :goto_1
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private refreshTextStatus(Landroid/widget/TextView;Ljava/lang/String;)V
    .locals 4

    .line 205
    invoke-direct {p0, p2}, Lcn/mhook/activity/appxw/AppSetCfg;->getTextCfg(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    .line 206
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_2

    .line 207
    const-string/jumbo p2, "\u672a\u914d\u7f6e"

    goto :goto_2

    :cond_2
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x14

    if-le v2, v3, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string/jumbo v0, "\u2026"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_3
    :goto_2
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    if-eqz v1, :cond_4

    sget v0, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    goto :goto_3

    :cond_4
    sget v0, Lcn/mhook/mhook/R$color;->md_success:I

    :goto_3
    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private showMethodReturnDialog()V
    .locals 12

    .line 339
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getMethodReturnConfig()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v4

    .line 340
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 341
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x14

    .line 342
    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v1

    const/16 v2, 0x8

    invoke-direct {p0, v2}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v3

    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v0

    const/4 v5, 0x0

    invoke-virtual {v6, v1, v3, v0, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move v0, v2

    .line 344
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 345
    const-string/jumbo v1, "\u5168\u9650\u5b9a\u7c7b\u540d\uff0c\u5982 com.example.Foo"

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 346
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 347
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 348
    invoke-virtual {v2, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 349
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 351
    new-instance v3, Landroid/widget/EditText;

    invoke-direct {v3, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 352
    const-string/jumbo v7, "\u65b9\u6cd5\u540d\uff0c\u5982 getTime / isVip"

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 353
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    sget v8, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getColor(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 354
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    sget v8, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {v7, v8}, Landroid/content/res/Resources;->getColor(I)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/EditText;->setTextColor(I)V

    .line 355
    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setTextSize(F)V

    .line 356
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 358
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 359
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 360
    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 361
    const-string v8, "+ \u6dfb\u52a0"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 362
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget v9, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getColor(I)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41700000    # 15.0f

    .line 363
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 364
    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v9

    const/16 v10, 0x18

    invoke-direct {p0, v10}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v10

    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v11

    invoke-virtual {v7, v5, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 365
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 366
    const-string/jumbo v10, "\u6e05\u7a7a"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 367
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    sget v11, Lcn/mhook/mhook/R$color;->md_danger:I

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getColor(I)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 368
    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 369
    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v8

    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppSetCfg;->dp(I)I

    move-result v0

    invoke-virtual {v9, v5, v8, v5, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 370
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 371
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 372
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 374
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x41500000    # 13.0f

    .line 375
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 376
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 377
    invoke-direct {p0, v4}, Lcn/mhook/activity/appxw/AppSetCfg;->formatProbeList(Lcom/alibaba/fastjson/JSONArray;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 378
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 380
    new-instance v0, Lcn/mhook/activity/appxw/AppSetCfg$8;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcn/mhook/activity/appxw/AppSetCfg$8;-><init>(Lcn/mhook/activity/appxw/AppSetCfg;Landroid/widget/EditText;Landroid/widget/EditText;Lcom/alibaba/fastjson/JSONArray;Landroid/widget/TextView;)V

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 398
    new-instance v0, Lcn/mhook/activity/appxw/AppSetCfg$9;

    invoke-direct {v0, p0, v4, v5}, Lcn/mhook/activity/appxw/AppSetCfg$9;-><init>(Lcn/mhook/activity/appxw/AppSetCfg;Lcom/alibaba/fastjson/JSONArray;Landroid/widget/TextView;)V

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 406
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v2, "\u65b9\u6cd5\u8fd4\u56de\u503c\u63a2\u6d4b"

    .line 407
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "hook \u540e\u6bcf\u6b21\u8c03\u7528\u90fd\u4f1a\u628a\u8fd4\u56de\u503c\u8bb0\u5f55\u5230\u884c\u4e3a\u65e5\u5fd7\uff08\u542b\u65f6\u95f4\u6233\u6beb\u79d2/\u79d2\u5224\u65ad\uff09"

    .line 408
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 409
    invoke-virtual {v0, v6}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    .line 410
    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcn/mhook/activity/appxw/AppSetCfg$10;

    invoke-direct {v2, p0, v4}, Lcn/mhook/activity/appxw/AppSetCfg$10;-><init>(Lcn/mhook/activity/appxw/AppSetCfg;Lcom/alibaba/fastjson/JSONArray;)V

    .line 411
    const-string/jumbo v3, "\u4fdd\u5b58"

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 419
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public getAppCfg()Lcom/alibaba/fastjson/JSONObject;
    .locals 1

    .line 433
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppSetCfg;->pkg:Ljava/lang/String;

    invoke-static {v0}, Lcn/mhook/mhook/contentprovider/appCfg;->getAppCfg(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public getEnable(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1

    .line 437
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getAppCfg()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getAppCfg()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getAppCfg()Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    .line 438
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    .line 440
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 31
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 32
    sget p1, Lcn/mhook/mhook/R$layout;->activity_xw_set:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->setContentView(I)V

    .line 33
    sget p1, Lcn/mhook/mhook/R$id;->cfg_container:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg;->container:Landroid/widget/LinearLayout;

    .line 34
    invoke-virtual {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "pkg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/appxw/AppSetCfg;->pkg:Ljava/lang/String;

    .line 35
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/appxw/AppSetCfg;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/appxw/AppSetCfg$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/appxw/AppSetCfg$1;-><init>(Lcn/mhook/activity/appxw/AppSetCfg;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 41
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppSetCfg;->initView()V

    return-void
.end method
