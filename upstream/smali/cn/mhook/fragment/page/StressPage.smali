.class public Lcn/mhook/fragment/page/StressPage;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# static fields
.field private static final TERMS_HTML:Ljava/lang/String; = "1. \u4f60\u5c06\u5411\u586b\u5199\u7684\u76ee\u6807\u5730\u5740\u53d1\u8d77<b><font color=\'#C62828\'>\u9ad8\u5e76\u53d1\u8bf7\u6c42</font></b>\u3002\u8fd9\u4f1a\u5360\u7528\u76ee\u6807\u670d\u52a1\u5668\u7684\u5e26\u5bbd\u3001\u8fde\u63a5\u6570\u548c CPU\uff0c<b><font color=\'#C62828\'>\u53ef\u80fd\u5bfc\u81f4\u76ee\u6807\u670d\u52a1\u53d8\u6162\u751a\u81f3\u4e0d\u53ef\u7528</font></b>\u3002<br><br>2. \u4f60\u58f0\u660e\u5e76\u4fdd\u8bc1\uff1a\u8be5\u76ee\u6807\u662f\u4f60\u672c\u4eba\u6240\u6709\u3001\u6216\u5df2\u83b7\u5f97\u5176\u6240\u6709\u8005<b><font color=\'#C62828\'>\u660e\u786e\u4e66\u9762\u6388\u6743</font></b>\u3002\u4ec5\u51ed\u300c\u5bf9\u65b9\u5e94\u8be5\u4e0d\u4f1a\u4ecb\u610f\u300d\u4e0d\u7b97\u6388\u6743\u3002<br><br>3. \u672c\u5e73\u53f0\u4f1a\u5bf9\u76ee\u6807\u57df\u540d\u505a\u5907\u6848\u6838\u67e5\u3002<b><font color=\'#C62828\'>\u5df2\u5907\u6848\u7684\u7ad9\u70b9\u4e00\u5f8b\u62d2\u7edd\u538b\u6d4b</font></b>\uff0c\u672a\u901a\u8fc7\u6838\u67e5\u7684\u8bf7\u6c42\u4e0d\u4f1a\u4e0b\u53d1\u3002<br><br>4. \u56e0\u4f7f\u7528\u672c\u529f\u80fd\u9020\u6210\u7684\u4efb\u4f55\u670d\u52a1\u4e2d\u65ad\u3001\u6570\u636e\u635f\u5931\u3001\u7b2c\u4e09\u65b9\u7d22\u8d54\u6216\u6cd5\u5f8b\u8d23\u4efb\uff0c<b><font color=\'#C62828\'>\u7531\u53d1\u8d77\u4eba\u81ea\u884c\u627f\u62c5</font></b>\uff0c\u672c\u5e73\u53f0\u4e0d\u627f\u62c5\u4efb\u4f55\u8fde\u5e26\u8d23\u4efb\u3002<br><br>5. \u7981\u6b62\u5bf9<b><font color=\'#C62828\'>\u653f\u52a1\u3001\u91d1\u878d\u3001\u533b\u7597\u3001\u6559\u80b2\u3001\u4ea4\u901a\u7b49\u516c\u5171\u670d\u52a1\u4e0e\u5173\u952e\u4fe1\u606f\u57fa\u7840\u8bbe\u65bd</font></b>\u53d1\u8d77\u538b\u6d4b\u3002\u6b64\u7c7b\u8bf7\u6c42\u4e00\u7ecf\u53d1\u73b0\u5c06\u5c01\u7981\u8d26\u53f7\u3002<br><br>6. \u538b\u6d4b\u4f1a\u4ea7\u751f\u79ef\u5206\u6d88\u8017\uff0c\u65e0\u8bba\u76ee\u6807\u662f\u5426\u54cd\u5e94\uff0c<b><font color=\'#C62828\'>\u6d88\u8017\u4e0d\u9000\u8fd8</font></b>\u3002"


# instance fields
.field private advancedBox:Landroid/widget/LinearLayout;

.field private advancedOpen:Z

.field private volatile alive:Z

.field private authorized:Z

.field private cfg:Lcom/alibaba/fastjson/JSONObject;

.field private etBody:Landroid/widget/EditText;

.field private etCookie:Landroid/widget/EditText;

.field private etUrl:Landroid/widget/EditText;

.field private etVerify:Landroid/widget/EditText;

.field private final host:Landroid/app/Activity;

.field private listBox:Landroid/widget/LinearLayout;

.field private loadingTasks:Z

.field private method:Ljava/lang/String;

.field private methods:Lcom/alibaba/fastjson/JSONArray;

.field private methodsBox:Landroid/widget/LinearLayout;

.field private refresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

.field private final root:Landroid/view/View;

.field private submitting:Z

.field private final ticker:Ljava/lang/Runnable;

.field private tierIndex:I

.field private tiers:Lcom/alibaba/fastjson/JSONArray;

.field private tiersBox:Landroid/widget/LinearLayout;

.field private tvAdvancedToggle:Landroid/widget/TextView;

.field private tvCredits:Landroid/widget/TextView;

.field private tvEmpty:Landroid/widget/TextView;

.field private tvGateway:Landroid/widget/TextView;

.field private tvMethodLabel:Landroid/widget/TextView;

.field private tvPrice:Landroid/widget/TextView;

.field private tvQuota:Landroid/widget/TextView;

.field private tvSign:Landroid/widget/TextView;

.field private tvSubmit:Landroid/widget/TextView;

.field private tvTip:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgetadvancedBox(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/StressPage;->advancedBox:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetadvancedOpen(Lcn/mhook/fragment/page/StressPage;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/fragment/page/StressPage;->advancedOpen:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetalive(Lcn/mhook/fragment/page/StressPage;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/fragment/page/StressPage;->alive:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetauthorized(Lcn/mhook/fragment/page/StressPage;)Z
    .locals 0

    iget-boolean p0, p0, Lcn/mhook/fragment/page/StressPage;->authorized:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetetBody(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/StressPage;->etBody:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetetVerify(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/EditText;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/StressPage;->etVerify:Landroid/widget/EditText;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lcn/mhook/fragment/page/StressPage;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrefresh(Lcn/mhook/fragment/page/StressPage;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/StressPage;->refresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvAdvancedToggle(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/StressPage;->tvAdvancedToggle:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettvCredits(Lcn/mhook/fragment/page/StressPage;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/StressPage;->tvCredits:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lcn/mhook/fragment/page/StressPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/StressPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputadvancedOpen(Lcn/mhook/fragment/page/StressPage;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/fragment/page/StressPage;->advancedOpen:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputauthorized(Lcn/mhook/fragment/page/StressPage;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/fragment/page/StressPage;->authorized:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputcfg(Lcn/mhook/fragment/page/StressPage;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputloadingTasks(Lcn/mhook/fragment/page/StressPage;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/fragment/page/StressPage;->loadingTasks:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmethod(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage;->method:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsubmitting(Lcn/mhook/fragment/page/StressPage;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/fragment/page/StressPage;->submitting:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtierIndex(Lcn/mhook/fragment/page/StressPage;I)V
    .locals 0

    iput p1, p0, Lcn/mhook/fragment/page/StressPage;->tierIndex:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mconfirmCancel(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/StressPage;->confirmCancel(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdoCancel(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/StressPage;->doCancel(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$merrText(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/StressPage;->errText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mloadConfig(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->loadConfig()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadTasks(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->loadTasks()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenTerms(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->openTerms()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderConfig(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->renderConfig()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderMethods(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->renderMethods()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderTasks(Lcn/mhook/fragment/page/StressPage;Lcom/alibaba/fastjson/JSONArray;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/StressPage;->renderTasks(Lcom/alibaba/fastjson/JSONArray;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderTiers(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->renderTiers()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowTip(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/fragment/page/StressPage;->showTip(Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msubmit(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->submit()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateBodyVisibility(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->updateBodyVisibility()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSignRow(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->updateSignRow()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSubmit(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->updateSubmit()V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 2

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->ui:Landroid/os/Handler;

    .line 73
    const-string v0, "loop"

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->method:Ljava/lang/String;

    const/4 v0, 0x0

    .line 74
    iput v0, p0, Lcn/mhook/fragment/page/StressPage;->tierIndex:I

    const/4 v1, 0x1

    .line 76
    iput-boolean v1, p0, Lcn/mhook/fragment/page/StressPage;->alive:Z

    .line 618
    new-instance v1, Lcn/mhook/fragment/page/StressPage$11;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/StressPage$11;-><init>(Lcn/mhook/fragment/page/StressPage;)V

    iput-object v1, p0, Lcn/mhook/fragment/page/StressPage;->ticker:Ljava/lang/Runnable;

    .line 90
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    .line 91
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v1, Lcn/mhook/mhook/R$layout;->page_stress:I

    invoke-virtual {p1, v1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    return-void
.end method

.method private buildRow(Lcom/alibaba/fastjson/JSONObject;)Landroid/view/View;
    .locals 11

    .line 691
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$layout;->item_stress_task:I

    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage;->listBox:Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 692
    const-string v1, "id"

    invoke-virtual {p1, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 693
    const-string/jumbo v2, "state"

    invoke-virtual {p1, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 694
    const-string/jumbo v4, "state_text"

    invoke-virtual {p1, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 696
    sget v5, Lcn/mhook/mhook/R$id;->st_url:I

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    .line 697
    sget v6, Lcn/mhook/mhook/R$id;->st_state:I

    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/TextView;

    .line 698
    sget v7, Lcn/mhook/mhook/R$id;->st_meta:I

    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/TextView;

    .line 699
    sget v8, Lcn/mhook/mhook/R$id;->st_progress:I

    invoke-virtual {v0, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v8

    check-cast v8, Landroid/widget/TextView;

    .line 700
    sget v9, Lcn/mhook/mhook/R$id;->st_cancel:I

    invoke-virtual {v0, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/TextView;

    if-eqz v5, :cond_0

    .line 703
    const-string/jumbo v10, "url"

    invoke-virtual {p1, v10}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    if-eqz v6, :cond_2

    if-nez v4, :cond_1

    move-object v4, v2

    .line 706
    :cond_1
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 707
    iget-object v4, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-direct {p0, v2}, Lcn/mhook/fragment/page/StressPage;->stateColor(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_2
    if-eqz v7, :cond_3

    .line 710
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "method"

    invoke-virtual {p1, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/mhook/fragment/page/StressPage;->methodLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string/jumbo v6, "tier"

    invoke-virtual {p1, v6}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string/jumbo v5, "workers"

    .line 711
    invoke-virtual {p1, v5}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u5e76\u53d1 / "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "seconds"

    invoke-virtual {p1, v5}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u79d2 \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "cost"

    .line 712
    invoke-virtual {p1, v5}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u79ef\u5206"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 710
    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    if-eqz v8, :cond_4

    .line 715
    invoke-direct {p0, p1, v2}, Lcn/mhook/fragment/page/StressPage;->progressText(Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_4
    if-eqz v9, :cond_6

    .line 718
    invoke-static {v2}, Lcn/mhook/fragment/page/StressPage;->isLive(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 719
    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 720
    new-instance p1, Lcn/mhook/fragment/page/StressPage$13;

    invoke-direct {p1, p0, v1}, Lcn/mhook/fragment/page/StressPage$13;-><init>(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V

    invoke-virtual {v9, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0

    :cond_5
    const/16 p1, 0x8

    .line 727
    invoke-virtual {v9, p1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_6
    return-object v0
.end method

.method private chip(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 4

    .line 363
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 364
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41400000    # 12.0f

    .line 365
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p1, 0x11

    .line 366
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/16 p1, 0xe

    .line 367
    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/StressPage;->dp(I)I

    move-result v1

    const/4 v2, 0x7

    invoke-direct {p0, v2}, Lcn/mhook/fragment/page/StressPage;->dp(I)I

    move-result v3

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/StressPage;->dp(I)I

    move-result p1

    invoke-direct {p0, v2}, Lcn/mhook/fragment/page/StressPage;->dp(I)I

    move-result v2

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz p2, :cond_0

    .line 368
    sget p1, Lcn/mhook/mhook/R$drawable;->md_card_selected_bg:I

    goto :goto_0

    :cond_0
    sget p1, Lcn/mhook/mhook/R$drawable;->md_badge_bg:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 369
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    if-eqz p2, :cond_1

    sget p2, Lcn/mhook/mhook/R$color;->md_primary:I

    goto :goto_1

    :cond_1
    sget p2, Lcn/mhook/mhook/R$color;->md_text_secondary:I

    :goto_1
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 370
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p2, 0x8

    .line 372
    invoke-direct {p0, p2}, Lcn/mhook/fragment/page/StressPage;->dp(I)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 373
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private confirmCancel(Ljava/lang/String;)V
    .locals 3

    .line 763
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u53d6\u6d88\u538b\u6d4b"

    .line 764
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88\u540e\u79ef\u5206\u4e0d\u9000\uff0c\u4e14\u7f51\u5173\u53ef\u80fd\u4ecd\u4f1a\u8dd1\u5b8c\u5f53\u524d\u4e00\u8f6e\u3002\u786e\u5b9a\u53d6\u6d88\uff1f"

    .line 765
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u4e0d\u4e86"

    const/4 v2, 0x0

    .line 766
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/StressPage$14;

    invoke-direct {v1, p0, p1}, Lcn/mhook/fragment/page/StressPage$14;-><init>(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V

    .line 767
    const-string/jumbo p1, "\u786e\u5b9a\u53d6\u6d88"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 773
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 774
    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/StressPage;
    .locals 1

    .line 83
    new-instance v0, Lcn/mhook/fragment/page/StressPage;

    invoke-direct {v0, p0, p1}, Lcn/mhook/fragment/page/StressPage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 84
    invoke-direct {v0}, Lcn/mhook/fragment/page/StressPage;->initViews()V

    .line 85
    invoke-direct {v0}, Lcn/mhook/fragment/page/StressPage;->loadConfig()V

    return-object v0
.end method

.method private doCancel(Ljava/lang/String;)V
    .locals 2

    .line 778
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/fragment/page/StressPage$15;

    invoke-direct {v1, p0, p1}, Lcn/mhook/fragment/page/StressPage$15;-><init>(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 803
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private dp(I)I
    .locals 1

    int-to-float p1, p1

    .line 835
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private errText(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_3

    .line 810
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 813
    :cond_0
    const-string/jumbo v0, "\u767b\u5f55"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string/jumbo v0, "\u8fc7\u671f"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string/jumbo v0, "\u672a\u6388\u6743"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    return-object p1

    .line 814
    :cond_2
    :goto_0
    const-string/jumbo p1, "\u767b\u5f55\u6001\u5df2\u5931\u6548\uff0c\u8bf7\u56de\u300c\u8d26\u53f7\u4e0e\u79ef\u5206\u300d\u91cd\u65b0\u767b\u5f55\uff08\u7f51\u9875\u7aef\u767b\u5f55\u4f1a\u9876\u6389 App\uff09"

    return-object p1

    .line 811
    :cond_3
    :goto_1
    const-string/jumbo p1, "\u8bf7\u6c42\u5931\u8d25"

    return-object p1
.end method

.method private initViews()V
    .locals 3

    .line 117
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_refresh:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->refresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 118
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_gateway:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvGateway:Landroid/widget/TextView;

    .line 119
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_quota:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvQuota:Landroid/widget/TextView;

    .line 120
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_credits:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvCredits:Landroid/widget/TextView;

    .line 121
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_tip:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvTip:Landroid/widget/TextView;

    .line 122
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_price:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvPrice:Landroid/widget/TextView;

    .line 123
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_submit:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvSubmit:Landroid/widget/TextView;

    .line 124
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_empty:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvEmpty:Landroid/widget/TextView;

    .line 125
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_methods:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->methodsBox:Landroid/widget/LinearLayout;

    .line 126
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_method_label:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvMethodLabel:Landroid/widget/TextView;

    .line 127
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_advanced_toggle:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvAdvancedToggle:Landroid/widget/TextView;

    .line 128
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_advanced:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->advancedBox:Landroid/widget/LinearLayout;

    .line 129
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_tiers:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tiersBox:Landroid/widget/LinearLayout;

    .line 130
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_list:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->listBox:Landroid/widget/LinearLayout;

    .line 131
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_url:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->etUrl:Landroid/widget/EditText;

    .line 132
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_body:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->etBody:Landroid/widget/EditText;

    .line 133
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_cookie:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->etCookie:Landroid/widget/EditText;

    .line 134
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_verify:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->etVerify:Landroid/widget/EditText;

    .line 135
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->stress_sign:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvSign:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 137
    new-instance v1, Lcn/mhook/fragment/page/StressPage$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/StressPage$1;-><init>(Lcn/mhook/fragment/page/StressPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 145
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvAdvancedToggle:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    .line 146
    new-instance v1, Lcn/mhook/fragment/page/StressPage$2;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/StressPage$2;-><init>(Lcn/mhook/fragment/page/StressPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 160
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->refresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    if-eqz v0, :cond_2

    .line 161
    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setColorSchemeColors([I)V

    .line 162
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->refresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    .line 163
    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_card:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 162
    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setProgressBackgroundColorSchemeColor(I)V

    .line 164
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->refresh:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    new-instance v1, Lcn/mhook/fragment/page/StressPage$3;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/StressPage$3;-><init>(Lcn/mhook/fragment/page/StressPage;)V

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 171
    :cond_2
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvSubmit:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    .line 172
    new-instance v1, Lcn/mhook/fragment/page/StressPage$4;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/StressPage$4;-><init>(Lcn/mhook/fragment/page/StressPage;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 179
    :cond_3
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->updateSubmit()V

    return-void
.end method

.method private static isLive(Ljava/lang/String;)Z
    .locals 1

    .line 687
    const-string v0, "queued"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "running"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method private loadConfig()V
    .locals 2

    .line 185
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/fragment/page/StressPage$5;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/StressPage$5;-><init>(Lcn/mhook/fragment/page/StressPage;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 217
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private loadTasks()V
    .locals 2

    .line 629
    iget-boolean v0, p0, Lcn/mhook/fragment/page/StressPage;->loadingTasks:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 632
    iput-boolean v0, p0, Lcn/mhook/fragment/page/StressPage;->loadingTasks:Z

    .line 633
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/fragment/page/StressPage$12;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/StressPage$12;-><init>(Lcn/mhook/fragment/page/StressPage;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 656
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static methodLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 821
    const-string p0, "GET"

    return-object p0

    .line 823
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x18f56

    if-eq v0, v1, :cond_3

    const v1, 0x32c6a4

    if-eq v0, v1, :cond_2

    const v1, 0x3498a0

    if-eq v0, v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "post"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 827
    const-string p0, "POST"

    return-object p0

    .line 823
    :cond_2
    const-string v0, "loop"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 825
    const-string/jumbo p0, "\u5faa\u73af\u8bf7\u6c42"

    return-object p0

    .line 823
    :cond_3
    const-string v0, "get"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 830
    :cond_4
    :goto_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private openTerms()V
    .locals 8

    .line 475
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    if-nez v0, :cond_0

    .line 476
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u914d\u7f6e\u8fd8\u6ca1\u52a0\u8f7d\u5b8c\uff0c\u7a0d\u540e\u518d\u8bd5"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 479
    :cond_0
    const-string v1, "confirm_text"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 480
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 484
    :cond_1
    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$layout;->dialog_stress_terms:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 485
    sget v2, Lcn/mhook/mhook/R$id;->terms_text:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 486
    sget v4, Lcn/mhook/mhook/R$id;->terms_need:I

    invoke-virtual {v1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    .line 487
    sget v5, Lcn/mhook/mhook/R$id;->terms_input:I

    invoke-virtual {v1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/EditText;

    if-eqz v2, :cond_2

    .line 489
    const-string v6, "1. \u4f60\u5c06\u5411\u586b\u5199\u7684\u76ee\u6807\u5730\u5740\u53d1\u8d77<b><font color=\'#C62828\'>\u9ad8\u5e76\u53d1\u8bf7\u6c42</font></b>\u3002\u8fd9\u4f1a\u5360\u7528\u76ee\u6807\u670d\u52a1\u5668\u7684\u5e26\u5bbd\u3001\u8fde\u63a5\u6570\u548c CPU\uff0c<b><font color=\'#C62828\'>\u53ef\u80fd\u5bfc\u81f4\u76ee\u6807\u670d\u52a1\u53d8\u6162\u751a\u81f3\u4e0d\u53ef\u7528</font></b>\u3002<br><br>2. \u4f60\u58f0\u660e\u5e76\u4fdd\u8bc1\uff1a\u8be5\u76ee\u6807\u662f\u4f60\u672c\u4eba\u6240\u6709\u3001\u6216\u5df2\u83b7\u5f97\u5176\u6240\u6709\u8005<b><font color=\'#C62828\'>\u660e\u786e\u4e66\u9762\u6388\u6743</font></b>\u3002\u4ec5\u51ed\u300c\u5bf9\u65b9\u5e94\u8be5\u4e0d\u4f1a\u4ecb\u610f\u300d\u4e0d\u7b97\u6388\u6743\u3002<br><br>3. \u672c\u5e73\u53f0\u4f1a\u5bf9\u76ee\u6807\u57df\u540d\u505a\u5907\u6848\u6838\u67e5\u3002<b><font color=\'#C62828\'>\u5df2\u5907\u6848\u7684\u7ad9\u70b9\u4e00\u5f8b\u62d2\u7edd\u538b\u6d4b</font></b>\uff0c\u672a\u901a\u8fc7\u6838\u67e5\u7684\u8bf7\u6c42\u4e0d\u4f1a\u4e0b\u53d1\u3002<br><br>4. \u56e0\u4f7f\u7528\u672c\u529f\u80fd\u9020\u6210\u7684\u4efb\u4f55\u670d\u52a1\u4e2d\u65ad\u3001\u6570\u636e\u635f\u5931\u3001\u7b2c\u4e09\u65b9\u7d22\u8d54\u6216\u6cd5\u5f8b\u8d23\u4efb\uff0c<b><font color=\'#C62828\'>\u7531\u53d1\u8d77\u4eba\u81ea\u884c\u627f\u62c5</font></b>\uff0c\u672c\u5e73\u53f0\u4e0d\u627f\u62c5\u4efb\u4f55\u8fde\u5e26\u8d23\u4efb\u3002<br><br>5. \u7981\u6b62\u5bf9<b><font color=\'#C62828\'>\u653f\u52a1\u3001\u91d1\u878d\u3001\u533b\u7597\u3001\u6559\u80b2\u3001\u4ea4\u901a\u7b49\u516c\u5171\u670d\u52a1\u4e0e\u5173\u952e\u4fe1\u606f\u57fa\u7840\u8bbe\u65bd</font></b>\u53d1\u8d77\u538b\u6d4b\u3002\u6b64\u7c7b\u8bf7\u6c42\u4e00\u7ecf\u53d1\u73b0\u5c06\u5c01\u7981\u8d26\u53f7\u3002<br><br>6. \u538b\u6d4b\u4f1a\u4ea7\u751f\u79ef\u5206\u6d88\u8017\uff0c\u65e0\u8bba\u76ee\u6807\u662f\u5426\u54cd\u5e94\uff0c<b><font color=\'#C62828\'>\u6d88\u8017\u4e0d\u9000\u8fd8</font></b>\u3002"

    const/4 v7, 0x0

    invoke-static {v6, v7}, Landroid/text/Html;->fromHtml(Ljava/lang/String;I)Landroid/text/Spanned;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    if-eqz v4, :cond_3

    .line 493
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    if-nez v5, :cond_4

    return-void

    .line 498
    :cond_4
    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 500
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v4, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-direct {v2, v4}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 501
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string/jumbo v2, "\u53d6\u6d88"

    .line 502
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string/jumbo v2, "\u5df2\u83b7\u6388\u6743\uff0c\u5f00\u59cb\u538b\u6d4b"

    .line 503
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 504
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 505
    new-instance v2, Lcn/mhook/fragment/page/StressPage$9;

    invoke-direct {v2, p0, v1, v5, v0}, Lcn/mhook/fragment/page/StressPage$9;-><init>(Lcn/mhook/fragment/page/StressPage;Landroid/app/AlertDialog;Landroid/widget/EditText;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 536
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    return-void

    .line 481
    :cond_5
    :goto_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u670d\u52a1\u7aef\u672a\u4e0b\u53d1\u6388\u6743\u786e\u8ba4\u6587\u6848"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private progressText(Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 734
    const-string v0, "queued"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, " \u79d2"

    const-string v2, ""

    if-eqz v0, :cond_2

    .line 735
    const-string p2, "queue_ahead"

    invoke-virtual {p1, p2}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1, p2}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result p2

    goto :goto_0

    .line 736
    :cond_0
    const-string p2, "ahead"

    invoke-virtual {p1, p2}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result p2

    .line 737
    :goto_0
    const-string v0, "eta_seconds"

    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result p1

    .line 738
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u524d\u9762 "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " \u6761"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-lez p1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\uff0c\u7ea6 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_1
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 740
    :cond_2
    const-string v0, "running"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    .line 741
    const-string/jumbo p2, "started"

    invoke-virtual {p1, p2}, Lcom/alibaba/fastjson/JSONObject;->getLongValue(Ljava/lang/String;)J

    move-result-wide p1

    const-wide/16 v2, 0x0

    cmp-long v0, p1, v2

    if-lez v0, :cond_3

    .line 742
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    div-long/2addr v4, v6

    sub-long/2addr v4, p1

    goto :goto_1

    :cond_3
    move-wide v4, v2

    .line 743
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo p2, "\u5df2\u8fd0\u884c "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 745
    :cond_4
    const-string p2, "result"

    invoke-virtual {p1, p2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 746
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_2

    :cond_5
    return-object p1

    :cond_6
    :goto_2
    return-object v2
.end method

.method private renderConfig()V
    .locals 12

    .line 221
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    if-nez v0, :cond_0

    return-void

    .line 224
    :cond_0
    const-string v1, "enabled"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    .line 225
    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "credits_ok"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v1

    .line 226
    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v3, "reachable"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v2

    .line 227
    iget-object v3, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v4, "credits"

    invoke-virtual {v3, v4}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v3

    .line 228
    iget-object v4, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v5, "per_user"

    invoke-virtual {v4, v5}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v4

    .line 229
    iget-object v5, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v6, "my_used"

    invoke-virtual {v5, v6}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v5

    .line 230
    iget-object v6, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v7, "my_left"

    invoke-virtual {v6, v7}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v6

    .line 231
    iget-object v7, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v8, "detail"

    invoke-virtual {v7, v8}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 233
    iget-object v8, p0, Lcn/mhook/fragment/page/StressPage;->tvGateway:Landroid/widget/TextView;

    if-eqz v8, :cond_5

    .line 234
    const-string v9, ""

    if-eqz v2, :cond_2

    new-instance v10, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "\u5728\u7ebf \u00b7 "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v7, :cond_1

    move-object v7, v9

    :cond_1
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    .line 235
    :cond_2
    new-instance v10, Ljava/lang/StringBuilder;

    const-string/jumbo v11, "\u4e0d\u53ef\u7528 \u00b7 "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v7, :cond_3

    move-object v7, v9

    :cond_3
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 234
    :goto_0
    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 236
    iget-object v7, p0, Lcn/mhook/fragment/page/StressPage;->tvGateway:Landroid/widget/TextView;

    iget-object v8, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-virtual {v8}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    if-eqz v2, :cond_4

    .line 237
    sget v9, Lcn/mhook/mhook/R$color;->md_success:I

    goto :goto_1

    :cond_4
    sget v9, Lcn/mhook/mhook/R$color;->md_danger:I

    .line 236
    :goto_1
    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getColor(I)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 239
    :cond_5
    iget-object v7, p0, Lcn/mhook/fragment/page/StressPage;->tvQuota:Landroid/widget/TextView;

    if-eqz v7, :cond_7

    .line 240
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " / "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    if-lez v6, :cond_6

    new-instance v8, Ljava/lang/StringBuilder;

    const-string/jumbo v9, "\uff08\u53ef\u518d\u53d1 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string/jumbo v9, "\uff09"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_6
    const-string/jumbo v8, "\uff08\u5df2\u5360\u6ee1\uff09"

    :goto_2
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 242
    :cond_7
    iget-object v4, p0, Lcn/mhook/fragment/page/StressPage;->tvCredits:Landroid/widget/TextView;

    if-eqz v4, :cond_8

    .line 243
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_8
    const/4 v4, 0x0

    const/4 v7, 0x1

    if-nez v0, :cond_9

    .line 248
    const-string/jumbo v0, "\u538b\u6d4b\u529f\u80fd\u5df2\u5173\u95ed\uff0c\u8bf7\u8054\u7cfb\u7ba1\u7406\u5458"

    invoke-direct {p0, v0, v7}, Lcn/mhook/fragment/page/StressPage;->showTip(Ljava/lang/String;Z)V

    .line 249
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-static {v0}, Lcn/mhook/cloud/FeatureGate;->markStale(Landroid/content/Context;)V

    goto :goto_3

    :cond_9
    if-nez v1, :cond_a

    .line 251
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u538b\u6d4b\u9700\u8981 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "min_credits"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u79ef\u5206\uff0c\u4f60\u5f53\u524d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u79ef\u5206"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v7}, Lcn/mhook/fragment/page/StressPage;->showTip(Ljava/lang/String;Z)V

    goto :goto_3

    :cond_a
    if-nez v2, :cond_b

    .line 253
    const-string/jumbo v0, "\u538b\u6d4b\u7f51\u5173\u6682\u4e0d\u53ef\u7528\uff0c\u7a0d\u540e\u518d\u8bd5"

    invoke-direct {p0, v0, v7}, Lcn/mhook/fragment/page/StressPage;->showTip(Ljava/lang/String;Z)V

    goto :goto_3

    :cond_b
    if-gtz v6, :cond_c

    .line 255
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u5df2\u6709 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u6761\u5728\u8dd1\uff0c\u7b49\u4e00\u6761\u7ed3\u675f\u518d\u53d1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v7}, Lcn/mhook/fragment/page/StressPage;->showTip(Ljava/lang/String;Z)V

    goto :goto_3

    :cond_c
    const/4 v0, 0x0

    .line 257
    invoke-direct {p0, v0, v4}, Lcn/mhook/fragment/page/StressPage;->showTip(Ljava/lang/String;Z)V

    .line 260
    :goto_3
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "methods"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->methods:Lcom/alibaba/fastjson/JSONArray;

    if-eqz v0, :cond_d

    .line 261
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->methods:Lcom/alibaba/fastjson/JSONArray;

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->method:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 262
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->methods:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0, v4}, Lcom/alibaba/fastjson/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->method:Ljava/lang/String;

    .line 264
    :cond_d
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->renderMethods()V

    .line 265
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string/jumbo v1, "tiers"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tiers:Lcom/alibaba/fastjson/JSONArray;

    if-eqz v0, :cond_e

    .line 266
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    iget v0, p0, Lcn/mhook/fragment/page/StressPage;->tierIndex:I

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->tiers:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v1

    if-lt v0, v1, :cond_e

    .line 267
    iput v4, p0, Lcn/mhook/fragment/page/StressPage;->tierIndex:I

    .line 269
    :cond_e
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->renderTiers()V

    .line 271
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->updateSignRow()V

    .line 272
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->updateBodyVisibility()V

    .line 273
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->updateSubmit()V

    return-void
.end method

.method private renderMethods()V
    .locals 5

    .line 290
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->methodsBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_3

    .line 293
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 295
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->methods:Lcom/alibaba/fastjson/JSONArray;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    const/4 v2, 0x1

    if-le v0, v2, :cond_1

    goto :goto_0

    :cond_1
    move v2, v1

    .line 296
    :goto_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->methodsBox:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    if-eqz v2, :cond_2

    move v4, v1

    goto :goto_1

    :cond_2
    move v4, v3

    :goto_1
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 297
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvMethodLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    if-eqz v2, :cond_3

    move v3, v1

    .line 298
    :cond_3
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 300
    :cond_4
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->methods:Lcom/alibaba/fastjson/JSONArray;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_3

    .line 303
    :cond_5
    :goto_2
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->methods:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    .line 304
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->methods:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 305
    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->methodLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcn/mhook/fragment/page/StressPage;->method:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-direct {p0, v2, v3}, Lcn/mhook/fragment/page/StressPage;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    .line 306
    new-instance v3, Lcn/mhook/fragment/page/StressPage$6;

    invoke-direct {v3, p0, v0}, Lcn/mhook/fragment/page/StressPage$6;-><init>(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 314
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->methodsBox:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_6
    :goto_3
    return-void
.end method

.method private renderTasks(Lcom/alibaba/fastjson/JSONArray;)V
    .locals 5

    .line 660
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->listBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_4

    .line 663
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    if-nez p1, :cond_1

    move v1, v0

    goto :goto_0

    .line 664
    :cond_1
    invoke-virtual {p1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v1

    .line 666
    :goto_0
    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage;->tvEmpty:Landroid/widget/TextView;

    if-eqz v2, :cond_3

    if-nez v1, :cond_2

    move v3, v0

    goto :goto_1

    :cond_2
    const/16 v3, 0x8

    .line 667
    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_3
    move v2, v0

    :goto_2
    if-ge v0, v1, :cond_6

    .line 670
    invoke-virtual {p1, v0}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v3

    if-nez v3, :cond_4

    goto :goto_3

    .line 674
    :cond_4
    const-string/jumbo v4, "state"

    invoke-virtual {v3, v4}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 675
    invoke-static {v4}, Lcn/mhook/fragment/page/StressPage;->isLive(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    const/4 v2, 0x1

    .line 678
    :cond_5
    iget-object v4, p0, Lcn/mhook/fragment/page/StressPage;->listBox:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3}, Lcn/mhook/fragment/page/StressPage;->buildRow(Lcom/alibaba/fastjson/JSONObject;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 680
    :cond_6
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz v2, :cond_7

    .line 682
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->ticker:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_7
    :goto_4
    return-void
.end method

.method private renderTiers()V
    .locals 9

    .line 319
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tiersBox:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 322
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 323
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tiers:Lcom/alibaba/fastjson/JSONArray;

    if-nez v0, :cond_1

    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    .line 326
    :goto_1
    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage;->tiers:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v2}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_8

    .line 328
    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage;->tiers:Lcom/alibaba/fastjson/JSONArray;

    invoke-virtual {v2, v1}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    if-nez v2, :cond_2

    goto/16 :goto_5

    .line 332
    :cond_2
    const-string v3, "name"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 333
    const-string/jumbo v4, "workers"

    invoke-virtual {v2, v4}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v4

    .line 334
    const-string v5, "seconds"

    invoke-virtual {v2, v5}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v5

    .line 335
    const-string v6, "price"

    invoke-virtual {v2, v6}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v2

    .line 336
    new-instance v6, Landroid/widget/TextView;

    iget-object v7, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 337
    sget-object v7, Ljava/util/Locale;->CHINA:Ljava/util/Locale;

    if-nez v3, :cond_3

    .line 338
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v8, "\u6863\u4f4d "

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v8, v1, 0x1

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_3
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v3, v4, v5, v2}, [Ljava/lang/Object;

    move-result-object v2

    .line 337
    const-string v3, "%s \u00b7 %d \u5e76\u53d1 / %d \u79d2 \u00b7 %d \u79ef\u5206"

    invoke-static {v7, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41500000    # 13.0f

    .line 339
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v2, 0xc

    .line 340
    invoke-direct {p0, v2}, Lcn/mhook/fragment/page/StressPage;->dp(I)I

    move-result v3

    const/16 v4, 0xb

    invoke-direct {p0, v4}, Lcn/mhook/fragment/page/StressPage;->dp(I)I

    move-result v5

    invoke-direct {p0, v2}, Lcn/mhook/fragment/page/StressPage;->dp(I)I

    move-result v2

    invoke-direct {p0, v4}, Lcn/mhook/fragment/page/StressPage;->dp(I)I

    move-result v4

    invoke-virtual {v6, v3, v5, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 341
    iget v2, p0, Lcn/mhook/fragment/page/StressPage;->tierIndex:I

    if-ne v1, v2, :cond_4

    const/4 v2, 0x1

    goto :goto_2

    :cond_4
    move v2, v0

    :goto_2
    if-eqz v2, :cond_5

    .line 342
    sget v3, Lcn/mhook/mhook/R$drawable;->md_card_selected_bg:I

    goto :goto_3

    :cond_5
    sget v3, Lcn/mhook/mhook/R$drawable;->md_card_bg:I

    :goto_3
    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 343
    iget-object v3, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    if-eqz v2, :cond_6

    sget v4, Lcn/mhook/mhook/R$color;->md_primary:I

    goto :goto_4

    :cond_6
    sget v4, Lcn/mhook/mhook/R$color;->md_text_primary:I

    :goto_4
    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v2, :cond_7

    .line 345
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 347
    :cond_7
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x6

    .line 349
    invoke-direct {p0, v3}, Lcn/mhook/fragment/page/StressPage;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 350
    new-instance v3, Lcn/mhook/fragment/page/StressPage$7;

    invoke-direct {v3, p0, v1}, Lcn/mhook/fragment/page/StressPage$7;-><init>(Lcn/mhook/fragment/page/StressPage;I)V

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 357
    iget-object v3, p0, Lcn/mhook/fragment/page/StressPage;->tiersBox:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    .line 359
    :cond_8
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->updatePriceText()V

    return-void
.end method

.method private showTip(Ljava/lang/String;Z)V
    .locals 2

    .line 277
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvTip:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_3

    .line 280
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 284
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvTip:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 285
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvTip:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 286
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage;->tvTip:Landroid/widget/TextView;

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz p2, :cond_2

    sget p2, Lcn/mhook/mhook/R$color;->md_warning:I

    goto :goto_0

    :cond_2
    sget p2, Lcn/mhook/mhook/R$color;->md_text_tertiary:I

    :goto_0
    invoke-virtual {v0, p2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 281
    :cond_3
    :goto_1
    iget-object p1, p0, Lcn/mhook/fragment/page/StressPage;->tvTip:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private stateColor(Ljava/lang/String;)I
    .locals 1

    .line 750
    const-string v0, "running"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 751
    sget p1, Lcn/mhook/mhook/R$color;->md_primary:I

    return p1

    .line 753
    :cond_0
    const-string v0, "done"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 754
    sget p1, Lcn/mhook/mhook/R$color;->md_success:I

    return p1

    .line 756
    :cond_1
    const-string v0, "failed"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "canceled"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    .line 759
    :cond_2
    sget p1, Lcn/mhook/mhook/R$color;->md_warning:I

    return p1

    .line 757
    :cond_3
    :goto_0
    sget p1, Lcn/mhook/mhook/R$color;->md_danger:I

    return p1
.end method

.method private submit()V
    .locals 11

    .line 542
    iget-boolean v0, p0, Lcn/mhook/fragment/page/StressPage;->submitting:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    if-nez v0, :cond_0

    goto/16 :goto_6

    .line 545
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->etUrl:Landroid/widget/EditText;

    const-string v1, ""

    if-nez v0, :cond_1

    move-object v5, v1

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .line 546
    :goto_0
    const-string v0, "http://"

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "https://"

    invoke-virtual {v5, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 547
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u76ee\u6807\u5730\u5740\u5fc5\u987b\u4ee5 http:// \u6216 https:// \u5f00\u5934"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 550
    :cond_2
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v2, "confirm_text"

    invoke-virtual {v0, v2}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_9

    .line 551
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_5

    .line 555
    :cond_3
    iget-boolean v0, p0, Lcn/mhook/fragment/page/StressPage;->authorized:Z

    if-nez v0, :cond_4

    .line 556
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->openTerms()V

    return-void

    .line 559
    :cond_4
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->etBody:Landroid/widget/EditText;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/widget/EditText;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_1

    .line 560
    :cond_5
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->etBody:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v8, v0

    goto :goto_2

    :cond_6
    :goto_1
    move-object v8, v1

    .line 561
    :goto_2
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->etCookie:Landroid/widget/EditText;

    if-nez v0, :cond_7

    move-object v9, v1

    goto :goto_3

    :cond_7
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    move-object v9, v0

    .line 562
    :goto_3
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->etVerify:Landroid/widget/EditText;

    if-nez v0, :cond_8

    goto :goto_4

    :cond_8
    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_4
    move-object v10, v1

    .line 563
    iget-object v4, p0, Lcn/mhook/fragment/page/StressPage;->method:Ljava/lang/String;

    .line 564
    iget v6, p0, Lcn/mhook/fragment/page/StressPage;->tierIndex:I

    const/4 v0, 0x1

    .line 566
    iput-boolean v0, p0, Lcn/mhook/fragment/page/StressPage;->submitting:Z

    .line 567
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->updateSubmit()V

    .line 568
    new-instance v0, Ljava/lang/Thread;

    new-instance v2, Lcn/mhook/fragment/page/StressPage$10;

    move-object v3, p0

    invoke-direct/range {v2 .. v10}, Lcn/mhook/fragment/page/StressPage$10;-><init>(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 613
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :cond_9
    :goto_5
    move-object v3, p0

    .line 552
    iget-object v0, v3, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u670d\u52a1\u7aef\u672a\u4e0b\u53d1\u6388\u6743\u786e\u8ba4\u6587\u6848"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_a
    :goto_6
    move-object v3, p0

    return-void
.end method

.method private updateBodyVisibility()V
    .locals 3

    .line 378
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->etBody:Landroid/widget/EditText;

    if-nez v0, :cond_0

    return-void

    .line 381
    :cond_0
    const-string v1, "post"

    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage;->method:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    return-void
.end method

.method private updatePriceText()V
    .locals 5

    .line 385
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvPrice:Landroid/widget/TextView;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tiers:Lcom/alibaba/fastjson/JSONArray;

    if-eqz v0, :cond_6

    iget v1, p0, Lcn/mhook/fragment/page/StressPage;->tierIndex:I

    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v0

    if-lt v1, v0, :cond_0

    goto :goto_4

    .line 388
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tiers:Lcom/alibaba/fastjson/JSONArray;

    iget v1, p0, Lcn/mhook/fragment/page/StressPage;->tierIndex:I

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONArray;->getJSONObject(I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_4

    .line 392
    :cond_1
    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v1, :cond_2

    const-string v2, "admin"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 393
    :goto_0
    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v2, :cond_4

    const-string v3, "price_unit"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    goto :goto_1

    .line 394
    :cond_3
    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_4
    :goto_1
    const-string/jumbo v2, "\u79ef\u5206"

    .line 395
    :goto_2
    iget-object v3, p0, Lcn/mhook/fragment/page/StressPage;->tvPrice:Landroid/widget/TextView;

    if-eqz v1, :cond_5

    const-string/jumbo v0, "\u7ba1\u7406\u5458\u4e0d\u6263\u8d39"

    goto :goto_3

    :cond_5
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u672c\u6b21\u6d88\u8017 "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v4, "price"

    invoke-virtual {v0, v4}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_6
    :goto_4
    return-void
.end method

.method private updateSignRow()V
    .locals 3

    .line 441
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvSign:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 444
    :cond_0
    iget-boolean v1, p0, Lcn/mhook/fragment/page/StressPage;->authorized:Z

    if-eqz v1, :cond_1

    .line 445
    const-string/jumbo v1, "\u5df2\u7b7e\u7f72\uff1a\u6211\u786e\u8ba4\u5bf9\u8be5\u76ee\u6807\u6709\u538b\u6d4b\u6388\u6743"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 446
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvSign:Landroid/widget/TextView;

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_success:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    .line 448
    :cond_1
    const-string/jumbo v1, "\u9605\u8bfb\u5e76\u7b7e\u7f72\u300a\u538b\u6d4b\u6388\u6743\u58f0\u660e\u300b"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 449
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvSign:Landroid/widget/TextView;

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage;->host:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private updateSubmit()V
    .locals 4

    .line 400
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvSubmit:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 404
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    if-nez v0, :cond_1

    .line 405
    const-string/jumbo v0, "\u52a0\u8f7d\u4e2d\u2026"

    goto :goto_0

    .line 406
    :cond_1
    const-string v1, "enabled"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 407
    const-string/jumbo v0, "\u529f\u80fd\u5df2\u5173\u95ed"

    goto :goto_0

    .line 408
    :cond_2
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "credits_ok"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 409
    const-string/jumbo v0, "\u79ef\u5206\u4e0d\u8db3"

    goto :goto_0

    .line 410
    :cond_3
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "reachable"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 411
    const-string/jumbo v0, "\u7f51\u5173\u4e0d\u53ef\u7528"

    goto :goto_0

    .line 412
    :cond_4
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "my_left"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v0

    if-gtz v0, :cond_5

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    const-string v1, "admin"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getBooleanValue(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 413
    const-string/jumbo v0, "\u914d\u989d\u5df2\u6ee1"

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    .line 415
    :goto_0
    iget-boolean v1, p0, Lcn/mhook/fragment/page/StressPage;->submitting:Z

    if-eqz v1, :cond_6

    .line 416
    const-string/jumbo v0, "\u63d0\u4ea4\u4e2d\u2026"

    :cond_6
    if-nez v0, :cond_7

    const/4 v1, 0x1

    goto :goto_1

    :cond_7
    const/4 v1, 0x0

    .line 419
    :goto_1
    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage;->tvSubmit:Landroid/widget/TextView;

    if-eqz v1, :cond_8

    const/high16 v3, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_8
    const/high16 v3, 0x3f000000    # 0.5f

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 420
    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage;->tvSubmit:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 422
    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage;->tvSubmit:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    goto :goto_3

    .line 423
    :cond_9
    iget-boolean v0, p0, Lcn/mhook/fragment/page/StressPage;->authorized:Z

    if-eqz v0, :cond_a

    const-string/jumbo v0, "\u5f00\u59cb\u538b\u6d4b"

    goto :goto_3

    :cond_a
    const-string/jumbo v0, "\u5148\u7b7e\u7f72\u6388\u6743\u58f0\u660e"

    .line 422
    :goto_3
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 424
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->tvSubmit:Landroid/widget/TextView;

    new-instance v2, Lcn/mhook/fragment/page/StressPage$8;

    invoke-direct {v2, p0, v1}, Lcn/mhook/fragment/page/StressPage$8;-><init>(Lcn/mhook/fragment/page/StressPage;Z)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 437
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->updateSignRow()V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 96
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->root:Landroid/view/View;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onRelease()V
    .locals 2

    const/4 v0, 0x0

    .line 110
    iput-boolean v0, p0, Lcn/mhook/fragment/page/StressPage;->alive:Z

    .line 111
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->ui:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void
.end method

.method public onShow()V
    .locals 1

    .line 101
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage;->cfg:Lcom/alibaba/fastjson/JSONObject;

    if-nez v0, :cond_0

    .line 102
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->loadConfig()V

    return-void

    .line 104
    :cond_0
    invoke-direct {p0}, Lcn/mhook/fragment/page/StressPage;->loadTasks()V

    return-void
.end method
