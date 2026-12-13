.class public Lcn/mhook/activity/ai/AiSettingActivity;
.super Landroid/app/Activity;
.source "AiSettingActivity.java"


# instance fields
.field private etApiKey:Landroid/widget/EditText;

.field private etBaseUrl:Landroid/widget/EditText;

.field private etCustomPrompt:Landroid/widget/EditText;

.field private etMaxSteps:Landroid/widget/EditText;

.field private etMaxTokens:Landroid/widget/EditText;

.field private etModel:Landroid/widget/EditText;

.field private keyVisible:Z

.field private testResult:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetetApiKey(Lcn/mhook/activity/ai/AiSettingActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etApiKey:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetkeyVisible(Lcn/mhook/activity/ai/AiSettingActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/activity/ai/AiSettingActivity;->keyVisible:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputkeyVisible(Lcn/mhook/activity/ai/AiSettingActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->keyVisible:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$msaveSettings(Lcn/mhook/activity/ai/AiSettingActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/AiSettingActivity;->saveSettings()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowResult(Lcn/mhook/activity/ai/AiSettingActivity;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/ai/AiSettingActivity;->showResult(Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtestConnection(Lcn/mhook/activity/ai/AiSettingActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/ai/AiSettingActivity;->testConnection()V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 17
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lcn/mhook/activity/ai/AiSettingActivity;->keyVisible:Z

    return-void
.end method

.method private saveSettings()V
    .locals 1

    .line 90
    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etBaseUrl:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/ai/AiSetting;->setBaseUrl(Landroid/content/Context;Ljava/lang/String;)V

    .line 91
    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etApiKey:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/ai/AiSetting;->setApiKey(Landroid/content/Context;Ljava/lang/String;)V

    .line 92
    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etModel:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/ai/AiSetting;->setModel(Landroid/content/Context;Ljava/lang/String;)V

    .line 94
    :try_start_0
    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etMaxTokens:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {p0, v0}, Lcn/mhook/ai/AiSetting;->setMaxTokens(Landroid/content/Context;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    :catchall_0
    :try_start_1
    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etMaxSteps:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {p0, v0}, Lcn/mhook/ai/AiSetting;->setMaxSteps(Landroid/content/Context;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 101
    :catchall_1
    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etCustomPrompt:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcn/mhook/ai/AiSetting;->setCustomPrompt(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private showResult(Ljava/lang/String;Z)V
    .locals 2

    .line 140
    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity;->testResult:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 141
    iget-object v0, p0, Lcn/mhook/activity/ai/AiSettingActivity;->testResult:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 142
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->testResult:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcn/mhook/activity/ai/AiSettingActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz p2, :cond_0

    .line 143
    sget p2, Lcn/mhook/mhook/R$color;->md_success:I

    goto :goto_0

    :cond_0
    sget p2, Lcn/mhook/mhook/R$color;->md_danger:I

    .line 142
    :goto_0
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private testConnection()V
    .locals 3

    .line 105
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

    .line 109
    :cond_0
    const-string/jumbo v0, "\u6b63\u5728\u6d4b\u8bd5\u8fde\u63a5..."

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/ai/AiSettingActivity;->showResult(Ljava/lang/String;Z)V

    .line 110
    new-instance v0, Lcn/mhook/activity/ai/AiSettingActivity$7;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/AiSettingActivity$7;-><init>(Lcn/mhook/activity/ai/AiSettingActivity;)V

    const-string/jumbo v1, "\u4f60\u662f\u8fde\u901a\u6027\u6d4b\u8bd5\u52a9\u624b\uff0c\u53ea\u56de\u590d OK \u5373\u53ef\uff0c\u4e0d\u8981\u8f93\u51fa\u5176\u4ed6\u5185\u5bb9\u3002"

    const-string/jumbo v2, "\u6d4b\u8bd5\u8fde\u63a5\uff0c\u8bf7\u56de\u590d OK\u3002"

    invoke-static {p0, v1, v2, v0}, Lcn/mhook/ai/AiClient;->stream(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/mhook/ai/AiClient$Listener;)V

    return-void

    .line 106
    :cond_1
    :goto_0
    const-string/jumbo v0, "\u8bf7\u5148\u586b\u5199 API \u5730\u5740 / Key / \u6a21\u578b"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/ai/AiSettingActivity;->showResult(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 25
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 26
    sget p1, Lcn/mhook/mhook/R$layout;->activity_ai_setting:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->setContentView(I)V

    .line 28
    sget p1, Lcn/mhook/mhook/R$id;->et_base_url:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etBaseUrl:Landroid/widget/EditText;

    .line 29
    sget p1, Lcn/mhook/mhook/R$id;->et_api_key:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etApiKey:Landroid/widget/EditText;

    .line 30
    sget p1, Lcn/mhook/mhook/R$id;->et_model:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etModel:Landroid/widget/EditText;

    .line 31
    sget p1, Lcn/mhook/mhook/R$id;->et_max_tokens:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etMaxTokens:Landroid/widget/EditText;

    .line 32
    sget p1, Lcn/mhook/mhook/R$id;->et_max_steps:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etMaxSteps:Landroid/widget/EditText;

    .line 33
    sget p1, Lcn/mhook/mhook/R$id;->et_custom_prompt:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etCustomPrompt:Landroid/widget/EditText;

    .line 34
    sget p1, Lcn/mhook/mhook/R$id;->test_result:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->testResult:Landroid/widget/TextView;

    .line 36
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etBaseUrl:Landroid/widget/EditText;

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->baseUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 37
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etApiKey:Landroid/widget/EditText;

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->apiKey(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 38
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etModel:Landroid/widget/EditText;

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->model(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 39
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etMaxTokens:Landroid/widget/EditText;

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->maxTokens(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 40
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etMaxSteps:Landroid/widget/EditText;

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->maxSteps(Landroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 41
    iget-object p1, p0, Lcn/mhook/activity/ai/AiSettingActivity;->etCustomPrompt:Landroid/widget/EditText;

    invoke-static {p0}, Lcn/mhook/ai/AiSetting;->customPrompt(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 43
    sget p1, Lcn/mhook/mhook/R$id;->btn_skill_manage:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/AiSettingActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/AiSettingActivity$1;-><init>(Lcn/mhook/activity/ai/AiSettingActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 50
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/AiSettingActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/AiSettingActivity$2;-><init>(Lcn/mhook/activity/ai/AiSettingActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 56
    sget p1, Lcn/mhook/mhook/R$id;->btn_eye:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/AiSettingActivity$3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/AiSettingActivity$3;-><init>(Lcn/mhook/activity/ai/AiSettingActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 66
    sget p1, Lcn/mhook/mhook/R$id;->btn_test:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/AiSettingActivity$4;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/AiSettingActivity$4;-><init>(Lcn/mhook/activity/ai/AiSettingActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    sget p1, Lcn/mhook/mhook/R$id;->btn_cancel:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/AiSettingActivity$5;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/AiSettingActivity$5;-><init>(Lcn/mhook/activity/ai/AiSettingActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    sget p1, Lcn/mhook/mhook/R$id;->btn_save:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/ai/AiSettingActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/ai/AiSettingActivity$6;

    invoke-direct {v0, p0}, Lcn/mhook/activity/ai/AiSettingActivity$6;-><init>(Lcn/mhook/activity/ai/AiSettingActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
