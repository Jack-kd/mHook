.class Lcn/mhook/fragment/page/HookPage$5;
.super Ljava/lang/Object;
.source "HookPage.java"

# interfaces
.implements Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/HookPage;->initListView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/HookPage;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/HookPage;)V
    .locals 0

    .line 125
    iput-object p1, p0, Lcn/mhook/fragment/page/HookPage$5;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRefresh()V
    .locals 1

    .line 128
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage$5;->this$0:Lcn/mhook/fragment/page/HookPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/HookPage;->-$$Nest$minitList(Lcn/mhook/fragment/page/HookPage;)V

    return-void
.end method
