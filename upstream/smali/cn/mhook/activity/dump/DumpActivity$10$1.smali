.class Lcn/mhook/activity/dump/DumpActivity$10$1;
.super Ljava/lang/Object;
.source "DumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/dump/DumpActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/dump/DumpActivity$10;


# direct methods
.method constructor <init>(Lcn/mhook/activity/dump/DumpActivity$10;)V
    .locals 0

    .line 391
    iput-object p1, p0, Lcn/mhook/activity/dump/DumpActivity$10$1;->this$1:Lcn/mhook/activity/dump/DumpActivity$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 394
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity$10$1;->this$1:Lcn/mhook/activity/dump/DumpActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/dump/DumpActivity$10;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$fgetadapter(Lcn/mhook/activity/dump/DumpActivity;)Lcn/mhook/activity/dump/DumpAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcn/mhook/activity/dump/DumpAdapter;->notifyDataSetChanged()V

    .line 395
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity$10$1;->this$1:Lcn/mhook/activity/dump/DumpActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/dump/DumpActivity$10;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-static {v0}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$fgetrefreshLayout(Lcn/mhook/activity/dump/DumpActivity;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method
