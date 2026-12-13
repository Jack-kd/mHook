.class Lcn/mhook/fragment/page/StressPage$12;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage;->loadTasks()V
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

    .line 633
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$12;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 638
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$12;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/StressPage;)Landroid/app/Activity;

    move-result-object v0

    const/16 v1, 0x14

    invoke-static {v0, v1}, Lcn/mhook/cloud/CloudApi;->stressList(Landroid/content/Context;I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 642
    :goto_0
    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage$12;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/StressPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/StressPage$12$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/StressPage$12$1;-><init>(Lcn/mhook/fragment/page/StressPage$12;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
