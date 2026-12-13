.class Lcn/mhook/activity/xp/XpModuleAiActivity$10;
.super Ljava/lang/Object;
.source "XpModuleAiActivity.java"

# interfaces
.implements Lcn/mhook/ai/AiSession$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/xp/XpModuleAiActivity;->runAi(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V
    .locals 0

    .line 339
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDelta(Ljava/lang/String;)V
    .locals 1

    .line 342
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgetoutputView(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 343
    iget-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mscrollBottom(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    return-void
.end method

.method public onDone(Ljava/lang/String;)V
    .locals 8

    .line 359
    const-string v0, " \u4e2a\u5e94\u7528 / "

    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fputrunning(Lcn/mhook/activity/xp/XpModuleAiActivity;Z)V

    if-eqz p1, :cond_4

    .line 360
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 366
    :cond_0
    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    const-string v3, "\n[\u6b65\u9aa4 2/2] \u89e3\u6790 AI \u7ed3\u679c\u2026"

    invoke-static {v1, v3}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 368
    :try_start_0
    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {p1}, Lcn/mhook/ai/ResultParser;->parseHookApps(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-static {v1, p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fputparsedList(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/util/List;)V

    .line 369
    iget-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgetparsedList(Lcn/mhook/activity/xp/XpModuleAiActivity;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    .line 371
    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgetparsedList(Lcn/mhook/activity/xp/XpModuleAiActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "hooks"

    if-eqz v3, :cond_2

    :try_start_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/alibaba/fastjson/JSONObject;

    .line 372
    invoke-virtual {v3, v4}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 373
    invoke-virtual {v3}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_0

    .line 375
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "\u2713 \u89e3\u6790\u6210\u529f\uff1a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " \u6761 hook\uff1a\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 376
    iget-object v3, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v3}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgetparsedList(Lcn/mhook/activity/xp/XpModuleAiActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/alibaba/fastjson/JSONObject;

    .line 377
    const-string v6, "  \u2022 "

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "appPkg"

    invoke-virtual {v5, v7}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string/jumbo v7, "\uff08"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 378
    invoke-virtual {v5, v4}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v5

    invoke-virtual {v5}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v5

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u6761\uff09\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 380
    :cond_3
    iget-object v3, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 381
    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    sget v3, Lcn/mhook/mhook/R$id;->xpai_import_btn:I

    invoke-virtual {v1, v3}, Lcn/mhook/activity/xp/XpModuleAiActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 382
    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    const-string/jumbo v3, "\u89e3\u6790\u6210\u529f\uff0c\u53ef\u70b9\u51fb\u300c\u5bfc\u5165\u300d\u3002"

    invoke-static {v1, v3}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 383
    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u89e3\u6790\u6210\u529f\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " \u6761 hook"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 385
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2717 \u89e3\u6790\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 386
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u89e3\u6790\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 387
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 361
    :cond_4
    :goto_2
    iget-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    const-string/jumbo v0, "\u2717 AI \u672a\u8fd4\u56de\u5185\u5bb9\uff08\u53ef\u80fd\u5df2\u505c\u6b62\u6216\u8d85\u9650\uff09"

    invoke-static {p1, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 362
    iget-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    const-string v0, "AI \u672a\u8fd4\u56de\u5185\u5bb9"

    invoke-static {p1, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 363
    iget-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {p1, v0}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 4

    .line 393
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fputrunning(Lcn/mhook/activity/xp/XpModuleAiActivity;Z)V

    .line 394
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2717 AI \u8bf7\u6c42\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 395
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AI \u8bf7\u6c42\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 396
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public onReasoning(Ljava/lang/String;)V
    .locals 1

    .line 348
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgetoutputView(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 349
    iget-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mscrollBottom(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    return-void
.end method

.method public onToolEvent(Ljava/lang/String;)V
    .locals 3

    .line 354
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$10;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n\u2014 \u5de5\u5177\u8c03\u7528\uff1a\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    return-void
.end method
