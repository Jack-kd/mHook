.class Lcn/mhook/activity/dump/DumpActivity$3;
.super Ljava/lang/Object;
.source "DumpActivity.java"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/dump/DumpActivity;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/dump/DumpActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/dump/DumpActivity;)V
    .locals 0

    .line 85
    iput-object p1, p0, Lcn/mhook/activity/dump/DumpActivity$3;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh()V
    .locals 2

    .line 88
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity$3;->this$0:Lcn/mhook/activity/dump/DumpActivity;

    const-string v1, ""

    invoke-static {v0, v1}, Lcn/mhook/activity/dump/DumpActivity;->-$$Nest$minitList(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V

    return-void
.end method
