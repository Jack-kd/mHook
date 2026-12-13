.class Lcn/mhook/fragment/page/CloudAccountPage$9;
.super Ljava/lang/Object;
.source "CloudAccountPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudAccountPage;->doLogin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudAccountPage;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$pwd:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudAccountPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 284
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudAccountPage$9;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudAccountPage$9;->val$name:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/fragment/page/CloudAccountPage$9;->val$pwd:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 288
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$9;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$9;->val$name:Ljava/lang/String;

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudAccountPage$9;->val$pwd:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcn/mhook/cloud/CloudApi;->login(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Z)Lcom/alibaba/fastjson/JSONObject;

    .line 289
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudAccountPage$9;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudAccountPage$9$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudAccountPage$9$1;-><init>(Lcn/mhook/fragment/page/CloudAccountPage$9;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 302
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudAccountPage$9;->this$0:Lcn/mhook/fragment/page/CloudAccountPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudAccountPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudAccountPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/CloudAccountPage$9$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudAccountPage$9$2;-><init>(Lcn/mhook/fragment/page/CloudAccountPage$9;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
