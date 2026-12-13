.class Lcn/mhook/activity/mkfix/MKFixActivity$3;
.super Ljava/lang/Object;
.source "MKFixActivity.java"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/mkfix/MKFixActivity;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/mkfix/MKFixActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/mkfix/MKFixActivity;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcn/mhook/activity/mkfix/MKFixActivity$3;->this$0:Lcn/mhook/activity/mkfix/MKFixActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh()V
    .locals 2

    .line 81
    iget-object v0, p0, Lcn/mhook/activity/mkfix/MKFixActivity$3;->this$0:Lcn/mhook/activity/mkfix/MKFixActivity;

    const-string v1, ""

    invoke-static {v0, v1}, Lcn/mhook/activity/mkfix/MKFixActivity;->-$$Nest$minitList(Lcn/mhook/activity/mkfix/MKFixActivity;Ljava/lang/String;)V

    return-void
.end method
