.class Lcn/mhook/fragment/page/MKFixPage$7$1;
.super Ljava/lang/Object;
.source "MKFixPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/MKFixPage$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/fragment/page/MKFixPage$7;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/MKFixPage$7;)V
    .locals 0

    .line 209
    iput-object p1, p0, Lcn/mhook/fragment/page/MKFixPage$7$1;->this$1:Lcn/mhook/fragment/page/MKFixPage$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 212
    iget-object v0, p0, Lcn/mhook/fragment/page/MKFixPage$7$1;->this$1:Lcn/mhook/fragment/page/MKFixPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/MKFixPage$7;->this$0:Lcn/mhook/fragment/page/MKFixPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/MKFixPage;->-$$Nest$fgetadapter(Lcn/mhook/fragment/page/MKFixPage;)Lcn/mhook/activity/selectapp/SetectAppAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->notifyDataSetChanged()V

    .line 213
    iget-object v0, p0, Lcn/mhook/fragment/page/MKFixPage$7$1;->this$1:Lcn/mhook/fragment/page/MKFixPage$7;

    iget-object v0, v0, Lcn/mhook/fragment/page/MKFixPage$7;->this$0:Lcn/mhook/fragment/page/MKFixPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/MKFixPage;->-$$Nest$fgetrefreshLayout(Lcn/mhook/fragment/page/MKFixPage;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    return-void
.end method
