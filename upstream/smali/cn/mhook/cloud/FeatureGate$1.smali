.class Lcn/mhook/cloud/FeatureGate$1;
.super Ljava/lang/Object;
.source "FeatureGate.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/cloud/FeatureGate;->refreshAsync(Landroid/content/Context;ZLjava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$done:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 320
    iput-object p1, p0, Lcn/mhook/cloud/FeatureGate$1;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcn/mhook/cloud/FeatureGate$1;->val$done:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const/4 v0, 0x0

    .line 325
    :try_start_0
    iget-object v1, p0, Lcn/mhook/cloud/FeatureGate$1;->val$ctx:Landroid/content/Context;

    invoke-static {v1}, Lcn/mhook/cloud/FeatureGate;->-$$Nest$smsp(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "etag"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-object v1, v0

    .line 330
    :goto_0
    :try_start_1
    iget-object v2, p0, Lcn/mhook/cloud/FeatureGate$1;->val$ctx:Landroid/content/Context;

    invoke-static {v2, v1}, Lcn/mhook/cloud/CloudApi;->features(Landroid/content/Context;Ljava/lang/String;)Lcn/mhook/cloud/CloudApi$Resp;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 334
    iget v2, v0, Lcn/mhook/cloud/CloudApi$Resp;->code:I

    const/16 v3, 0x130

    if-ne v2, v3, :cond_0

    .line 335
    iget-object v0, p0, Lcn/mhook/cloud/FeatureGate$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lcn/mhook/cloud/FeatureGate;->-$$Nest$smtouch(Landroid/content/Context;)V

    .line 336
    iget-object v0, p0, Lcn/mhook/cloud/FeatureGate$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lcn/mhook/cloud/FeatureGate;->-$$Nest$smclearBackoff(Landroid/content/Context;)V

    goto :goto_1

    :cond_0
    if-eqz v0, :cond_1

    .line 338
    iget-boolean v2, v0, Lcn/mhook/cloud/CloudApi$Resp;->ok:Z

    if-eqz v2, :cond_1

    iget-object v2, v0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    if-eqz v2, :cond_1

    .line 339
    iget-object v2, p0, Lcn/mhook/cloud/FeatureGate$1;->val$ctx:Landroid/content/Context;

    iget-object v3, v0, Lcn/mhook/cloud/CloudApi$Resp;->json:Lcom/alibaba/fastjson/JSONObject;

    iget-object v0, v0, Lcn/mhook/cloud/CloudApi$Resp;->etag:Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lcn/mhook/cloud/FeatureGate;->-$$Nest$smsave(Landroid/content/Context;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)Z

    move-result v0

    .line 340
    iget-object v2, p0, Lcn/mhook/cloud/FeatureGate$1;->val$ctx:Landroid/content/Context;

    invoke-static {v2}, Lcn/mhook/cloud/FeatureGate;->-$$Nest$smclearBackoff(Landroid/content/Context;)V

    goto :goto_2

    .line 342
    :cond_1
    iget-object v0, p0, Lcn/mhook/cloud/FeatureGate$1;->val$ctx:Landroid/content/Context;

    invoke-static {v0}, Lcn/mhook/cloud/FeatureGate;->-$$Nest$smbackoff(Landroid/content/Context;)V

    :goto_1
    move v0, v1

    .line 345
    :goto_2
    invoke-static {v1}, Lcn/mhook/cloud/FeatureGate;->-$$Nest$sfputloading(Z)V

    .line 346
    iget-object v1, p0, Lcn/mhook/cloud/FeatureGate$1;->val$done:Ljava/lang/Runnable;

    if-eqz v1, :cond_2

    .line 347
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 348
    new-instance v2, Lcn/mhook/cloud/FeatureGate$1$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/cloud/FeatureGate$1$1;-><init>(Lcn/mhook/cloud/FeatureGate$1;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_2
    return-void
.end method
