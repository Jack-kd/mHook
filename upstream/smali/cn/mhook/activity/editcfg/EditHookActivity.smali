.class public Lcn/mhook/activity/editcfg/EditHookActivity;
.super Landroid/app/Activity;
.source "EditHookActivity.java"


# instance fields
.field appNameItem:Landroid/widget/TextView;

.field config:Lcom/alibaba/fastjson/JSONObject;

.field private edit:Landroid/view/View;

.field hookContainer:Landroid/widget/LinearLayout;

.field hookList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field hookPlusOn:Z

.field hookPlusValue:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fputedit(Lcn/mhook/activity/editcfg/EditHookActivity;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->edit:Landroid/view/View;

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoAddHook(Lcn/mhook/activity/editcfg/EditHookActivity;Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/editcfg/EditHookActivity;->doAddHook(Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoAddNewConfig(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/editcfg/EditHookActivity;->doAddNewConfig(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveHookItems(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/editcfg/EditHookActivity;->removeHookItems(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveCfg(Lcn/mhook/activity/editcfg/EditHookActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->saveCfg()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateHookPlusUI(Lcn/mhook/activity/editcfg/EditHookActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->updateHookPlusUI()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookList:Ljava/util/List;

    const/4 v0, 0x0

    .line 40
    iput-boolean v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookPlusOn:Z

    return-void
.end method

.method private addItem(Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V
    .locals 3

    .line 297
    const-string v0, "hookType"

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 298
    const-string/jumbo v1, "setRet"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 299
    sget v0, Lcn/mhook/mhook/R$id;->hook_item_title:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const-string/jumbo v1, "\u4fee\u6539\u8fd4\u56de\u503c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 300
    sget v0, Lcn/mhook/mhook/R$id;->hook_item_detail:I

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u7c7b\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "className"

    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u65b9\u6cd5\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "methodName"

    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 302
    :cond_0
    invoke-virtual {p2, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 303
    new-instance v0, Lcn/mhook/activity/editcfg/EditHookActivity$10;

    invoke-direct {v0, p0, p2, p1}, Lcn/mhook/activity/editcfg/EditHookActivity$10;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;Landroid/view/View;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 315
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->edit:Landroid/view/View;

    if-nez p1, :cond_1

    .line 316
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 318
    :cond_1
    iget-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookList:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private createHookItem()Landroid/view/View;
    .locals 7

    .line 322
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 323
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 324
    sget v2, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/16 v2, 0x10

    .line 325
    invoke-direct {p0, v2}, Lcn/mhook/activity/editcfg/EditHookActivity;->dp(I)I

    move-result v2

    const/16 v3, 0xc

    .line 326
    invoke-direct {p0, v3}, Lcn/mhook/activity/editcfg/EditHookActivity;->dp(I)I

    move-result v3

    .line 327
    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 328
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 329
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 330
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    .line 331
    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const v4, 0x101030e

    invoke-virtual {v3, v4, v2, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 332
    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget v2, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    invoke-static {v3, v2, v4}, Landroidx/core/content/res/ResourcesCompat;->getDrawable(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 333
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x8

    .line 336
    invoke-direct {p0, v5}, Lcn/mhook/activity/editcfg/EditHookActivity;->dp(I)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 337
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 340
    sget v5, Lcn/mhook/mhook/R$id;->hook_item_title:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setId(I)V

    .line 341
    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    sget v6, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getColor(I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41600000    # 14.0f

    .line 342
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 343
    invoke-virtual {v2}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 344
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 346
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 347
    sget v2, Lcn/mhook/mhook/R$id;->hook_item_detail:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setId(I)V

    .line 348
    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v5, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 349
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v2, 0x2

    .line 350
    invoke-direct {p0, v2}, Lcn/mhook/activity/editcfg/EditHookActivity;->dp(I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 351
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x4

    .line 354
    invoke-direct {p0, v3}, Lcn/mhook/activity/editcfg/EditHookActivity;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 355
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 357
    new-instance v1, Lcn/mhook/activity/editcfg/EditHookActivity$11;

    invoke-direct {v1, p0, v0}, Lcn/mhook/activity/editcfg/EditHookActivity$11;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-object v0
.end method

.method private doAddHook(Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V
    .locals 1

    if-nez p2, :cond_0

    .line 288
    invoke-direct {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->createHookItem()Landroid/view/View;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/editcfg/EditHookActivity;->addItem(Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V

    return-void

    .line 290
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 291
    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/editcfg/EditHookActivity;->addItem(Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V

    const/4 p1, 0x0

    .line 292
    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->edit:Landroid/view/View;

    return-void
.end method

.method private doAddNewConfig(Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 471
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "keyStr"

    invoke-virtual {v0, v1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x1

    .line 472
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iget-object v5, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    move-object v6, v3

    move-object v1, p1

    move-object v4, p2

    invoke-static/range {v1 .. v6}, Lcn/mhook/mhook/contentprovider/jsonCfg;->addCfg(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/String;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/Boolean;)Ljava/lang/Boolean;

    move-result-object p1

    .line 473
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 474
    const-string/jumbo p1, "\u6dfb\u52a0\u6210\u529f"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 476
    :cond_0
    const-string/jumbo p1, "\u5df2\u5b58\u5728\u76f8\u540c\u914d\u7f6e"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    .line 478
    :goto_0
    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->finish()V

    return-void
.end method

.method private dp(I)I
    .locals 2

    int-to-float p1, p1

    .line 494
    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private findDuplicates(Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/alibaba/fastjson/JSONObject;",
            "Landroid/view/View;",
            ")",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .line 258
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 259
    const-string v1, "className"

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 260
    const-string v3, "methodName"

    invoke-virtual {p1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz v2, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    .line 264
    :cond_0
    iget-object v4, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookList:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    if-ne v5, p2, :cond_2

    goto :goto_0

    .line 268
    :cond_2
    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    .line 269
    instance-of v7, v6, Lcom/alibaba/fastjson/JSONObject;

    if-eqz v7, :cond_1

    .line 270
    check-cast v6, Lcom/alibaba/fastjson/JSONObject;

    .line 271
    invoke-virtual {v6, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v6, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 272
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0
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

    .line 482
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 483
    invoke-static {}, Lcn/mhook/mhook/contentprovider/jsonCfg;->getAllCfg()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    .line 484
    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 485
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    .line 486
    const-string v3, "pkg"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 487
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private initEdit()V
    .locals 4

    .line 74
    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 75
    const-string v2, "KeyStr"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 76
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/mhook/contentprovider/jsonCfg;->getCfgByKey(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    goto :goto_0

    :cond_0
    if-eqz v0, :cond_1

    .line 77
    const-string v2, "AiCfg"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 78
    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    goto :goto_0

    .line 80
    :cond_1
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    .line 82
    :goto_0
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    if-nez v0, :cond_2

    .line 83
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    :cond_2
    return-void
.end method

.method private initForm()V
    .locals 3

    .line 88
    sget v0, Lcn/mhook/mhook/R$id;->app_select_value:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->appNameItem:Landroid/widget/TextView;

    .line 89
    sget v0, Lcn/mhook/mhook/R$id;->app_select_row:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/editcfg/EditHookActivity$4;

    invoke-direct {v1, p0}, Lcn/mhook/activity/editcfg/EditHookActivity$4;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    sget v0, Lcn/mhook/mhook/R$id;->author_value:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 98
    sget v1, Lcn/mhook/mhook/R$id;->author_row:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/editcfg/EditHookActivity$5;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/editcfg/EditHookActivity$5;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    sget v0, Lcn/mhook/mhook/R$id;->detail_value:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 124
    sget v1, Lcn/mhook/mhook/R$id;->detail_row:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/editcfg/EditHookActivity$6;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/editcfg/EditHookActivity$6;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    sget v0, Lcn/mhook/mhook/R$id;->hook_plus_value:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookPlusValue:Landroid/widget/TextView;

    .line 150
    sget v0, Lcn/mhook/mhook/R$id;->hook_plus_row:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/editcfg/EditHookActivity$7;

    invoke-direct {v1, p0}, Lcn/mhook/activity/editcfg/EditHookActivity$7;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private loadHooks()V
    .locals 5

    .line 176
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "appPkg"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_4

    .line 178
    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->appNameItem:Landroid/widget/TextView;

    iget-object v2, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v3, "appName"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 179
    sget v1, Lcn/mhook/mhook/R$id;->author_value:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 180
    sget v2, Lcn/mhook/mhook/R$id;->detail_value:I

    invoke-virtual {p0, v2}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 181
    iget-object v3, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v4, "author"

    invoke-virtual {v3, v4}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v3, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    const-string/jumbo v3, "\u533f\u540d\u4f5c\u8005"

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 182
    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v3, "detail"

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_2
    const-string v1, ""

    :goto_2
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 183
    invoke-static {v0}, Lcn/mhook/mhook/contentprovider/appCfg;->getAppCfg(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-static {v0}, Lcn/mhook/mhook/contentprovider/appCfg;->getAppCfg(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    const-string v2, "hook+"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {v0}, Lcn/mhook/mhook/contentprovider/appCfg;->getAppCfg(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    iput-boolean v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookPlusOn:Z

    .line 184
    invoke-direct {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->updateHookPlusUI()V

    .line 186
    :cond_4
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "hooks"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 187
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 188
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    invoke-direct {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->createHookItem()Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcn/mhook/activity/editcfg/EditHookActivity;->addItem(Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V

    goto :goto_4

    :cond_5
    return-void
.end method

.method private onHookResult(Lcom/alibaba/fastjson/JSONObject;)V
    .locals 7

    .line 215
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->edit:Landroid/view/View;

    .line 216
    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->findDuplicates(Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)Ljava/util/List;

    move-result-object v1

    .line 217
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 218
    invoke-direct {p0, p1, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->doAddHook(Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V

    return-void

    .line 221
    :cond_0
    const-string v2, "className"

    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 222
    const-string v3, "methodName"

    invoke-virtual {p1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 223
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 224
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v5, "\u91cd\u590d\u914d\u7f6e"

    .line 225
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string/jumbo v6, "\u5df2\u5b58\u5728\u76f8\u540cHook\u914d\u7f6e\n\u7c7b\uff1a"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "\n\u65b9\u6cd5\uff1a"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\u662f\u5426\u8986\u76d6\uff1f"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 226
    invoke-virtual {v4, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string/jumbo v3, "\u8df3\u8fc7"

    const/4 v4, 0x0

    .line 227
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcn/mhook/activity/editcfg/EditHookActivity$8;

    invoke-direct {v3, p0, v1, p1, v0}, Lcn/mhook/activity/editcfg/EditHookActivity$8;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/util/List;Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V

    .line 228
    const-string/jumbo p1, "\u8986\u76d6"

    invoke-virtual {v2, p1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 236
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 238
    :cond_1
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u5b58\u5728 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 239
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e2a\u76f8\u540c\u914d\u7f6e\uff0c\u8bf7\u9009\u62e9"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const/4 v3, 0x4

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    const-string/jumbo v6, "\u8df3\u8fc7\u5f53\u524d"

    aput-object v6, v3, v4

    const-string/jumbo v4, "\u8986\u76d6\u5f53\u524d"

    aput-object v4, v3, v5

    const/4 v4, 0x2

    const-string/jumbo v5, "\u8df3\u8fc7\u5168\u90e8"

    aput-object v5, v3, v4

    const/4 v4, 0x3

    const-string/jumbo v5, "\u8986\u76d6\u5168\u90e8"

    aput-object v5, v3, v4

    new-instance v4, Lcn/mhook/activity/editcfg/EditHookActivity$9;

    invoke-direct {v4, p0, v1, p1, v0}, Lcn/mhook/activity/editcfg/EditHookActivity$9;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/util/List;Lcom/alibaba/fastjson/JSONObject;Landroid/view/View;)V

    .line 240
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 253
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private removeHookItems(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 280
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 281
    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 282
    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private saveCfg()V
    .locals 9

    .line 380
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "appPkg"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_5

    .line 381
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 382
    iget-object v2, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 383
    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 385
    :cond_0
    iget-object v2, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v3, "hooks"

    invoke-virtual {v2, v3, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v2, "time"

    invoke-static {}, Lcom/tamsiree/rxkit/RxTimeTool;->getCurTimeString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 387
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "keyStr"

    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const-string/jumbo v2, "\u8986\u76d6"

    if-eqz v0, :cond_1

    .line 388
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 389
    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u662f\u5426\u8986\u76d6\u539f\u914d\u7f6e\uff1f"

    .line 390
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/editcfg/EditHookActivity$13;

    invoke-direct {v1, p0}, Lcn/mhook/activity/editcfg/EditHookActivity$13;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;)V

    .line 391
    const-string/jumbo v2, "\u5426"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/editcfg/EditHookActivity$12;

    invoke-direct {v1, p0}, Lcn/mhook/activity/editcfg/EditHookActivity$12;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;)V

    .line 399
    const-string/jumbo v2, "\u662f"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 407
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 409
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 410
    iget-object v1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONObject;->toJSONString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/tamsiree/rxkit/RxEncryptTool;->encryptMD5ToString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 411
    invoke-static {v1}, Lcn/mhook/mhook/contentprovider/jsonCfg;->getCfgByKey(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v3

    const/4 v4, 0x0

    const-string/jumbo v5, "\u8df3\u8fc7"

    const-string/jumbo v6, "\u91cd\u590d\u914d\u7f6e"

    if-eqz v3, :cond_2

    .line 412
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 413
    invoke-virtual {v3, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string/jumbo v6, "\u5df2\u5b58\u5728\u76f8\u540c\u914d\u7f6e\uff0c\u662f\u5426\u8986\u76d6\uff1f"

    .line 414
    invoke-virtual {v3, v6}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    .line 415
    invoke-virtual {v3, v5, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Lcn/mhook/activity/editcfg/EditHookActivity$14;

    invoke-direct {v4, p0, v0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity$14;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    invoke-virtual {v3, v2, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 424
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 426
    :cond_2
    invoke-direct {p0, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->getCfgByPkg(Ljava/lang/String;)Ljava/util/List;

    move-result-object v3

    .line 427
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 428
    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/editcfg/EditHookActivity;->doAddNewConfig(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 429
    :cond_3
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x1

    if-ne v7, v8, :cond_4

    .line 430
    new-instance v7, Landroid/app/AlertDialog$Builder;

    invoke-direct {v7, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 431
    invoke-virtual {v7, v6}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    const-string/jumbo v7, "\u8be5\u8f6f\u4ef6\u5df2\u5b58\u5728 1 \u4e2a\u914d\u7f6e\uff0c\u662f\u5426\u8986\u76d6\uff1f"

    .line 432
    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    .line 433
    invoke-virtual {v6, v5, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    new-instance v5, Lcn/mhook/activity/editcfg/EditHookActivity$15;

    invoke-direct {v5, p0, v0, v3, v1}, Lcn/mhook/activity/editcfg/EditHookActivity$15;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    .line 434
    invoke-virtual {v4, v2, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 442
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 444
    :cond_4
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    const-string/jumbo v5, "\u8be5\u8f6f\u4ef6\u5df2\u5b58\u5728 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 445
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u4e2a\u914d\u7f6e\uff0c\u8bf7\u9009\u62e9"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const/4 v4, 0x4

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string/jumbo v6, "\u8df3\u8fc7\u5f53\u524d"

    aput-object v6, v4, v5

    const-string/jumbo v5, "\u8986\u76d6\u5f53\u524d"

    aput-object v5, v4, v8

    const/4 v5, 0x2

    const-string/jumbo v6, "\u8df3\u8fc7\u5168\u90e8"

    aput-object v6, v4, v5

    const/4 v5, 0x3

    const-string/jumbo v6, "\u8986\u76d6\u5168\u90e8"

    aput-object v6, v4, v5

    new-instance v5, Lcn/mhook/activity/editcfg/EditHookActivity$16;

    invoke-direct {v5, p0, v0, v3, v1}, Lcn/mhook/activity/editcfg/EditHookActivity$16;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    .line 446
    invoke-virtual {v2, v4, v5}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 461
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 466
    :cond_5
    const-string/jumbo v0, "\u4f3c\u4e4e\u5fd8\u4e86\u70b9\u4ec0\u4e48"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private updateHookPlusUI()V
    .locals 3

    .line 166
    iget-boolean v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookPlusOn:Z

    if-eqz v0, :cond_0

    .line 167
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookPlusValue:Landroid/widget/TextView;

    const-string/jumbo v1, "\u5df2\u542f\u7528"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 168
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookPlusValue:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_success:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 170
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookPlusValue:Landroid/widget/TextView;

    const-string/jumbo v1, "\u672a\u542f\u7528"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 171
    iget-object v0, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookPlusValue:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 197
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    const/4 v0, 0x2

    if-ne p2, v0, :cond_0

    if-eqz p3, :cond_0

    .line 199
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    .line 200
    const-string v1, "data"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 201
    invoke-direct {p0, v0}, Lcn/mhook/activity/editcfg/EditHookActivity;->onHookResult(Lcom/alibaba/fastjson/JSONObject;)V

    :cond_0
    const/16 v0, 0x2330

    if-ne p1, v0, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    .line 204
    const-string p1, "pkg"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 205
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    .line 206
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->appNameItem:Landroid/widget/TextView;

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxAppTool;->getAppName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 207
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string p3, "appPkg"

    invoke-virtual {p2, p3, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 208
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string p3, "appName"

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxAppTool;->getAppName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, p3, v0}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    iget-object p2, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->config:Lcom/alibaba/fastjson/JSONObject;

    const-string p3, "appVer"

    invoke-static {p0, p1}, Lcom/tamsiree/rxkit/RxAppTool;->getAppVersionName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 44
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 45
    sget p1, Lcn/mhook/mhook/R$layout;->activity_edit_hook:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/editcfg/EditHookActivity;->setContentView(I)V

    .line 46
    sget p1, Lcn/mhook/mhook/R$id;->hook_container:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcn/mhook/activity/editcfg/EditHookActivity;->hookContainer:Landroid/widget/LinearLayout;

    .line 47
    invoke-direct {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->initEdit()V

    .line 48
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/editcfg/EditHookActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/editcfg/EditHookActivity$1;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    sget p1, Lcn/mhook/mhook/R$id;->save:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/editcfg/EditHookActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/editcfg/EditHookActivity$2;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 60
    sget p1, Lcn/mhook/mhook/R$id;->btn_add_return:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/editcfg/EditHookActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/editcfg/EditHookActivity$3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/editcfg/EditHookActivity$3;-><init>(Lcn/mhook/activity/editcfg/EditHookActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    invoke-direct {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->initForm()V

    .line 70
    invoke-direct {p0}, Lcn/mhook/activity/editcfg/EditHookActivity;->loadHooks()V

    return-void
.end method
