.class public Lcn/mhook/activity/ai/McpSettingActivity;
.super Landroid/app/Activity;
.source "McpSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;
    }
.end annotation


# instance fields
.field private opList:Landroid/widget/LinearLayout;

.field private serverList:Landroid/widget/LinearLayout;


# direct methods
.method static bridge synthetic -$$Nest$maddServer(Lcn/mhook/activity/ai/McpSettingActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->addServer()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdeleteServer(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity;->deleteServer(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoTest(Lcn/mhook/activity/ai/McpSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcn/mhook/activity/ai/McpSettingActivity;->doTest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$meditServer(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity;->editServer(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfinishAdd(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity;->finishAdd(Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprobeAll(Lcn/mhook/activity/ai/McpSettingActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->probeAll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpromptField(Lcn/mhook/activity/ai/McpSettingActivity;ILcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcn/mhook/activity/ai/McpSettingActivity;->promptField(ILcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lcn/mhook/activity/ai/McpSettingActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->refresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowServerMenu(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity;->showServerMenu(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtestServer(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity;->testServer(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoggleEnable(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity;->toggleEnable(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private addOp(Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)V
    .locals 4

    .line 105
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$layout;->item_mcp_op:I

    iget-object v2, p0, Lcn/mhook/activity/ai/McpSettingActivity;->opList:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 106
    sget v1, Lcn/mhook/mhook/R$id;->op_title:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    sget p1, Lcn/mhook/mhook/R$id;->op_desc:I

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    sget p1, Lcn/mhook/mhook/R$id;->op_icon:I

    invoke-virtual {v0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    invoke-virtual {p1, v3}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 109
    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 110
    invoke-virtual {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setColorFilter(I)V

    .line 111
    invoke-virtual {v0, p5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    iget-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity;->opList:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addServer()V
    .locals 4

    .line 176
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    const/4 v1, 0x0

    .line 177
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "enable"

    invoke-virtual {v0, v3, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x0

    .line 178
    invoke-direct {p0, v1, v0, v2}, Lcn/mhook/activity/ai/McpSettingActivity;->promptField(ILcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method private applyToggle(Landroid/view/View;Landroid/view/View;Z)V
    .locals 2

    if-nez p1, :cond_0

    goto :goto_0

    .line 134
    :cond_0
    invoke-virtual {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41a00000    # 20.0f

    mul-float/2addr v0, v1

    if-eqz p3, :cond_1

    .line 136
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v1, Lcn/mhook/mhook/R$color;->md_success:I

    invoke-virtual {p3, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    if-eqz p2, :cond_2

    .line 138
    invoke-virtual {p2, v0}, Landroid/view/View;->setTranslationX(F)V

    return-void

    .line 141
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const p3, -0x7f4b5565

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/Drawable;->setTint(I)V

    if-eqz p2, :cond_2

    const/4 p1, 0x0

    .line 143
    invoke-virtual {p2, p1}, Landroid/view/View;->setTranslationX(F)V

    :cond_2
    :goto_0
    return-void
.end method

.method private buildOpItems()V
    .locals 12

    .line 81
    sget v3, Lcn/mhook/mhook/R$drawable;->ic_add:I

    sget v4, Lcn/mhook/mhook/R$color;->md_success:I

    new-instance v5, Lcn/mhook/activity/ai/McpSettingActivity$4;

    invoke-direct {v5, p0}, Lcn/mhook/activity/ai/McpSettingActivity$4;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;)V

    const-string/jumbo v1, "\u6dfb\u52a0\u81ea\u5b9a\u4e49\u670d\u52a1\u5668"

    const-string/jumbo v2, "\u65b0\u589e\u4efb\u610f MCP \u540e\u7aef\uff0c\u652f\u6301\u81ea\u5b9a\u4e49\u5730\u5740\u4e0e Token"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcn/mhook/activity/ai/McpSettingActivity;->addOp(Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)V

    move-object v6, v0

    .line 88
    sget v9, Lcn/mhook/mhook/R$drawable;->ic_analyze:I

    sget v10, Lcn/mhook/mhook/R$color;->md_primary:I

    new-instance v11, Lcn/mhook/activity/ai/McpSettingActivity$5;

    invoke-direct {v11, p0}, Lcn/mhook/activity/ai/McpSettingActivity$5;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;)V

    const-string/jumbo v7, "\u4e00\u952e\u63a2\u6d4b\u5e76\u542f\u7528"

    const-string/jumbo v8, "\u81ea\u52a8\u5339\u914d MT/\u7384\u661f\u9006\u6838/ProxyPin \u5019\u9009\u7aef\u53e3"

    invoke-direct/range {v6 .. v11}, Lcn/mhook/activity/ai/McpSettingActivity;->addOp(Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)V

    .line 95
    sget v9, Lcn/mhook/mhook/R$drawable;->ic_help:I

    sget v10, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    new-instance v11, Lcn/mhook/activity/ai/McpSettingActivity$6;

    invoke-direct {v11, p0}, Lcn/mhook/activity/ai/McpSettingActivity$6;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;)V

    const-string/jumbo v7, "\u4f7f\u7528\u8bf4\u660e"

    const-string/jumbo v8, "\u9700\u5148\u5728 MT\u7ba1\u7406\u5668/\u7384\u661f\u9006\u6838/ProxyPin \u5185\u542f\u52a8 MCP \u670d\u52a1"

    invoke-direct/range {v6 .. v11}, Lcn/mhook/activity/ai/McpSettingActivity;->addOp(Ljava/lang/String;Ljava/lang/String;IILandroid/view/View$OnClickListener;)V

    return-void
.end method

.method private buildServerRow(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)Landroid/view/View;
    .locals 4

    .line 59
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$layout;->item_mcp_server:I

    iget-object v2, p0, Lcn/mhook/activity/ai/McpSettingActivity;->serverList:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 60
    sget v1, Lcn/mhook/mhook/R$id;->server_name:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-direct {p0, p2}, Lcn/mhook/activity/ai/McpSettingActivity;->labelOf(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 61
    sget v1, Lcn/mhook/mhook/R$id;->server_url:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const-string/jumbo v2, "url"

    invoke-virtual {p2, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 62
    sget v1, Lcn/mhook/mhook/R$id;->server_toggle:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$id;->server_toggle_knob:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "enable"

    .line 63
    invoke-virtual {p2, v3}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v3

    .line 62
    invoke-direct {p0, v1, v2, v3}, Lcn/mhook/activity/ai/McpSettingActivity;->applyToggle(Landroid/view/View;Landroid/view/View;Z)V

    .line 64
    new-instance v1, Lcn/mhook/activity/ai/McpSettingActivity$2;

    invoke-direct {v1, p0, p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity$2;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    new-instance v1, Lcn/mhook/activity/ai/McpSettingActivity$3;

    invoke-direct {v1, p0, p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity$3;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-object v0
.end method

.method private deleteServer(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 3

    .line 278
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u5220\u9664\u670d\u52a1\u5668"

    .line 279
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u786e\u5b9a\u8981\u5220\u9664 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 280
    invoke-direct {p0, p2}, Lcn/mhook/activity/ai/McpSettingActivity;->labelOf(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u5417\uff1f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/ai/McpSettingActivity$12;

    invoke-direct {v1, p0}, Lcn/mhook/activity/ai/McpSettingActivity$12;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;)V

    .line 281
    const-string/jumbo v2, "\u53d6\u6d88"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/ai/McpSettingActivity$11;

    invoke-direct {v1, p0, p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity$11;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    .line 287
    const-string/jumbo p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 297
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private doTest(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string/jumbo v0, "\u8fde\u63a5\u6210\u529f\uff0c"

    .line 325
    :try_start_0
    invoke-static {p1, p2, p3}, Lcn/mhook/ai/McpManager;->getClient(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcn/mhook/ai/McpClient;

    move-result-object p2

    .line 326
    invoke-virtual {p2}, Lcn/mhook/ai/McpClient;->listTools()Lcom/alibaba/fastjson/JSONArray;

    move-result-object p2

    invoke-virtual {p2}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result p2

    .line 327
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, " \u63d0\u4f9b "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " \u4e2a\u5de5\u5177"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p2

    .line 329
    invoke-static {p1}, Lcn/mhook/ai/McpManager;->invalidate(Ljava/lang/String;)V

    .line 330
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p3, "\u8fde\u63a5\u5931\u8d25\uff1a"

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_0

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private editServer(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2

    .line 168
    new-instance p1, Lcom/alibaba/fastjson/JSONObject;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Lcom/alibaba/fastjson/JSONObject;-><init>(Z)V

    .line 169
    const-string v0, "name"

    invoke-virtual {p2, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    const-string/jumbo v0, "url"

    invoke-virtual {p2, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    const-string/jumbo v0, "token"

    invoke-virtual {p2, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 172
    invoke-direct {p0, v0, p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity;->promptField(ILcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V

    return-void
.end method

.method private static findInArray(Lcom/alibaba/fastjson/JSONArray;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;
    .locals 2

    .line 268
    invoke-virtual {p0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 269
    check-cast v0, Lcom/alibaba/fastjson/JSONObject;

    if-eqz p1, :cond_0

    .line 270
    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private finishAdd(Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 7

    .line 232
    invoke-static {p0}, Lcn/mhook/ai/McpSetting;->getServers(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    .line 233
    const-string/jumbo v1, "\u5df2\u5b58\u5728\u540c\u540d\u670d\u52a1\u5668"

    const-string v2, "label"

    const-string v3, "name"

    if-eqz p2, :cond_3

    .line 234
    invoke-virtual {p2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 235
    invoke-virtual {p1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 236
    invoke-static {v0, v4}, Lcn/mhook/activity/ai/McpSettingActivity;->findInArray(Lcom/alibaba/fastjson/JSONArray;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v6

    if-nez v6, :cond_0

    .line 238
    const-string/jumbo p1, "\u76ee\u6807\u670d\u52a1\u5668\u4e0d\u5b58\u5728\uff0c\u8bf7\u8fd4\u56de\u91cd\u8bd5"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 241
    :cond_0
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-static {v0, v5}, Lcn/mhook/activity/ai/McpSettingActivity;->findInArray(Lcom/alibaba/fastjson/JSONArray;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 242
    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 245
    :cond_1
    invoke-virtual {v6, v3, v5}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 246
    const-string/jumbo v1, "url"

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v1, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 247
    const-string/jumbo v1, "token"

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v1, v4}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    invoke-virtual {v6, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v6, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 249
    :cond_2
    invoke-virtual {v6, v2, v5}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 252
    :cond_3
    invoke-virtual {p1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcn/mhook/ai/McpSetting;->findServer(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 253
    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 256
    :cond_4
    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 257
    :cond_5
    invoke-virtual {p1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v2, v1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    :cond_6
    invoke-virtual {v0, p1}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z

    .line 261
    :cond_7
    :goto_0
    invoke-static {p0, v0}, Lcn/mhook/ai/McpSetting;->saveServers(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;)V

    .line 262
    invoke-static {}, Lcn/mhook/ai/McpManager;->resetClients()V

    .line 263
    invoke-direct {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->refresh()V

    if-eqz p2, :cond_8

    .line 264
    const-string/jumbo p1, "\u5df2\u4fdd\u5b58"

    goto :goto_1

    :cond_8
    new-instance p2, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u5df2\u6dfb\u52a0 "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private labelOf(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;
    .locals 2

    .line 116
    const-string v0, "label"

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 117
    const-string v1, "name"

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz v0, :cond_1

    .line 118
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    return-object v0

    :cond_1
    :goto_0
    if-nez p1, :cond_2

    const-string p1, ""

    :cond_2
    return-object p1
.end method

.method private probeAll()V
    .locals 3

    .line 335
    const-string/jumbo v0, "\u63a2\u6d4b\u4e2d\u2026"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    .line 336
    invoke-static {p0}, Lcn/mhook/ai/McpSetting;->getServers(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    .line 337
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/mhook/activity/ai/McpSettingActivity$14;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/ai/McpSettingActivity$14;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 351
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private promptField(ILcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 2

    .line 182
    const-string v0, ""

    if-eqz p1, :cond_4

    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    return-void

    :cond_0
    if-nez p3, :cond_1

    goto :goto_0

    .line 220
    :cond_1
    const-string/jumbo p1, "token"

    invoke-virtual {p3, p1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    new-instance p1, Lcn/mhook/activity/ai/McpSettingActivity$10;

    invoke-direct {p1, p0, p2, p3}, Lcn/mhook/activity/ai/McpSettingActivity$10;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V

    .line 219
    const-string p2, "Token\uff08\u53ef\u7559\u7a7a\uff09"

    const-string p3, "Bearer \u4ee4\u724c"

    invoke-direct {p0, p2, p3, v0, p1}, Lcn/mhook/activity/ai/McpSettingActivity;->showInput(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;)V

    return-void

    :cond_2
    if-nez p3, :cond_3

    goto :goto_1

    .line 204
    :cond_3
    const-string/jumbo p1, "url"

    invoke-virtual {p3, p1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    new-instance p1, Lcn/mhook/activity/ai/McpSettingActivity$9;

    invoke-direct {p1, p0, p2, p3}, Lcn/mhook/activity/ai/McpSettingActivity$9;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V

    .line 203
    const-string/jumbo p2, "\u670d\u52a1\u5668\u5730\u5740"

    const-string/jumbo p3, "\u5982 http://127.0.0.1:8000/mcp"

    invoke-direct {p0, p2, p3, v0, p1}, Lcn/mhook/activity/ai/McpSettingActivity;->showInput(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;)V

    return-void

    :cond_4
    if-nez p3, :cond_5

    goto :goto_2

    .line 185
    :cond_5
    const-string p1, "name"

    invoke-virtual {p3, p1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    new-instance p1, Lcn/mhook/activity/ai/McpSettingActivity$8;

    invoke-direct {p1, p0, p2, p3}, Lcn/mhook/activity/ai/McpSettingActivity$8;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V

    .line 184
    const-string/jumbo p2, "\u670d\u52a1\u5668\u540d\u79f0"

    const-string/jumbo p3, "\u5b57\u6bcd/\u6570\u5b57/\u4e0b\u5212\u7ebf\uff0c\u7528\u4e8e\u5de5\u5177\u524d\u7f00"

    invoke-direct {p0, p2, p3, v0, p1}, Lcn/mhook/activity/ai/McpSettingActivity;->showInput(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;)V

    return-void
.end method

.method private refresh()V
    .locals 4

    .line 48
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity;->serverList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 49
    iget-object v0, p0, Lcn/mhook/activity/ai/McpSettingActivity;->opList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 50
    invoke-static {p0}, Lcn/mhook/ai/McpSetting;->getServers(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    .line 51
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 52
    check-cast v2, Lcom/alibaba/fastjson/JSONObject;

    .line 53
    iget-object v3, p0, Lcn/mhook/activity/ai/McpSettingActivity;->serverList:Landroid/widget/LinearLayout;

    invoke-direct {p0, v0, v2}, Lcn/mhook/activity/ai/McpSettingActivity;->buildServerRow(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 55
    :cond_0
    invoke-direct {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->buildOpItems()V

    return-void
.end method

.method private showInput(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;)V
    .locals 3

    .line 355
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 356
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 357
    invoke-virtual {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v1, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 358
    invoke-virtual {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget v1, Lcn/mhook/mhook/R$color;->md_text_primary:I

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextColor(I)V

    if-nez p3, :cond_0

    .line 359
    const-string p3, ""

    :cond_0
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 360
    sget p2, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setBackgroundResource(I)V

    .line 361
    invoke-virtual {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    float-to-int p2, p2

    mul-int/lit8 p3, p2, 0x10

    mul-int/lit8 v1, p2, 0xc

    .line 362
    invoke-virtual {v0, p3, v1, p3, v1}, Landroid/widget/EditText;->setPadding(IIII)V

    if-eqz p1, :cond_1

    .line 363
    const-string p3, "Token"

    invoke-virtual {p1, p3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-eqz p3, :cond_1

    const/16 p3, 0x81

    .line 364
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setInputType(I)V

    .line 366
    :cond_1
    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    mul-int/lit8 v1, p2, 0x14

    mul-int/lit8 p2, p2, 0x8

    const/4 v2, 0x0

    .line 367
    invoke-virtual {p3, v1, p2, v1, v2}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 368
    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 369
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-direct {p2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 370
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 371
    invoke-virtual {p1, p3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    .line 372
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lcn/mhook/activity/ai/McpSettingActivity$15;

    invoke-direct {p2, p0, p4, v0}, Lcn/mhook/activity/ai/McpSettingActivity$15;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcn/mhook/activity/ai/McpSettingActivity$InputCallback;Landroid/widget/EditText;)V

    .line 373
    const-string/jumbo p3, "\u786e\u5b9a"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 379
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private showServerMenu(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 4

    .line 149
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-direct {p0, p2}, Lcn/mhook/activity/ai/McpSettingActivity;->labelOf(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string/jumbo v3, "\u7f16\u8f91"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string/jumbo v3, "\u6d4b\u8bd5\u8fde\u63a5"

    aput-object v3, v1, v2

    const/4 v2, 0x2

    const-string/jumbo v3, "\u5220\u9664"

    aput-object v3, v1, v2

    new-instance v2, Lcn/mhook/activity/ai/McpSettingActivity$7;

    invoke-direct {v2, p0, p1, p2}, Lcn/mhook/activity/ai/McpSettingActivity$7;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V

    .line 151
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 164
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private testServer(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 3

    .line 301
    const-string p1, "name"

    invoke-virtual {p2, p1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 302
    const-string/jumbo v0, "url"

    invoke-virtual {p2, v0}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 303
    const-string/jumbo v1, "token"

    invoke-virtual {p2, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 304
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u6b63\u5728\u6d4b\u8bd5 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    .line 305
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/mhook/activity/ai/McpSettingActivity$13;

    invoke-direct {v2, p0, p1, v0, p2}, Lcn/mhook/activity/ai/McpSettingActivity$13;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 320
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private toggleEnable(Lcom/alibaba/fastjson/JSONArray;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 3

    .line 122
    const-string v0, "enable"

    invoke-virtual {p2, v0}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v2, v1, 0x1

    .line 123
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p2, v0, v2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    invoke-static {p0, p1}, Lcn/mhook/ai/McpSetting;->saveServers(Landroid/content/Context;Lcom/alibaba/fastjson/JSONArray;)V

    .line 125
    invoke-static {}, Lcn/mhook/ai/McpManager;->resetClients()V

    .line 126
    invoke-direct {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->refresh()V

    .line 127
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    if-nez v1, :cond_0

    const-string/jumbo v0, "\u5df2\u542f\u7528 "

    goto :goto_0

    :cond_0
    const-string/jumbo v0, "\u5df2\u7981\u7528 "

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-direct {p0, p2}, Lcn/mhook/activity/ai/McpSettingActivity;->labelOf(Lcom/alibaba/fastjson/JSONObject;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 34
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 35
    sget p1, Lcn/mhook/mhook/R$layout;->activity_mcp_setting:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/McpSettingActivity;->setContentView(I)V

    .line 36
    sget p1, Lcn/mhook/mhook/R$id;->server_list:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/McpSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity;->serverList:Landroid/widget/LinearLayout;

    .line 37
    sget p1, Lcn/mhook/mhook/R$id;->op_list:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/McpSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcn/mhook/activity/ai/McpSettingActivity;->opList:Landroid/widget/LinearLayout;

    .line 38
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/McpSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/McpSettingActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/McpSettingActivity$1;-><init>(Lcn/mhook/activity/ai/McpSettingActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 44
    invoke-direct {p0}, Lcn/mhook/activity/ai/McpSettingActivity;->refresh()V

    return-void
.end method
