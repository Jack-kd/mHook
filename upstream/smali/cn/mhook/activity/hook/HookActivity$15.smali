.class Lcn/mhook/activity/hook/HookActivity$15;
.super Ljava/lang/Object;
.source "HookActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/hook/HookActivity;->initList()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/hook/HookActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/hook/HookActivity;)V
    .locals 0

    .line 343
    iput-object p1, p0, Lcn/mhook/activity/hook/HookActivity$15;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 15

    .line 346
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivity$15;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$fgetadapter(Lcn/mhook/activity/hook/HookActivity;)Lcn/mhook/activity/hook/HookActivityAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcn/mhook/activity/hook/HookActivityAdapter;->isSelectMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 347
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivity$15;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$mexitSelectMode(Lcn/mhook/activity/hook/HookActivity;)V

    .line 349
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivity$15;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$fgetdatas(Lcn/mhook/activity/hook/HookActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 350
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivity$15;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$fgetdatas(Lcn/mhook/activity/hook/HookActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 352
    :cond_1
    invoke-static {}, Lcn/mhook/mhook/contentprovider/jsonCfg;->getAllCfg()Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    .line 353
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v1

    if-lez v1, :cond_3

    .line 354
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 355
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/alibaba/fastjson/JSONObject;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    .line 356
    const-string v2, "config"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    .line 357
    iget-object v3, p0, Lcn/mhook/activity/hook/HookActivity$15;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {v3}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$fgetdatas(Lcn/mhook/activity/hook/HookActivity;)Ljava/util/List;

    move-result-object v3

    new-instance v4, Lcn/mhook/activity/hook/HookActivityItem;

    const-string v5, "appPkg"

    invoke-virtual {v2, v5}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "appName"

    .line 358
    invoke-virtual {v2, v6}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "detail"

    .line 359
    invoke-virtual {v2, v7}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "author"

    .line 360
    invoke-virtual {v2, v8}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string/jumbo v9, "time"

    .line 361
    invoke-virtual {v2, v9}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "appVer"

    .line 362
    invoke-virtual {v2, v10}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "keyStr"

    .line 363
    invoke-virtual {v2, v11}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 364
    const-string v12, "cfgId"

    invoke-virtual {v2, v12}, Lcom/alibaba/fastjson/JSONObject;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_2

    invoke-virtual {v2, v12}, Lcom/alibaba/fastjson/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    const-string v2, ""

    :goto_1
    move-object v12, v2

    const-string v2, "canUse"

    .line 365
    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v13

    const-string v2, "enable"

    .line 366
    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getBoolean(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v14

    invoke-direct/range {v4 .. v14}, Lcn/mhook/activity/hook/HookActivityItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Boolean;)V

    .line 357
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 369
    :cond_3
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivity$15;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$fgetadapter(Lcn/mhook/activity/hook/HookActivity;)Lcn/mhook/activity/hook/HookActivityAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcn/mhook/activity/hook/HookActivityAdapter;->notifyDataSetChanged()V

    .line 370
    iget-object v0, p0, Lcn/mhook/activity/hook/HookActivity$15;->this$0:Lcn/mhook/activity/hook/HookActivity;

    invoke-static {v0}, Lcn/mhook/activity/hook/HookActivity;->-$$Nest$fgetrefreshLayout(Lcn/mhook/activity/hook/HookActivity;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method
