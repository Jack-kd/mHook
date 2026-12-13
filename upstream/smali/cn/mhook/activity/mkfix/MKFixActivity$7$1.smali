.class Lcn/mhook/activity/mkfix/MKFixActivity$7$1;
.super Ljava/lang/Object;
.source "MKFixActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/mkfix/MKFixActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/mkfix/MKFixActivity$7;


# direct methods
.method constructor <init>(Lcn/mhook/activity/mkfix/MKFixActivity$7;)V
    .locals 0

    .line 188
    iput-object p1, p0, Lcn/mhook/activity/mkfix/MKFixActivity$7$1;->this$1:Lcn/mhook/activity/mkfix/MKFixActivity$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 191
    iget-object v0, p0, Lcn/mhook/activity/mkfix/MKFixActivity$7$1;->this$1:Lcn/mhook/activity/mkfix/MKFixActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/mkfix/MKFixActivity$7;->this$0:Lcn/mhook/activity/mkfix/MKFixActivity;

    invoke-static {v0}, Lcn/mhook/activity/mkfix/MKFixActivity;->-$$Nest$fgetadapter(Lcn/mhook/activity/mkfix/MKFixActivity;)Lcn/mhook/activity/selectapp/SetectAppAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->notifyDataSetChanged()V

    .line 192
    iget-object v0, p0, Lcn/mhook/activity/mkfix/MKFixActivity$7$1;->this$1:Lcn/mhook/activity/mkfix/MKFixActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/mkfix/MKFixActivity$7;->this$0:Lcn/mhook/activity/mkfix/MKFixActivity;

    invoke-static {v0}, Lcn/mhook/activity/mkfix/MKFixActivity;->-$$Nest$fgetrefreshLayout(Lcn/mhook/activity/mkfix/MKFixActivity;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method
