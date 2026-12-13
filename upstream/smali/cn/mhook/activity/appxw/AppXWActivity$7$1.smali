.class Lcn/mhook/activity/appxw/AppXWActivity$7$1;
.super Ljava/lang/Object;
.source "AppXWActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppXWActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/appxw/AppXWActivity$7;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppXWActivity$7;)V
    .locals 0

    .line 165
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppXWActivity$7$1;->this$1:Lcn/mhook/activity/appxw/AppXWActivity$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 168
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity$7$1;->this$1:Lcn/mhook/activity/appxw/AppXWActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/appxw/AppXWActivity$7;->this$0:Lcn/mhook/activity/appxw/AppXWActivity;

    invoke-static {v0}, Lcn/mhook/activity/appxw/AppXWActivity;->-$$Nest$fgetadapter(Lcn/mhook/activity/appxw/AppXWActivity;)Lcn/mhook/activity/selectapp/SetectAppAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->notifyDataSetChanged()V

    .line 169
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity$7$1;->this$1:Lcn/mhook/activity/appxw/AppXWActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/appxw/AppXWActivity$7;->this$0:Lcn/mhook/activity/appxw/AppXWActivity;

    invoke-static {v0}, Lcn/mhook/activity/appxw/AppXWActivity;->-$$Nest$fgetrefreshLayout(Lcn/mhook/activity/appxw/AppXWActivity;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method
