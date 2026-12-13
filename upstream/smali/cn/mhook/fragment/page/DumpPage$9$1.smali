.class Lcn/mhook/fragment/page/DumpPage$9$1;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/DumpPage$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/DumpPage$9;

.field final synthetic val$found:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/DumpPage$9;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 454
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$9$1;->this$1:Lcn/mhook/fragment/page/DumpPage$9;

    iput-object p2, p0, Lcn/mhook/fragment/page/DumpPage$9$1;->val$found:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 457
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$9$1;->this$1:Lcn/mhook/fragment/page/DumpPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/DumpPage$9;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgetdatas(Lcn/mhook/fragment/page/DumpPage;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 458
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$9$1;->this$1:Lcn/mhook/fragment/page/DumpPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/DumpPage$9;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgetdatas(Lcn/mhook/fragment/page/DumpPage;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/DumpPage$9$1;->val$found:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 459
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$9$1;->this$1:Lcn/mhook/fragment/page/DumpPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/DumpPage$9;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgetadapter(Lcn/mhook/fragment/page/DumpPage;)Lcn/mhook/activity/dump/DumpAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 460
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$9$1;->this$1:Lcn/mhook/fragment/page/DumpPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/DumpPage$9;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgetadapter(Lcn/mhook/fragment/page/DumpPage;)Lcn/mhook/activity/dump/DumpAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcn/mhook/activity/dump/DumpAdapter;->notifyDataSetChanged()V

    .line 462
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$9$1;->this$1:Lcn/mhook/fragment/page/DumpPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/DumpPage$9;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgetrefreshLayout(Lcn/mhook/fragment/page/DumpPage;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 463
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$9$1;->this$1:Lcn/mhook/fragment/page/DumpPage$9;

    iget-object v0, v0, Lcn/mhook/fragment/page/DumpPage$9;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$fgetrefreshLayout(Lcn/mhook/fragment/page/DumpPage;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    :cond_1
    return-void
.end method
