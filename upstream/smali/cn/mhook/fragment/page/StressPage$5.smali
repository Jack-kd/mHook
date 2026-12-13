.class Lcn/mhook/fragment/page/StressPage$5;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage;->loadConfig()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/StressPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x0

    .line 191
    :try_start_0
    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/StressPage;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/cloud/CloudApi;->stressConfig(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 193
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string/jumbo v1, "\u52a0\u8f7d\u5931\u8d25"

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 197
    :goto_0
    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/StressPage;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcn/mhook/fragment/page/StressPage$5$1;

    invoke-direct {v3, p0, v0, v1}, Lcn/mhook/fragment/page/StressPage$5$1;-><init>(Lcn/mhook/fragment/page/StressPage$5;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
