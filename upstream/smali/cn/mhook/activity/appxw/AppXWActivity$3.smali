.class Lcn/mhook/activity/appxw/AppXWActivity$3;
.super Ljava/lang/Object;
.source "AppXWActivity.java"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/appxw/AppXWActivity;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/appxw/AppXWActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/appxw/AppXWActivity;)V
    .locals 0

    .line 73
    iput-object p1, p0, Lcn/mhook/activity/appxw/AppXWActivity$3;->this$0:Lcn/mhook/activity/appxw/AppXWActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh()V
    .locals 2

    .line 76
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity$3;->this$0:Lcn/mhook/activity/appxw/AppXWActivity;

    const-string v1, ""

    invoke-static {v0, v1}, Lcn/mhook/activity/appxw/AppXWActivity;->-$$Nest$minitList(Lcn/mhook/activity/appxw/AppXWActivity;Ljava/lang/String;)V

    return-void
.end method
