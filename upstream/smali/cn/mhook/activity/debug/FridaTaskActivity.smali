.class public Lcn/mhook/activity/debug/FridaTaskActivity;
.super Landroid/app/Activity;
.source "FridaTaskActivity.java"


# static fields
.field private static final MAX_SCRIPT_BYTES:J = 0x200000L

.field private static final REQ_SCRIPT_FILE:I = 0x245e


# instance fields
.field private appName:Ljava/lang/String;

.field private busy:Z

.field private cbArgs:Landroid/widget/CheckBox;

.field private cbBypass:Landroid/widget/CheckBox;

.field private cbOverride:Landroid/widget/CheckBox;

.field private cbOverrideArgs:Landroid/widget/CheckBox;

.field private cbRet:Landroid/widget/CheckBox;

.field private cbStack:Landroid/widget/CheckBox;

.field private etArgIndex:Landroid/widget/EditText;

.field private etArgValue:Landroid/widget/EditText;

.field private etClass:Landroid/widget/EditText;

.field private etCondition:Landroid/widget/EditText;

.field private etMethod:Landroid/widget/EditText;

.field private etOverride:Landroid/widget/EditText;

.field private etScript:Landroid/widget/EditText;

.field private index:Lcn/mhook/debug/ApkClassIndex;

.field private final main:Landroid/os/Handler;

.field private pkg:Ljava/lang/String;

.field private scrollLog:Landroid/widget/ScrollView;

.field private scrollOut:Landroid/widget/ScrollView;

.field private tvOut:Landroid/widget/TextView;

.field private tvTarget:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgetcbArgs(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbArgs:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcbBypass(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbBypass:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcbOverride(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbOverride:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcbOverrideArgs(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbOverrideArgs:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcbRet(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbRet:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcbStack(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/CheckBox;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbStack:Landroid/widget/CheckBox;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetArgIndex(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etArgIndex:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetArgValue(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etArgValue:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetClass(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etClass:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetCondition(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etCondition:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetMethod(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etMethod:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetOverride(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etOverride:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetScript(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etScript:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaTaskActivity;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->pkg:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrollLog(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->scrollLog:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscrollOut(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->scrollOut:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvOut(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->tvOut:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbusy(Lcn/mhook/activity/debug/FridaTaskActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->busy:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoInject(Lcn/mhook/activity/debug/FridaTaskActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->doInject()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgenScript(Lcn/mhook/activity/debug/FridaTaskActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->genScript()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mindex(Lcn/mhook/activity/debug/FridaTaskActivity;)Lcn/mhook/debug/ApkClassIndex;
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->index()Lcn/mhook/debug/ApkClassIndex;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mlistMethods(Lcn/mhook/activity/debug/FridaTaskActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->listMethods()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogger(Lcn/mhook/activity/debug/FridaTaskActivity;)Lcn/mhook/debug/FridaServerManager$Progress;
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->logger()Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpasteIntoScript(Lcn/mhook/activity/debug/FridaTaskActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->pasteIntoScript()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpickScriptFile(Lcn/mhook/activity/debug/FridaTaskActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->pickScriptFile()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreadOut(Lcn/mhook/activity/debug/FridaTaskActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->readOut()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrunTask(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/debug/FridaTaskActivity;->runTask(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msearchClasses(Lcn/mhook/activity/debug/FridaTaskActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->searchClasses()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowListDialog(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;Ljava/util/List;Landroid/widget/EditText;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcn/mhook/activity/debug/FridaTaskActivity;->showListDialog(Ljava/lang/String;Ljava/util/List;Landroid/widget/EditText;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->main:Landroid/os/Handler;

    .line 41
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->pkg:Ljava/lang/String;

    .line 42
    iput-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->appName:Ljava/lang/String;

    return-void
.end method

.method private appendLog(Ljava/lang/String;)V
    .locals 2

    .line 527
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->main:Landroid/os/Handler;

    new-instance v1, Lcn/mhook/activity/debug/FridaTaskActivity$20;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity$20;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private bindScriptTools()V
    .locals 3

    .line 258
    sget v0, Lcn/mhook/mhook/R$id;->tv_script_len:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 259
    sget v1, Lcn/mhook/mhook/R$id;->btn_import_script:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaTaskActivity$12;

    invoke-direct {v2, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$12;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 265
    sget v1, Lcn/mhook/mhook/R$id;->btn_paste_script:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaTaskActivity$13;

    invoke-direct {v2, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$13;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    sget v1, Lcn/mhook/mhook/R$id;->btn_clear_script:I

    invoke-virtual {p0, v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaTaskActivity$14;

    invoke-direct {v2, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$14;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 277
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etScript:Landroid/widget/EditText;

    new-instance v2, Lcn/mhook/activity/debug/FridaTaskActivity$15;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/debug/FridaTaskActivity$15;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;Landroid/widget/TextView;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    if-eqz v0, :cond_0

    .line 294
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etScript:Landroid/widget/EditText;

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

    .line 464
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->pkg:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 465
    const-string/jumbo v0, "\u65e0\u76ee\u6807\u5e94\u7528"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 468
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 469
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 470
    const-string/jumbo v0, "\u811a\u672c\u4e3a\u7a7a\uff0c\u5148\u70b9\u300c\u751f\u6210\u811a\u672c\u300d"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 473
    :cond_1
    new-instance v1, Lcn/mhook/activity/debug/FridaTaskActivity$17;

    invoke-direct {v1, p0, v0}, Lcn/mhook/activity/debug/FridaTaskActivity$17;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    const-string/jumbo v0, "\u6ce8\u5165\u5e76\u8fd0\u884c"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->runTask(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private genScript()V
    .locals 2

    .line 442
    new-instance v0, Lcn/mhook/debug/HookScriptBuilder$Task;

    invoke-direct {v0}, Lcn/mhook/debug/HookScriptBuilder$Task;-><init>()V

    .line 443
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etClass:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->className:Ljava/lang/String;

    .line 444
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etMethod:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->methodName:Ljava/lang/String;

    .line 445
    iget-object v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->className:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->methodName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 449
    :cond_0
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbArgs:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    iput-boolean v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->printArgs:Z

    .line 450
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbRet:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    iput-boolean v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->printReturn:Z

    .line 451
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbStack:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    iput-boolean v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->printStack:Z

    .line 452
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbOverride:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    iput-boolean v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideReturn:Z

    .line 453
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etOverride:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideExpr:Ljava/lang/String;

    .line 454
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etCondition:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->conditionExpr:Ljava/lang/String;

    .line 455
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbOverrideArgs:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    iput-boolean v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->overrideArgs:Z

    .line 456
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etArgIndex:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->argIndex:Ljava/lang/String;

    .line 457
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etArgValue:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->argValue:Ljava/lang/String;

    .line 458
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbBypass:Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v1

    iput-boolean v1, v0, Lcn/mhook/debug/HookScriptBuilder$Task;->bypassDebug:Z

    .line 459
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etScript:Landroid/widget/EditText;

    invoke-static {v0}, Lcn/mhook/debug/HookScriptBuilder;->build(Lcn/mhook/debug/HookScriptBuilder$Task;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 460
    const-string/jumbo v0, "\u5df2\u751f\u6210\u811a\u672c\uff08\u53ef\u7f16\u8f91\u540e\u6ce8\u5165\uff09"

    invoke-direct {p0, v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->appendLog(Ljava/lang/String;)V

    return-void

    .line 446
    :cond_1
    :goto_0
    const-string/jumbo v0, "\u8bf7\u5148\u586b\u5199\u7c7b\u540d\u548c\u65b9\u6cd5\u540d"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private index()Lcn/mhook/debug/ApkClassIndex;
    .locals 9

    const-string v0, "APK: "

    const-string v1, "cp \""

    const-string/jumbo v2, "target_"

    .line 157
    iget-object v3, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->index:Lcn/mhook/debug/ApkClassIndex;

    if-nez v3, :cond_3

    .line 159
    :try_start_0
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    iget-object v4, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->pkg:Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    .line 160
    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 162
    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->getFilesDir()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->pkg:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, ".apk"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v5, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 163
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v2

    const-wide/16 v5, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v7

    cmp-long v2, v7, v5

    if-nez v2, :cond_1

    .line 164
    :cond_0
    const-string/jumbo v2, "\u590d\u5236\u76ee\u6807 APK\uff08\u9700 root\uff09..."

    invoke-direct {p0, v2}, Lcn/mhook/activity/debug/FridaTaskActivity;->appendLog(Ljava/lang/String;)V

    .line 165
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\" && chmod 644 \""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 166
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 165
    invoke-static {v1}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 168
    :cond_1
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v1

    cmp-long v1, v1, v5

    if-lez v1, :cond_2

    .line 169
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v2

    const/16 v0, 0x14

    shr-long/2addr v2, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " MB"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->appendLog(Ljava/lang/String;)V

    .line 170
    new-instance v0, Lcn/mhook/debug/ApkClassIndex;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcn/mhook/debug/ApkClassIndex;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->index:Lcn/mhook/debug/ApkClassIndex;

    goto :goto_0

    .line 172
    :cond_2
    new-instance v0, Lcn/mhook/debug/ApkClassIndex;

    invoke-direct {v0, v3}, Lcn/mhook/debug/ApkClassIndex;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->index:Lcn/mhook/debug/ApkClassIndex;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 175
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u65e0\u6cd5\u83b7\u53d6\u76ee\u6807 APK\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->appendLog(Ljava/lang/String;)V

    .line 178
    :cond_3
    :goto_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->index:Lcn/mhook/debug/ApkClassIndex;

    return-object v0
.end method

.method private static isScriptName(Ljava/lang/String;)Z
    .locals 1

    .line 427
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 428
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

    .line 429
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

.method private listMethods()V
    .locals 2

    .line 208
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etClass:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 209
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 210
    const-string/jumbo v0, "\u8bf7\u5148\u586b\u7c7b\u540d\uff08\u6216\u5148\u641c\u7d22\u7c7b\uff09"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 213
    :cond_0
    new-instance v1, Lcn/mhook/activity/debug/FridaTaskActivity$10;

    invoke-direct {v1, p0, v0}, Lcn/mhook/activity/debug/FridaTaskActivity$10;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    const-string/jumbo v0, "\u5217\u65b9\u6cd5"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->runTask(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadScriptFromUri(Landroid/net/Uri;)V
    .locals 11

    const-string/jumbo v0, "\u4e0d\u662f\u811a\u672c\u6587\u4ef6\uff1a"

    const-string/jumbo v1, "\u6587\u4ef6\u8fc7\u5927\uff1a"

    .line 370
    :try_start_0
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->getContentResolver()Landroid/content/ContentResolver;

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

    .line 373
    :try_start_1
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 374
    const-string v6, "_display_name"

    invoke-interface {p1, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 375
    const-string v7, "_size"

    invoke-interface {p1, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    if-ltz v6, :cond_0

    .line 377
    invoke-interface {p1, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    :cond_0
    if-ltz v7, :cond_1

    .line 379
    invoke-interface {p1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v6

    if-nez v6, :cond_1

    .line 380
    invoke-interface {p1, v7}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 384
    :cond_1
    :try_start_2
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    .line 385
    throw v0

    :cond_2
    :goto_0
    if-eqz v2, :cond_3

    .line 387
    invoke-static {v2}, Lcn/mhook/activity/debug/FridaTaskActivity;->isScriptName(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 388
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

    .line 392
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

    .line 395
    :cond_4
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 396
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/high16 v1, 0x10000

    .line 397
    new-array v1, v1, [B

    const-wide/16 v2, 0x0

    .line 400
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

    .line 403
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 404
    const-string/jumbo p1, "\u6587\u4ef6\u8fc7\u5927\uff08\u4e0a\u9650 2048 KB\uff09"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 407
    :cond_5
    invoke-virtual {v0, v1, v8, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 409
    :cond_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 410
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 411
    array-length v0, p1

    :goto_2
    if-ge v8, v0, :cond_8

    aget-byte v1, p1, v8

    if-nez v1, :cond_7

    .line 413
    const-string/jumbo p1, "\u4e0d\u662f\u6587\u672c\u811a\u672c\uff08\u4e8c\u8fdb\u5236\u6587\u4ef6\uff09"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_7
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 417
    :cond_8
    new-instance v0, Ljava/lang/String;

    const-string v1, "UTF-8"

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    .line 418
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 419
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 420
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

    .line 422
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

    .line 433
    new-instance v0, Lcn/mhook/activity/debug/FridaTaskActivity$16;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$16;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    return-object v0
.end method

.method private pasteIntoScript()V
    .locals 5

    .line 301
    :try_start_0
    const-string v0, "clipboard"

    .line 302
    invoke-virtual {p0, v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 303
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

    .line 307
    :cond_0
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 308
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    .line 309
    :goto_0
    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 310
    invoke-virtual {v0, v3}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v4

    invoke-virtual {v4, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 312
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 315
    :cond_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 316
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 317
    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 320
    :cond_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    int-to-long v1, v1

    const-wide/32 v3, 0x200000

    cmp-long v1, v1, v3

    if-lez v1, :cond_4

    .line 321
    const-string/jumbo v0, "\u526a\u8d34\u677f\u5185\u5bb9\u8fc7\u5927\uff08\u4e0a\u9650 2048 KB\uff09"

    invoke-static {p0, v0}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 324
    :cond_4
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 325
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etScript:Landroid/widget/EditText;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setSelection(I)V

    .line 326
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

    .line 304
    :cond_5
    :goto_1
    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 328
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

    .line 338
    const-string v0, "android.intent.category.OPENABLE"

    const/16 v1, 0x245e

    :try_start_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 339
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 340
    const-string v3, "*/*"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 341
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

    .line 344
    invoke-virtual {p0, v2, v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 347
    :catchall_0
    :try_start_1
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.GET_CONTENT"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 348
    invoke-virtual {v2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 349
    const-string/jumbo v0, "text/*"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 350
    invoke-virtual {p0, v2, v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    .line 352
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

    .line 487
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/debug/FridaTaskActivity$18;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$18;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 502
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private runTask(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 2

    .line 506
    iget-boolean v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->busy:Z

    if-eqz v0, :cond_0

    .line 507
    const-string/jumbo p1, "\u6b63\u5728\u6267\u884c\uff0c\u8bf7\u7a0d\u5019"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 510
    iput-boolean v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->busy:Z

    .line 511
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

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->appendLog(Ljava/lang/String;)V

    .line 512
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Lcn/mhook/activity/debug/FridaTaskActivity$19;

    invoke-direct {v0, p0, p2}, Lcn/mhook/activity/debug/FridaTaskActivity$19;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/Runnable;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 523
    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private searchClasses()V
    .locals 2

    .line 182
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etClass:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 183
    new-instance v1, Lcn/mhook/activity/debug/FridaTaskActivity$9;

    invoke-direct {v1, p0, v0}, Lcn/mhook/activity/debug/FridaTaskActivity$9;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    const-string/jumbo v0, "\u641c\u7d22\u7c7b"

    invoke-direct {p0, v0, v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->runTask(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showListDialog(Ljava/lang/String;Ljava/util/List;Landroid/widget/EditText;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/widget/EditText;",
            ")V"
        }
    .end annotation

    if-eqz p2, :cond_1

    .line 238
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 242
    :cond_0
    new-instance v0, Landroid/widget/ArrayAdapter;

    const v1, 0x1090003

    invoke-direct {v0, p0, v1, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    .line 244
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 245
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lcn/mhook/activity/debug/FridaTaskActivity$11;

    invoke-direct {v1, p0, p3, p2}, Lcn/mhook/activity/debug/FridaTaskActivity$11;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;Landroid/widget/EditText;Ljava/util/List;)V

    .line 246
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string/jumbo p2, "\u53d6\u6d88"

    const/4 p3, 0x0

    .line 252
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 253
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 239
    :cond_1
    :goto_0
    const-string/jumbo p1, "\u65e0\u7ed3\u679c"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 359
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x245e

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    if-eqz p3, :cond_0

    .line 360
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 361
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->loadScriptFromUri(Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 46
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 47
    sget p1, Lcn/mhook/mhook/R$layout;->activity_frida_task:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->setContentView(I)V

    .line 49
    sget p1, Lcn/mhook/mhook/R$id;->tv_target:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->tvTarget:Landroid/widget/TextView;

    .line 50
    sget p1, Lcn/mhook/mhook/R$id;->tv_out:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->tvOut:Landroid/widget/TextView;

    .line 51
    sget p1, Lcn/mhook/mhook/R$id;->et_class:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etClass:Landroid/widget/EditText;

    .line 52
    sget p1, Lcn/mhook/mhook/R$id;->et_method:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etMethod:Landroid/widget/EditText;

    .line 53
    sget p1, Lcn/mhook/mhook/R$id;->et_override:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etOverride:Landroid/widget/EditText;

    .line 54
    sget p1, Lcn/mhook/mhook/R$id;->et_script:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etScript:Landroid/widget/EditText;

    .line 55
    sget p1, Lcn/mhook/mhook/R$id;->et_condition:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etCondition:Landroid/widget/EditText;

    .line 56
    sget p1, Lcn/mhook/mhook/R$id;->et_arg_index:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etArgIndex:Landroid/widget/EditText;

    .line 57
    sget p1, Lcn/mhook/mhook/R$id;->et_arg_value:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->etArgValue:Landroid/widget/EditText;

    .line 58
    sget p1, Lcn/mhook/mhook/R$id;->cb_args:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbArgs:Landroid/widget/CheckBox;

    .line 59
    sget p1, Lcn/mhook/mhook/R$id;->cb_ret:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbRet:Landroid/widget/CheckBox;

    .line 60
    sget p1, Lcn/mhook/mhook/R$id;->cb_stack:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbStack:Landroid/widget/CheckBox;

    .line 61
    sget p1, Lcn/mhook/mhook/R$id;->cb_override:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbOverride:Landroid/widget/CheckBox;

    .line 62
    sget p1, Lcn/mhook/mhook/R$id;->cb_bypass:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbBypass:Landroid/widget/CheckBox;

    .line 63
    sget p1, Lcn/mhook/mhook/R$id;->cb_override_args:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->cbOverrideArgs:Landroid/widget/CheckBox;

    .line 64
    sget p1, Lcn/mhook/mhook/R$id;->scroll_log:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->scrollLog:Landroid/widget/ScrollView;

    .line 65
    sget p1, Lcn/mhook/mhook/R$id;->scroll_out:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->scrollOut:Landroid/widget/ScrollView;

    .line 66
    invoke-direct {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->bindScriptTools()V

    .line 68
    invoke-virtual {p0}, Lcn/mhook/activity/debug/FridaTaskActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 69
    const-string v0, "pkg"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->pkg:Ljava/lang/String;

    .line 70
    const-string v0, "name"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->appName:Ljava/lang/String;

    .line 71
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->pkg:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 72
    const-string v0, ""

    iput-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->pkg:Ljava/lang/String;

    .line 74
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->tvTarget:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->appName:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "  \u00b7  "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->pkg:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity;->pkg:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaTaskActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$1;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    sget p1, Lcn/mhook/mhook/R$id;->btn_gen:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaTaskActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$2;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    sget p1, Lcn/mhook/mhook/R$id;->btn_save_bp:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaTaskActivity$3;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$3;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    sget p1, Lcn/mhook/mhook/R$id;->btn_inject:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaTaskActivity$4;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$4;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    sget p1, Lcn/mhook/mhook/R$id;->btn_uninject:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaTaskActivity$5;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$5;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    sget p1, Lcn/mhook/mhook/R$id;->btn_readout:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaTaskActivity$6;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$6;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    sget p1, Lcn/mhook/mhook/R$id;->btn_search_class:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaTaskActivity$7;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$7;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    sget p1, Lcn/mhook/mhook/R$id;->btn_list_method:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/debug/FridaTaskActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/debug/FridaTaskActivity$8;

    invoke-direct {v0, p0}, Lcn/mhook/activity/debug/FridaTaskActivity$8;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
