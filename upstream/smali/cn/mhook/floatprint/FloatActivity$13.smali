.class Lcn/mhook/floatprint/FloatActivity$13;
.super Ljava/lang/Object;
.source "FloatActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/floatprint/FloatActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/floatprint/FloatActivity;


# direct methods
.method constructor <init>(Lcn/mhook/floatprint/FloatActivity;)V
    .locals 0

    .line 304
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity$13;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 307
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity$13;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v0}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgethandler(Lcn/mhook/floatprint/FloatActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 309
    :try_start_0
    invoke-static {}, Lcom/tamsiree/rxkit/RxTool;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/floatprint/FloatActivity$13;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgetendId(Lcn/mhook/floatprint/FloatActivity;)I

    move-result v1

    invoke-static {v0, v1}, Lcn/mhook/mhook/contentprovider/PrintData;->getData(Landroid/content/Context;I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 310
    const-string v1, "endId"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getIntValue(Ljava/lang/String;)I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_1

    .line 314
    :cond_0
    iget-object v2, p0, Lcn/mhook/floatprint/FloatActivity$13;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v2, v1}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fputendId(Lcn/mhook/floatprint/FloatActivity;I)V

    .line 315
    const-string v1, "msg"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v0

    .line 316
    invoke-virtual {v0}, Lcom/alibaba/fastjson/JSONArray;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 317
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/alibaba/fastjson/JSON;->parseObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    .line 318
    iget-object v2, p0, Lcn/mhook/floatprint/FloatActivity$13;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v2}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgetdatas(Lcn/mhook/floatprint/FloatActivity;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Lcn/mhook/floatprint/log/FloatPrintLogItem;

    const/4 v4, 0x1

    invoke-static {v1, v4}, Lcom/alibaba/fastjson/JSONObject;->toJSONString(Ljava/lang/Object;Z)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Lcn/mhook/floatprint/log/FloatPrintLogItem;-><init>(Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 320
    :cond_1
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity$13;->this$0:Lcn/mhook/floatprint/FloatActivity;

    invoke-static {v0}, Lcn/mhook/floatprint/FloatActivity;->-$$Nest$fgethandler(Lcn/mhook/floatprint/FloatActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/floatprint/FloatActivity$13$1;

    invoke-direct {v1, p0}, Lcn/mhook/floatprint/FloatActivity$13$1;-><init>(Lcn/mhook/floatprint/FloatActivity$13;)V

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_1
    return-void
.end method
