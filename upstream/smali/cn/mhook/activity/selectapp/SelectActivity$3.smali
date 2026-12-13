.class Lcn/mhook/activity/selectapp/SelectActivity$3;
.super Ljava/lang/Object;
.source "SelectActivity.java"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/selectapp/SelectActivity;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/selectapp/SelectActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/selectapp/SelectActivity;)V
    .locals 0

    .line 72
    iput-object p1, p0, Lcn/mhook/activity/selectapp/SelectActivity$3;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh()V
    .locals 2

    .line 75
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity$3;->this$0:Lcn/mhook/activity/selectapp/SelectActivity;

    const-string v1, ""

    invoke-static {v0, v1}, Lcn/mhook/activity/selectapp/SelectActivity;->-$$Nest$minitList(Lcn/mhook/activity/selectapp/SelectActivity;Ljava/lang/String;)V

    return-void
.end method
