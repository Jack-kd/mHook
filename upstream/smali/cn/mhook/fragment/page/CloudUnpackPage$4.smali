.class Lcn/mhook/fragment/page/CloudUnpackPage$4;
.super Ljava/lang/Object;
.source "CloudUnpackPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/CloudUnpackPage;->loadTasks()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/CloudUnpackPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/CloudUnpackPage;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$4;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 192
    :try_start_0
    iget-object v0, p0, Lcn/mhook/fragment/page/CloudUnpackPage$4;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/app/Activity;

    move-result-object v0

    const/16 v1, 0x32

    invoke-static {v0, v1}, Lcn/mhook/cloud/CloudApi;->tasks(Landroid/content/Context;I)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v0

    .line 193
    iget-object v1, p0, Lcn/mhook/fragment/page/CloudUnpackPage$4;->this$0:Lcn/mhook/fragment/page/CloudUnpackPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/CloudUnpackPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/CloudUnpackPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/CloudUnpackPage$4$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/CloudUnpackPage$4$1;-><init>(Lcn/mhook/fragment/page/CloudUnpackPage$4;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
