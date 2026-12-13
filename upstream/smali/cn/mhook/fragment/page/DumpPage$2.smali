.class Lcn/mhook/fragment/page/DumpPage$2;
.super Ljava/lang/Object;
.source "DumpPage.java"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/DumpPage;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/DumpPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/DumpPage;)V
    .locals 0

    .line 96
    iput-object p1, p0, Lcn/mhook/fragment/page/DumpPage$2;->this$0:Lcn/mhook/fragment/page/DumpPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh()V
    .locals 2

    .line 99
    iget-object v0, p0, Lcn/mhook/fragment/page/DumpPage$2;->this$0:Lcn/mhook/fragment/page/DumpPage;

    const-string v1, ""

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/DumpPage;->-$$Nest$minitList(Lcn/mhook/fragment/page/DumpPage;Ljava/lang/String;)V

    return-void
.end method
