.class Lcn/mhook/fragment/page/CloudUnpackPage$9;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage;->act(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

.field final synthetic val$id:Ljava/lang/String;

.field final synthetic val$what:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 316
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->val$what:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->val$id:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 320
    :try_start_0
    const-string v0, "cancel"

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->val$what:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 321
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->val$id:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/cloud/CloudApi;->cancelTask(Landroid/content/Context;Ljava/lang/String;)Z

    goto :goto_0

    .line 322
    :cond_0
    const-string v0, "retry"

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->val$what:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 323
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->val$id:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/cloud/CloudApi;->retryTask(Landroid/content/Context;Ljava/lang/String;)Z

    goto :goto_0

    .line 325
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->val$id:Ljava/lang/String;

    invoke-static {v0, v1}, Lcn/mhook/cloud/CloudApi;->deleteTask(Landroid/content/Context;Ljava/lang/String;)Z

    .line 327
    :goto_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$mloadTasks(Lcn/mhook/fragment/page/CloudUnpackPage;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 329
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$9;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/CloudUnpackPage$9$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudUnpackPage$9$1;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage$9;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
