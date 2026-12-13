.class Lcn/mhook/activity/SelectApp$1;
.super Ljava/lang/Object;
.source "SelectApp.java"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SelectApp;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/SelectApp;


# direct methods
.method constructor <init>(Lcn/mhook/activity/SelectApp;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcn/mhook/activity/SelectApp$1;->this$0:Lcn/mhook/activity/SelectApp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh()V
    .locals 2

    .line 67
    iget-object v0, p0, Lcn/mhook/activity/SelectApp$1;->this$0:Lcn/mhook/activity/SelectApp;

    const-string v1, ""

    invoke-static {v0, v1}, Lcn/mhook/activity/SelectApp;->-$$Nest$minitList(Lcn/mhook/activity/SelectApp;Ljava/lang/String;)V

    return-void
.end method
