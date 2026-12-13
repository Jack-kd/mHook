.class Lcn/mhook/fragment/page/MKFixPage$3;
.super Ljava/lang/Object;
.source "MKFixPage.java"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/MKFixPage;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/MKFixPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/MKFixPage;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcn/mhook/fragment/page/MKFixPage$3;->this$0:Lcn/mhook/fragment/page/MKFixPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh()V
    .locals 2

    .line 104
    iget-object v0, p0, Lcn/mhook/fragment/page/MKFixPage$3;->this$0:Lcn/mhook/fragment/page/MKFixPage;

    const-string v1, ""

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/MKFixPage;->-$$Nest$minitList(Lcn/mhook/fragment/page/MKFixPage;Ljava/lang/String;)V

    return-void
.end method
