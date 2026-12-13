.class Lcn/mhook/fragment/page/CloudAccountPage$7;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage;->doRedeemVip()V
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

    .line 200
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudAccountPage$7;->val$code:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const/4 v0, 0x0

    .line 206
    :try_start_0
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudAccountPage$7;->val$code:Ljava/lang/String;

    invoke-static {v1, v2}, Lcn/mhook/cloud/CloudApi;->vipRedeem(Landroid/content/Context;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 208
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string/jumbo v1, "\u5151\u6362\u5931\u8d25"

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 212
    :goto_0
    iget-object v2, p0, Lcn/mhook/fragment/page/CloudAccountPage$7;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcn/mhook/fragment/page/CloudAccountPage$7$1;

    invoke-direct {v3, p0, v0, v1}, Lcn/mhook/fragment/page/CloudAccountPage$7$1;-><init>(Lcn/mhook/fragment/page/CloudAccountPage$7;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
