.class Lcn/mhook/fragment/page/CloudRegisterPage$7;
.super Ljava/lang/Object;
.source "CloudRegisterPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudRegisterPage;->doRegister()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

.field final synthetic val$code:Ljava/lang/String;

.field final synthetic val$name:Ljava/lang/String;

.field final synthetic val$pwd:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudRegisterPage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 255
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->val$code:Ljava/lang/String;

    iput-object p3, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->val$name:Ljava/lang/String;

    iput-object p4, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->val$pwd:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 259
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudRegisterPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->val$code:Ljava/lang/String;

    iget-object v2, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->val$name:Ljava/lang/String;

    iget-object v3, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->val$pwd:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcn/mhook/cloud/CloudApi;->register(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    .line 260
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudRegisterPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/CloudRegisterPage$7$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/CloudRegisterPage$7$1;-><init>(Lcn/mhook/fragment/page/CloudRegisterPage$7;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 272
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudRegisterPage$7;->this$0:Lcn/mhook/fragment/page/CloudRegisterPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudRegisterPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudRegisterPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/CloudRegisterPage$7$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudRegisterPage$7$2;-><init>(Lcn/mhook/fragment/page/CloudRegisterPage$7;Ljava/lang/Exception;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
