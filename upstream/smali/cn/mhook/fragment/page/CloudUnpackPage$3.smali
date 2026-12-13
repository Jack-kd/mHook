.class Lcn/mhook/fragment/page/CloudUnpackPage$3;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage;->loadDevice()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudUnpackPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 155
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->me(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 156
    const-string v1, "device"

    invoke-virtual {v0, v1}, Lcom/alibaba/fastjson/JSONObject;->getJSONObject(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1

    .line 157
    iget-object v2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;

    invoke-direct {v3, p0, v1, v0}, Lcn/mhook/fragment/page/CloudUnpackPage$3$1;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage$3;Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 175
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$3;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/CloudUnpackPage$3$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudUnpackPage$3$2;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage$3;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
