.class Lcn/mhook/activity/selectapp/SelectActivity$6$1;
.super Ljava/lang/Object;
.source "SelectActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/selectapp/SelectActivity$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/selectapp/SelectActivity$6;

.field final synthetic val$newData:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/activity/selectapp/SelectActivity$6;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lcn/mhook/activity/selectapp/SelectActivity$6$1;->this$1:Lcn/mhook/activity/selectapp/SelectActivity$6;

    iput-object p2, p0, Lcn/mhook/activity/selectapp/SelectActivity$6$1;->val$newData:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 149
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity$6$1;->this$1:Lcn/mhook/activity/selectapp/SelectActivity$6;

    iget v0, v0, Lcn/mhook/activity/selectapp/SelectActivity$6;->val$seq:I

    iget-object v1, p0, Lcn/mhook/activity/selectapp/SelectActivity$6$1;->this$1:Lcn/mhook/activity/selectapp/SelectActivity$6;

    iget-object v1, v1, Lcn/mhook/activity/selectapp/SelectActivity$6;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-static {v1}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$fgetloadSeq(Lcn/mhook/activity/selectapp/SelectActivity;)I

    move-result v1

    if-eq v0, v1, :cond_0

    return-void

    .line 150
    :cond_0
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity$6$1;->this$1:Lcn/mhook/activity/selectapp/SelectActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/selectapp/SelectActivity$6;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-static {v0}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$fgetdatas(Lcn/mhook/activity/selectapp/SelectActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 151
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity$6$1;->this$1:Lcn/mhook/activity/selectapp/SelectActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/selectapp/SelectActivity$6;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-static {v0}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$fgetdatas(Lcn/mhook/activity/selectapp/SelectActivity;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/selectapp/SelectActivity$6$1;->val$newData:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 152
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity$6$1;->this$1:Lcn/mhook/activity/selectapp/SelectActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/selectapp/SelectActivity$6;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-static {v0}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$fgetadapter(Lcn/mhook/activity/selectapp/SelectActivity;)Lcn/mhook/activity/selectapp/SetectAppAdapter;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity$6$1;->this$1:Lcn/mhook/activity/selectapp/SelectActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/selectapp/SelectActivity$6;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-static {v0}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$fgetadapter(Lcn/mhook/activity/selectapp/SelectActivity;)Lcn/mhook/activity/selectapp/SetectAppAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->notifyDataSetChanged()V

    .line 153
    :cond_1
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity$6$1;->this$1:Lcn/mhook/activity/selectapp/SelectActivity$6;

    iget-object v0, v0, Lcn/mhook/activity/selectapp/SelectActivity$6;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-static {v0}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$fgetrefreshLayout(Lcn/mhook/activity/selectapp/SelectActivity;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method
