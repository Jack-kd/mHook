.class Lcn/mhook/fragment/page/StressPage$12$1;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/StressPage$12;

.field final synthetic val$dR:Lcom/alibaba/fastjson/JSONObject;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage$12;Lcom/alibaba/fastjson/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 642
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$12$1;->this$1:Lcn/mhook/fragment/page/StressPage$12;

    iput-object p2, p0, Lcn/mhook/fragment/page/StressPage$12$1;->val$dR:Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 645
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$12$1;->this$1:Lcn/mhook/fragment/page/StressPage$12;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$12;->this$0:Lcn/mhook/fragment/page/StressPage;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fputloadingTasks(Lcn/mhook/fragment/page/StressPage;Z)V

    .line 646
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$12$1;->this$1:Lcn/mhook/fragment/page/StressPage$12;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$12;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetalive(Lcn/mhook/fragment/page/StressPage;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 649
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$12$1;->this$1:Lcn/mhook/fragment/page/StressPage$12;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$12;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetrefresh(Lcn/mhook/fragment/page/StressPage;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$12$1;->this$1:Lcn/mhook/fragment/page/StressPage$12;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$12;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetrefresh(Lcn/mhook/fragment/page/StressPage;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->isRefreshing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 650
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$12$1;->this$1:Lcn/mhook/fragment/page/StressPage$12;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$12;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetrefresh(Lcn/mhook/fragment/page/StressPage;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 652
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$12$1;->this$1:Lcn/mhook/fragment/page/StressPage$12;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$12;->this$0:Lcn/mhook/fragment/page/StressPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage$12$1;->val$dR:Lcom/alibaba/fastjson/JSONObject;

    if-nez v1, :cond_2

    const/4 v1, 0x0

    goto :goto_0

    :cond_2
    const-string/jumbo v2, "tasks"

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v1

    :goto_0
    invoke-static {v0, v1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mrenderTasks(Lcn/mhook/fragment/page/StressPage;Lcom/alibaba/fastjson/JSONArray;)V

    return-void
.end method
