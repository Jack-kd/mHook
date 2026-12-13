.class Lcn/mhook/fragment/page/ForumPage$1;
.super Ljava/lang/Object;
.source "ForumPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/ForumPage;->prepareLogin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/ForumPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/ForumPage;)V
    .locals 0

    .line 136
    iput-object p1, p0, Lcn/mhook/fragment/page/ForumPage$1;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 139
    const-string v0, ""

    .line 141
    :try_start_0
    iget-object v1, p0, Lcn/mhook/fragment/page/ForumPage$1;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/ForumPage;)Landroid/app/Activity;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/cloud/ForumApi;->token(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    .line 142
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcn/mhook/fragment/page/ForumPage$1;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/ForumPage;)Landroid/app/Activity;

    move-result-object v2

    .line 143
    invoke-static {v2}, Lcn/mhook/cloud/ForumApi;->currentUser(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 145
    :cond_0
    iget-object v2, p0, Lcn/mhook/fragment/page/ForumPage$1;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/ForumPage;)Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2}, Lcn/mhook/cloud/ForumApi;->forumLogin(Landroid/content/Context;)Lcom/alibaba/fastjson/JSONObject;

    .line 146
    iget-object v2, p0, Lcn/mhook/fragment/page/ForumPage$1;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/ForumPage;)Landroid/app/Activity;

    move-result-object v2

    invoke-static {v2}, Lcn/mhook/cloud/ForumApi;->token(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_0
    move-object v1, v0

    :catchall_1
    :goto_0
    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 151
    :goto_1
    iget-object v1, p0, Lcn/mhook/fragment/page/ForumPage$1;->this$0:Lcn/mhook/fragment/page/ForumPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/ForumPage;->-$$Nest$fgetui(Lcn/mhook/fragment/page/ForumPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/ForumPage$1$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/ForumPage$1$1;-><init>(Lcn/mhook/fragment/page/ForumPage$1;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
