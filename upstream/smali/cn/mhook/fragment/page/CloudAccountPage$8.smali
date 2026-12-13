.class Lcn/mhook/fragment/page/CloudAccountPage$8;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage;->refreshMe()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudAccountPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage;)V
    .locals 0

    .line 246
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$8;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 250
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$8;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/cloud/CloudApi;->me(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 251
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$8;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/CloudAccountPage$8$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudAccountPage$8$1;-><init>(Lcn/mhook/fragment/page/CloudAccountPage$8;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 264
    :catch_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$8;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudAccountPage$8$2;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudAccountPage$8$2;-><init>(Lcn/mhook/fragment/page/CloudAccountPage$8;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
