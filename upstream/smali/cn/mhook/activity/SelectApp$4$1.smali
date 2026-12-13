.class Lcn/mhook/activity/SelectApp$4$1;
.super Ljava/lang/Object;
.source "SelectApp.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SelectApp$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/SelectApp$4;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SelectApp$4;)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcn/mhook/activity/SelectApp$4$1;->this$1:Lcn/mhook/activity/SelectApp$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 109
    iget-object v0, p0, Lcn/mhook/activity/SelectApp$4$1;->this$1:Lcn/mhook/activity/SelectApp$4;

    iget-object v0, v0, Lcn/mhook/activity/SelectApp$4;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-static {v0}, Lcn/mhook/activity/SelectApp;->-$$Nest$fgetadapter(Lcn/mhook/activity/SelectApp;)Lcn/mhook/activity/SelectAppAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcn/mhook/activity/SelectAppAdapter;->notifyDataSetChanged()V

    .line 110
    iget-object v0, p0, Lcn/mhook/activity/SelectApp$4$1;->this$1:Lcn/mhook/activity/SelectApp$4;

    iget-object v0, v0, Lcn/mhook/activity/SelectApp$4;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-static {v0}, Lcn/mhook/activity/SelectApp;->-$$Nest$fgetrefreshLayout(Lcn/mhook/activity/SelectApp;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method
