.class public Lcn/mhook/activity/selectapp/SelectActivity;
.super Landroid/app/Activity;
.source "SelectActivity.java"


# static fields
.field private static final NAME_COMPARATOR:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lcn/mhook/activity/selectapp/SelectAppItem;",
            ">;"
        }
    .end annotation
.end field

.field public static ret:Lcom/alibaba/fastjson/JSONArray;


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

.field private volatile loadSeq:I

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;


# direct methods
.method static bridge synthetic -$$Nest$fgetadapter(Lcn/mhook/activity/selectapp/SelectActivity;)Lcn/mhook/activity/selectapp/SetectAppAdapter;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdatas(Lcn/mhook/activity/selectapp/SelectActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->datas:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcn/mhook/activity/selectapp/SelectActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetloadSeq(Lcn/mhook/activity/selectapp/SelectActivity;)I
    .locals 0

    iget p0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->loadSeq:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrefreshLayout(Lcn/mhook/activity/selectapp/SelectActivity;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minitList(Lcn/mhook/activity/selectapp/SelectActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/selectapp/SelectActivity;->initList(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetNAME_COMPARATOR()Ljava/util/Comparator;
    .locals 1

    sget-object v0, Lcn/mhook/activity/selectapp/SelectActivity;->NAME_COMPARATOR:Ljava/util/Comparator;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 39
    new-instance v0, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    sput-object v0, Lcn/mhook/activity/selectapp/SelectActivity;->ret:Lcom/alibaba/fastjson/JSONArray;

    .line 40
    new-instance v0, Lcn/mhook/activity/selectapp/SelectActivity$1;

    invoke-direct {v0}, Lcn/mhook/activity/selectapp/SelectActivity$1;-><init>()V

    sput-object v0, Lcn/mhook/activity/selectapp/SelectActivity;->NAME_COMPARATOR:Ljava/util/Comparator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 35
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->datas:Ljava/util/List;

    const/4 v0, 0x0

    .line 36
    iput v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->loadSeq:I

    return-void
.end method

.method private initList(Ljava/lang/String;)V
    .locals 3

    .line 104
    iget v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->loadSeq:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->loadSeq:I

    .line 105
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/mhook/activity/selectapp/SelectActivity$6;

    invoke-direct {v2, p0, p1, v0}, Lcn/mhook/activity/selectapp/SelectActivity$6;-><init>(Lcn/mhook/activity/selectapp/SelectActivity;Ljava/lang/String;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 157
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private initListView()V
    .locals 3

    .line 66
    sget v0, Lcn/mhook/mhook/R$id;->config_recycler_view:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/selectapp/SelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 67
    sget v0, Lcn/mhook/mhook/R$id;->refresh_layout:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/selectapp/SelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 68
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 69
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 70
    iget-object v2, p0, Lcn/mhook/activity/selectapp/SelectActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 71
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 72
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    new-instance v1, Lcn/mhook/activity/selectapp/SelectActivity$3;

    invoke-direct {v1, p0}, Lcn/mhook/activity/selectapp/SelectActivity$3;-><init>(Lcn/mhook/activity/selectapp/SelectActivity;)V

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 78
    new-instance v0, Lcn/mhook/activity/selectapp/SetectAppAdapter;

    iget-object v1, p0, Lcn/mhook/activity/selectapp/SelectActivity;->datas:Ljava/util/List;

    invoke-direct {v0, v1}, Lcn/mhook/activity/selectapp/SetectAppAdapter;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

    .line 79
    sget v1, Lcn/mhook/mhook/R$id;->appInfoItem:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->addChildClickViewIds([I)V

    .line 80
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

    new-instance v1, Lcn/mhook/activity/selectapp/SelectActivity$4;

    invoke-direct {v1, p0}, Lcn/mhook/activity/selectapp/SelectActivity$4;-><init>(Lcn/mhook/activity/selectapp/SelectActivity;)V

    invoke-virtual {v0, v1}, Lcn/mhook/activity/selectapp/SetectAppAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;)V

    .line 92
    iget-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcn/mhook/activity/selectapp/SelectActivity;->adapter:Lcn/mhook/activity/selectapp/SetectAppAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 93
    const-string v0, ""

    invoke-direct {p0, v0}, Lcn/mhook/activity/selectapp/SelectActivity;->initList(Ljava/lang/String;)V

    .line 94
    sget v0, Lcn/mhook/mhook/R$id;->floating_search_view:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/selectapp/SelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput-object v0, p0, Lcn/mhook/activity/selectapp/SelectActivity;->floatingSearchView:Lcom/arlib/floatingsearchview/FloatingSearchView;

    .line 95
    new-instance v1, Lcn/mhook/activity/selectapp/SelectActivity$5;

    invoke-direct {v1, p0}, Lcn/mhook/activity/selectapp/SelectActivity$5;-><init>(Lcn/mhook/activity/selectapp/SelectActivity;)V

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setOnQueryChangeListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 53
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 54
    sget p1, Lcn/mhook/mhook/R$layout;->activity_select_app:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/selectapp/SelectActivity;->setContentView(I)V

    .line 55
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/selectapp/SelectActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/selectapp/SelectActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/activity/selectapp/SelectActivity$2;-><init>(Lcn/mhook/activity/selectapp/SelectActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 61
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcn/mhook/activity/selectapp/SelectActivity;->handler:Landroid/os/Handler;

    .line 62
    invoke-direct {p0}, Lcn/mhook/activity/selectapp/SelectActivity;->initListView()V

    return-void
.end method
