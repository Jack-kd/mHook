.class Lcn/mhook/fragment/page/StressPage$10;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage;->submit()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/StressPage;

.field final synthetic val$body:Ljava/lang/String;

.field final synthetic val$confirm:Ljava/lang/String;

.field final synthetic val$cookie:Ljava/lang/String;

.field final synthetic val$m:Ljava/lang/String;

.field final synthetic val$t:I

.field final synthetic val$url:Ljava/lang/String;

.field final synthetic val$verify:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 568
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/StressPage$10;->val$m:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/fragment/page/StressPage$10;->val$url:Ljava/lang/String;

    iput p4, p0, Lcn/mhook/fragment/page/StressPage$10;->val$t:I

    iput-object p5, p0, Lcn/mhook/fragment/page/StressPage$10;->val$confirm:Ljava/lang/String;

    iput-object p6, p0, Lcn/mhook/fragment/page/StressPage$10;->val$body:Ljava/lang/String;

    iput-object p7, p0, Lcn/mhook/fragment/page/StressPage$10;->val$cookie:Ljava/lang/String;

    iput-object p8, p0, Lcn/mhook/fragment/page/StressPage$10;->val$verify:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    const/4 v1, 0x0

    .line 574
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/StressPage;)Landroid/app/Activity;

    move-result-object v2

    iget-object v3, p0, Lcn/mhook/fragment/page/StressPage$10;->val$m:Ljava/lang/String;

    iget-object v4, p0, Lcn/mhook/fragment/page/StressPage$10;->val$url:Ljava/lang/String;

    iget v5, p0, Lcn/mhook/fragment/page/StressPage$10;->val$t:I

    iget-object v6, p0, Lcn/mhook/fragment/page/StressPage$10;->val$confirm:Ljava/lang/String;

    iget-object v7, p0, Lcn/mhook/fragment/page/StressPage$10;->val$body:Ljava/lang/String;

    iget-object v8, p0, Lcn/mhook/fragment/page/StressPage$10;->val$cookie:Ljava/lang/String;

    iget-object v9, p0, Lcn/mhook/fragment/page/StressPage$10;->val$verify:Ljava/lang/String;

    invoke-static/range {v2 .. v9}, Lcn/mhook/cloud/CloudApi;->stressCreate(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v10, v1

    move-object v1, v0

    move-object v0, v10

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 576
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    const-string/jumbo v0, "\u521b\u5efa\u5931\u8d25"

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 580
    :goto_0
    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage$10;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/StressPage;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcn/mhook/fragment/page/StressPage$10$1;

    invoke-direct {v3, p0, v1, v0}, Lcn/mhook/fragment/page/StressPage$10$1;-><init>(Lcn/mhook/fragment/page/StressPage$10;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
