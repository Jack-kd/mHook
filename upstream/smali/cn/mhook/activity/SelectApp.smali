.class public Lcn/mhook/activity/SelectApp;
.super Lcom/lxj/xpopup/core/CenterPopupView;
.source "SelectApp.java"


# instance fields
.field private adapter:Lcn/mhook/activity/SelectAppAdapter;

.field private datas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/activity/SelectAppItem;",
            ">;"
        }
    .end annotation
.end field

.field private floatingSearchView:Lcom/arlib/floatingsearchview/FloatingSearchView;

.field private handler:Landroid/os/Handler;

.field private pkg:Ljava/lang/String;

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;


# direct methods
.method static bridge synthetic -$$Nest$fgetadapter(Lcn/mhook/activity/SelectApp;)Lcn/mhook/activity/SelectAppAdapter;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SelectApp;->adapter:Lcn/mhook/activity/SelectAppAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdatas(Lcn/mhook/activity/SelectApp;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SelectApp;->datas:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcn/mhook/activity/SelectApp;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SelectApp;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrefreshLayout(Lcn/mhook/activity/SelectApp;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/SelectApp;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputpkg(Lcn/mhook/activity/SelectApp;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/activity/SelectApp;->pkg:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$minitList(Lcn/mhook/activity/SelectApp;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/SelectApp;->initList(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/core/CenterPopupView;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcn/mhook/activity/SelectApp;->datas:Ljava/util/List;

    return-void
.end method

.method private initList(Ljava/lang/String;)V
    .locals 2

    .line 93
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/SelectApp$4;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/SelectApp$4;-><init>(Lcn/mhook/activity/SelectApp;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 114
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private initListView()V
    .locals 3

    .line 57
    sget v0, Lcn/mhook/mhook/R$id;->bac:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/SelectApp;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$color;->white:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 58
    sget v0, Lcn/mhook/mhook/R$id;->config_recycler_view:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/SelectApp;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcn/mhook/activity/SelectApp;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 59
    sget v0, Lcn/mhook/mhook/R$id;->refresh_layout:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/SelectApp;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcn/mhook/activity/SelectApp;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 60
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcn/mhook/activity/SelectApp;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 61
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 62
    iget-object v2, p0, Lcn/mhook/activity/SelectApp;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 63
    iget-object v0, p0, Lcn/mhook/activity/SelectApp;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 64
    iget-object v0, p0, Lcn/mhook/activity/SelectApp;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    new-instance v1, Lcn/mhook/activity/SelectApp$1;

    invoke-direct {v1, p0}, Lcn/mhook/activity/SelectApp$1;-><init>(Lcn/mhook/activity/SelectApp;)V

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 70
    const-string v0, ""

    invoke-direct {p0, v0}, Lcn/mhook/activity/SelectApp;->initList(Ljava/lang/String;)V

    .line 71
    new-instance v0, Lcn/mhook/activity/SelectAppAdapter;

    sget v1, Lcn/mhook/mhook/R$layout;->select_app_item:I

    iget-object v2, p0, Lcn/mhook/activity/SelectApp;->datas:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Lcn/mhook/activity/SelectAppAdapter;-><init>(ILjava/util/List;)V

    iput-object v0, p0, Lcn/mhook/activity/SelectApp;->adapter:Lcn/mhook/activity/SelectAppAdapter;

    .line 72
    sget v1, Lcn/mhook/mhook/R$id;->appInfoLayout:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/SelectAppAdapter;->addChildClickViewIds([I)V

    .line 73
    iget-object v0, p0, Lcn/mhook/activity/SelectApp;->adapter:Lcn/mhook/activity/SelectAppAdapter;

    new-instance v1, Lcn/mhook/activity/SelectApp$2;

    invoke-direct {v1, p0}, Lcn/mhook/activity/SelectApp$2;-><init>(Lcn/mhook/activity/SelectApp;)V

    invoke-virtual {v0, v1}, Lcn/mhook/activity/SelectAppAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;)V

    .line 81
    iget-object v0, p0, Lcn/mhook/activity/SelectApp;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcn/mhook/activity/SelectApp;->adapter:Lcn/mhook/activity/SelectAppAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 82
    sget v0, Lcn/mhook/mhook/R$id;->floating_search_view:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/SelectApp;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput-object v0, p0, Lcn/mhook/activity/SelectApp;->floatingSearchView:Lcom/arlib/floatingsearchview/FloatingSearchView;

    .line 83
    new-instance v1, Lcn/mhook/activity/SelectApp$3;

    invoke-direct {v1, p0}, Lcn/mhook/activity/SelectApp$3;-><init>(Lcn/mhook/activity/SelectApp;)V

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setOnQueryChangeListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;)V

    return-void
.end method


# virtual methods
.method protected getImplLayoutId()I
    .locals 1

    .line 45
    sget v0, Lcn/mhook/mhook/R$layout;->select_app:I

    return v0
.end method

.method protected getMaxHeight()I
    .locals 2

    .line 135
    invoke-virtual {p0}, Lcn/mhook/activity/SelectApp;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowHeight(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method protected getMaxWidth()I
    .locals 2

    .line 130
    invoke-virtual {p0}, Lcn/mhook/activity/SelectApp;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/lxj/xpopup/util/XPopupUtils;->getWindowHeight(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f7d70a4    # 0.99f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public getPkg()Ljava/lang/String;
    .locals 1

    .line 139
    iget-object v0, p0, Lcn/mhook/activity/SelectApp;->pkg:Ljava/lang/String;

    return-object v0
.end method

.method protected onCreate()V
    .locals 1

    .line 50
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->onCreate()V

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/SelectApp;->handler:Landroid/os/Handler;

    .line 52
    invoke-direct {p0}, Lcn/mhook/activity/SelectApp;->initListView()V

    return-void
.end method

.method protected onDismiss()V
    .locals 0

    .line 124
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->onDismiss()V

    return-void
.end method

.method protected onShow()V
    .locals 0

    .line 119
    invoke-super {p0}, Lcom/lxj/xpopup/core/CenterPopupView;->onShow()V

    return-void
.end method
