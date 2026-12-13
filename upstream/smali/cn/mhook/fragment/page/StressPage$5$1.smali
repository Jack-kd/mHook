.class Lcn/mhook/fragment/page/StressPage$5$1;
.super Ljava/lang/Object;
.source "StressPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/StressPage$5;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/StressPage$5;

.field final synthetic val$cfgR:Lcom/alibaba/fastjson/JSONObject;

.field final synthetic val$errR:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/StressPage$5;Lcom/alibaba/fastjson/JSONObject;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 197
    iput-object p1, p0, Lcn/mhook/fragment/page/StressPage$5$1;->this$1:Lcn/mhook/fragment/page/StressPage$5;

    iput-object p2, p0, Lcn/mhook/fragment/page/StressPage$5$1;->val$cfgR:Lcom/alibaba/fastjson/JSONObject;

    iput-object p3, p0, Lcn/mhook/fragment/page/StressPage$5$1;->val$errR:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 200
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$5$1;->this$1:Lcn/mhook/fragment/page/StressPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetalive(Lcn/mhook/fragment/page/StressPage;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 203
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$5$1;->this$1:Lcn/mhook/fragment/page/StressPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetrefresh(Lcn/mhook/fragment/page/StressPage;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$5$1;->this$1:Lcn/mhook/fragment/page/StressPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetrefresh(Lcn/mhook/fragment/page/StressPage;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->isRefreshing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 204
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$5$1;->this$1:Lcn/mhook/fragment/page/StressPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fgetrefresh(Lcn/mhook/fragment/page/StressPage;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 206
    :cond_1
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$5$1;->val$cfgR:Lcom/alibaba/fastjson/JSONObject;

    if-nez v0, :cond_2

    .line 207
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$5$1;->this$1:Lcn/mhook/fragment/page/StressPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage$5$1;->this$1:Lcn/mhook/fragment/page/StressPage$5;

    iget-object v1, v1, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    iget-object v2, p0, Lcn/mhook/fragment/page/StressPage$5$1;->val$errR:Ljava/lang/String;

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$merrText(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mshowTip(Lcn/mhook/fragment/page/StressPage;Ljava/lang/String;Z)V

    .line 208
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$5$1;->this$1:Lcn/mhook/fragment/page/StressPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mupdateSubmit(Lcn/mhook/fragment/page/StressPage;)V

    return-void

    .line 211
    :cond_2
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$5$1;->this$1:Lcn/mhook/fragment/page/StressPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    iget-object v1, p0, Lcn/mhook/fragment/page/StressPage$5$1;->val$cfgR:Lcom/alibaba/fastjson/JSONObject;

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$fputcfg(Lcn/mhook/fragment/page/StressPage;Lcom/alibaba/fastjson/JSONObject;)V

    .line 212
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$5$1;->this$1:Lcn/mhook/fragment/page/StressPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mrenderConfig(Lcn/mhook/fragment/page/StressPage;)V

    .line 213
    iget-object v0, p0, Lcn/mhook/fragment/page/StressPage$5$1;->this$1:Lcn/mhook/fragment/page/StressPage$5;

    iget-object v0, v0, Lcn/mhook/fragment/page/StressPage$5;->this$0:Lcn/mhook/fragment/page/StressPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/StressPage;->-$$Nest$mloadTasks(Lcn/mhook/fragment/page/StressPage;)V

    return-void
.end method
