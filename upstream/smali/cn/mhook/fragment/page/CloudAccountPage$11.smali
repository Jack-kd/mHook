.class Lcn/mhook/fragment/page/CloudAccountPage$11;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage;->doRedeem()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudAccountPage;

.field final synthetic val$code:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 394
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$11;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudAccountPage$11;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 398
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$11;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$11;->val$code:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/cloud/CloudApi;->redeem(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 399
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$11;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/CloudAccountPage$11$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudAccountPage$11$1;-><init>(Lcn/mhook/fragment/page/CloudAccountPage$11;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 410
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$11;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/CloudAccountPage$11$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudAccountPage$11$2;-><init>(Lcn/mhook/fragment/page/CloudAccountPage$11;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
