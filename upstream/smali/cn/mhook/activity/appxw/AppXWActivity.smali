.class public Lcn/mhook/activity/appxw/AppXWActivity;
.super Landroid/app/Activity;
.source "AppXWActivity.java"


# instance fields
.field private adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

.field private datas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/activity/selectapp/SelectAppItem;",
            ">;"
        }
    .end annotation
.end field

.field private floatingSearchView:Lcom/arlib/floatingsearchview/FloatingSearchView;

.field private handler:Landroid/os/Handler;

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;


# direct methods
.method static bridge synthetic -$$Nest$fgetadapter(Lcn/mhook/activity/appxw/AppXWActivity;)Lcn/mhook/activity/selectapp/SetectAppAdapter;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdatas(Lcn/mhook/activity/appxw/AppXWActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->datas:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcn/mhook/activity/appxw/AppXWActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrefreshLayout(Lcn/mhook/activity/appxw/AppXWActivity;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minitList(Lcn/mhook/activity/appxw/AppXWActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/appxw/AppXWActivity;->initList(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->datas:Ljava/util/List;

    return-void
.end method

.method private initList(Ljava/lang/String;)V
    .locals 2

    .line 142
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/appxw/AppXWActivity$7;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/appxw/AppXWActivity$7;-><init>(Lcn/mhook/activity/appxw/AppXWActivity;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 173
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private initListView()V
    .locals 4

    .line 67
    sget v0, Lcn/mhook/mhook/R$id;->config_recycler_view:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/appxw/AppXWActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 68
    sget v0, Lcn/mhook/mhook/R$id;->refresh_layout:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/appxw/AppXWActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 69
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 70
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 71
    iget-object v2, p0, Lcn/mhook/activity/appxw/AppXWActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 72
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 73
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    new-instance v1, Lcn/mhook/activity/appxw/AppXWActivity$3;

    invoke-direct {v1, p0}, Lcn/mhook/activity/appxw/AppXWActivity$3;-><init>(Lcn/mhook/activity/appxw/AppXWActivity;)V

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 79
    const-string v0, ""

    invoke-direct {p0, v0}, Lcn/mhook/activity/appxw/AppXWActivity;->initList(Ljava/lang/String;)V

    .line 80
    new-instance v0, Lcn/mhook/activity/selectapp/SetectAppAdapter;

    sget v1, Lcn/mhook/mhook/R$layout;->activity_xw_item:I

    iget-object v2, p0, Lcn/mhook/activity/appxw/AppXWActivity;->datas:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Lcn/mhook/activity/selectapp/SetectAppAdapter;-><init>(ILjava/util/List;)V

    iput-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

    .line 81
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$layout;->view_empty:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->setEmptyView(Landroid/view/View;)V

    .line 82
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

    sget v1, Lcn/mhook/mhook/R$id;->appInfoItem:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->addChildClickViewIds([I)V

    .line 83
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

    sget v1, Lcn/mhook/mhook/R$id;->appInfoItem:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->addChildLongClickViewIds([I)V

    .line 84
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

    new-instance v1, Lcn/mhook/activity/appxw/AppXWActivity$4;

    invoke-direct {v1, p0}, Lcn/mhook/activity/appxw/AppXWActivity$4;-><init>(Lcn/mhook/activity/appxw/AppXWActivity;)V

    invoke-virtual {v0, v1}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;)V

    .line 92
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

    new-instance v1, Lcn/mhook/activity/appxw/AppXWActivity$5;

    invoke-direct {v1, p0}, Lcn/mhook/activity/appxw/AppXWActivity$5;-><init>(Lcn/mhook/activity/appxw/AppXWActivity;)V

    invoke-virtual {v0, v1}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->setOnItemChildLongClickListener(Lcom/chad/library/adapter/base/listener/OnItemChildLongClickListener;)V

    .line 112
    iget-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcn/mhook/activity/appxw/AppXWActivity;->adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 113
    sget v0, Lcn/mhook/mhook/R$id;->floating_search_view:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/appxw/AppXWActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput-object v0, p0, Lcn/mhook/activity/appxw/AppXWActivity;->floatingSearchView:Lcom/arlib/floatingsearchview/FloatingSearchView;

    .line 114
    new-instance v1, Lcn/mhook/activity/appxw/AppXWActivity$6;

    invoke-direct {v1, p0}, Lcn/mhook/activity/appxw/AppXWActivity$6;-><init>(Lcn/mhook/activity/appxw/AppXWActivity;)V

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setOnQueryChangeListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 124
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x2330

    if-ne p1, v0, :cond_2

    const/4 p1, -0x1

    if-ne p2, p1, :cond_2

    .line 126
    const-string p1, "pkg"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 127
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p3, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "/Setting.json"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 128
    invoke-static {p1}, Lcom/tamsiree/rxkit/RxFileTool;->fileExists(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 129
    const-string/jumbo p1, "\u5df2\u6dfb\u52a0\u8be5\u5e94\u7528"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 131
    :cond_0
    const-string/jumbo p2, "{}"

    const/4 p3, 0x0

    invoke-static {p1, p2, p3}, Lcom/tamsiree/rxkit/RxFileTool;->writeFileFromString(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 132
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 133
    const-string p1, ""

    invoke-direct {p0, p1}, Lcn/mhook/activity/appxw/AppXWActivity;->initList(Ljava/lang/String;)V

    return-void

    .line 135
    :cond_1
    const-string/jumbo p1, "\u6dfb\u52a0\u5931\u8d25\uff1a\u5e94\u7528\u884c\u4e3a\u63a7\u5236\u9700\u8981 root \u6743\u9650\u5199\u5165 /data/mHook\uff0c\u5f53\u524d\u8bbe\u5907\u4f3c\u4e4e\u672a\u6388\u4e88 root"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 46
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 47
    sget p1, Lcn/mhook/mhook/R$layout;->activity_app_xw:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/appxw/AppXWActivity;->setContentView(I)V

    .line 48
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcn/mhook/activity/appxw/AppXWActivity;->handler:Landroid/os/Handler;

    .line 49
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/appxw/AppXWActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/appxw/AppXWActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/appxw/AppXWActivity$1;-><init>(Lcn/mhook/activity/appxw/AppXWActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 55
    sget p1, Lcn/mhook/mhook/R$id;->btn_add:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/appxw/AppXWActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/appxw/AppXWActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/appxw/AppXWActivity$2;-><init>(Lcn/mhook/activity/appxw/AppXWActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    invoke-direct {p0}, Lcn/mhook/activity/appxw/AppXWActivity;->initListView()V

    return-void
.end method
