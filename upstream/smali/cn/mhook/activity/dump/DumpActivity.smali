.class public Lcn/mhook/activity/dump/DumpActivity;
.super Landroid/app/Activity;
.source "DumpActivity.java"


# instance fields
.field private adapter:Lcn/mhook/activity/dump/DumpAdapter;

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
.method static bridge synthetic -$$Nest$fgetadapter(Lcn/mhook/activity/dump/DumpActivity;)Lcn/mhook/activity/dump/DumpAdapter;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/dump/DumpActivity;->adapter:Lcn/mhook/activity/dump/DumpAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdatas(Lcn/mhook/activity/dump/DumpActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/dump/DumpActivity;->datas:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcn/mhook/activity/dump/DumpActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/dump/DumpActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrefreshLayout(Lcn/mhook/activity/dump/DumpActivity;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    .locals 0

    iget-object p0, p0, Lcn/mhook/activity/dump/DumpActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdumpNow(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/dump/DumpActivity;->dumpNow(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mexportZip(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/dump/DumpActivity;->exportZip(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minitList(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/dump/DumpActivity;->initList(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenDirIntent(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcn/mhook/activity/dump/DumpActivity;->openDirIntent(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenDumpDir(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/activity/dump/DumpActivity;->openDumpDir(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcollectFiles(Ljava/io/File;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/activity/dump/DumpActivity;->collectFiles(Ljava/io/File;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smisDumpOn(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcn/mhook/activity/dump/DumpActivity;->isDumpOn(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smsetDump(Ljava/lang/String;Z)Z
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/activity/dump/DumpActivity;->setDump(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->datas:Ljava/util/List;

    return-void
.end method

.method private static collectFiles(Ljava/io/File;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 302
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_2

    .line 304
    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    aget-object v2, p0, v1

    .line 305
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v2, p1}, Lcn/mhook/activity/dump/DumpActivity;->collectFiles(Ljava/io/File;Ljava/util/List;)V

    goto :goto_1

    .line 306
    :cond_1
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method private dumpNow(Ljava/lang/String;)V
    .locals 3

    .line 186
    invoke-direct {p0, p1}, Lcn/mhook/activity/dump/DumpActivity;->isAppRunning(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 187
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u76ee\u6807\u5e94\u7528\u672a\u8fd0\u884c\uff0c\u8bf7\u5148\u542f\u52a8 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 190
    :cond_0
    invoke-static {p1}, Lcn/mhook/activity/dump/DumpActivity;->isDumpOn(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 191
    const-string/jumbo p1, "\u8bf7\u5148\u5f00\u542f\u8be5\u5e94\u7528\u7684\u52a8\u6001\u5206\u6790"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 194
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mkdir -p \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' && chmod 777 \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\' && echo 1 > \'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/dump_now\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/msu/su;->exec(Ljava/lang/String;)V

    .line 196
    const-string/jumbo p1, "\u5df2\u89e6\u53d1\u7acb\u5373\u52a8\u6001\u5206\u6790\uff0c\u7a0d\u5019\u81ea\u52a8\u5237\u65b0"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 197
    iget-object p1, p0, Lcn/mhook/activity/dump/DumpActivity;->handler:Landroid/os/Handler;

    new-instance v0, Lcn/mhook/activity/dump/DumpActivity$7;

    invoke-direct {v0, p0}, Lcn/mhook/activity/dump/DumpActivity$7;-><init>(Lcn/mhook/activity/dump/DumpActivity;)V

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private exportZip(Ljava/lang/String;)V
    .locals 3

    .line 243
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/dump"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 244
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 245
    const-string/jumbo p1, "\u8be5\u5e94\u7528\u5206\u6790\u76ee\u5f55\u4e0d\u5b58\u5728"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 248
    :cond_0
    const-string/jumbo v1, "\u6b63\u5728\u6253\u5305\u5bfc\u51fa..."

    invoke-static {p0, v1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    .line 249
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcn/mhook/activity/dump/DumpActivity$9;

    invoke-direct {v2, p0, p1, v0}, Lcn/mhook/activity/dump/DumpActivity$9;-><init>(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 297
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private initAddBtn()V
    .locals 2

    .line 68
    sget v0, Lcn/mhook/mhook/R$id;->btn_add:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/dump/DumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/dump/DumpActivity$2;

    invoke-direct {v1, p0}, Lcn/mhook/activity/dump/DumpActivity$2;-><init>(Lcn/mhook/activity/dump/DumpActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initList(Ljava/lang/String;)V
    .locals 2

    .line 368
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/activity/dump/DumpActivity$10;

    invoke-direct {v1, p0, p1}, Lcn/mhook/activity/dump/DumpActivity$10;-><init>(Lcn/mhook/activity/dump/DumpActivity;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 399
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private initListView()V
    .locals 4

    .line 79
    sget v0, Lcn/mhook/mhook/R$id;->config_recycler_view:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/dump/DumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 80
    sget v0, Lcn/mhook/mhook/R$id;->refresh_layout:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/dump/DumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 81
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 82
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 83
    iget-object v2, p0, Lcn/mhook/activity/dump/DumpActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 84
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 85
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    new-instance v1, Lcn/mhook/activity/dump/DumpActivity$3;

    invoke-direct {v1, p0}, Lcn/mhook/activity/dump/DumpActivity$3;-><init>(Lcn/mhook/activity/dump/DumpActivity;)V

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 91
    const-string v0, ""

    invoke-direct {p0, v0}, Lcn/mhook/activity/dump/DumpActivity;->initList(Ljava/lang/String;)V

    .line 92
    new-instance v0, Lcn/mhook/activity/dump/DumpAdapter;

    iget-object v1, p0, Lcn/mhook/activity/dump/DumpActivity;->datas:Ljava/util/List;

    invoke-direct {v0, v1}, Lcn/mhook/activity/dump/DumpAdapter;-><init>(Ljava/util/List;)V

    iput-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->adapter:Lcn/mhook/activity/dump/DumpAdapter;

    .line 93
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$layout;->view_empty:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/dump/DumpAdapter;->setEmptyView(Landroid/view/View;)V

    .line 94
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->adapter:Lcn/mhook/activity/dump/DumpAdapter;

    sget v1, Lcn/mhook/mhook/R$id;->appInfoItem:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/dump/DumpAdapter;->addChildClickViewIds([I)V

    .line 95
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->adapter:Lcn/mhook/activity/dump/DumpAdapter;

    sget v1, Lcn/mhook/mhook/R$id;->item_dump_btn:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/dump/DumpAdapter;->addChildClickViewIds([I)V

    .line 96
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->adapter:Lcn/mhook/activity/dump/DumpAdapter;

    sget v1, Lcn/mhook/mhook/R$id;->item_dir_btn:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/dump/DumpAdapter;->addChildClickViewIds([I)V

    .line 97
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->adapter:Lcn/mhook/activity/dump/DumpAdapter;

    sget v1, Lcn/mhook/mhook/R$id;->item_zip_btn:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/dump/DumpAdapter;->addChildClickViewIds([I)V

    .line 98
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->adapter:Lcn/mhook/activity/dump/DumpAdapter;

    sget v1, Lcn/mhook/mhook/R$id;->appInfoItem:I

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/dump/DumpAdapter;->addChildLongClickViewIds([I)V

    .line 99
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->adapter:Lcn/mhook/activity/dump/DumpAdapter;

    new-instance v1, Lcn/mhook/activity/dump/DumpActivity$4;

    invoke-direct {v1, p0}, Lcn/mhook/activity/dump/DumpActivity$4;-><init>(Lcn/mhook/activity/dump/DumpActivity;)V

    invoke-virtual {v0, v1}, Lcn/mhook/activity/dump/DumpAdapter;->setOnItemChildClickListener(Lcom/chad/library/adapter/base/listener/OnItemChildClickListener;)V

    .line 136
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->adapter:Lcn/mhook/activity/dump/DumpAdapter;

    new-instance v1, Lcn/mhook/activity/dump/DumpActivity$5;

    invoke-direct {v1, p0}, Lcn/mhook/activity/dump/DumpActivity$5;-><init>(Lcn/mhook/activity/dump/DumpActivity;)V

    invoke-virtual {v0, v1}, Lcn/mhook/activity/dump/DumpAdapter;->setOnItemChildLongClickListener(Lcom/chad/library/adapter/base/listener/OnItemChildLongClickListener;)V

    .line 156
    iget-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcn/mhook/activity/dump/DumpActivity;->adapter:Lcn/mhook/activity/dump/DumpAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 157
    sget v0, Lcn/mhook/mhook/R$id;->floating_search_view:I

    invoke-virtual {p0, v0}, Lcn/mhook/activity/dump/DumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput-object v0, p0, Lcn/mhook/activity/dump/DumpActivity;->floatingSearchView:Lcom/arlib/floatingsearchview/FloatingSearchView;

    .line 158
    new-instance v1, Lcn/mhook/activity/dump/DumpActivity$6;

    invoke-direct {v1, p0}, Lcn/mhook/activity/dump/DumpActivity$6;-><init>(Lcn/mhook/activity/dump/DumpActivity;)V

    invoke-virtual {v0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setOnQueryChangeListener(Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;)V

    return-void
.end method

.method private isAppRunning(Ljava/lang/String;)Z
    .locals 0

    .line 344
    :try_start_0
    invoke-static {p1}, Lcn/mhook/msu/su;->hasProcess(Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    const/4 p1, 0x0

    return p1
.end method

.method private static isDumpOn(Ljava/lang/String;)Z
    .locals 3

    .line 181
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/dump"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method

.method private openDirIntent(Ljava/lang/String;Ljava/io/File;)V
    .locals 4

    .line 312
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mHookDump/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/dump"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 313
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 314
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "content://com.android.externalstorage.documents/document/primary%3A"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 315
    invoke-static {p1}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 314
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string/jumbo v2, "vnd.android.document/directory"

    invoke-virtual {v0, p1, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x1

    .line 316
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 317
    invoke-virtual {p0}, Lcn/mhook/activity/dump/DumpActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 319
    :try_start_0
    invoke-virtual {p0, v0}, Lcn/mhook/activity/dump/DumpActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 326
    :catchall_0
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcn/mhook/activity/dump/DumpActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ".fileProvider"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, p2}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 327
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 328
    const-string v1, "resource/folder"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x3

    .line 329
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 330
    invoke-virtual {p0}, Lcn/mhook/activity/dump/DumpActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 331
    invoke-virtual {p0, v0}, Lcn/mhook/activity/dump/DumpActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    .line 337
    :catchall_1
    :cond_1
    const-string p1, "clipboard"

    invoke-virtual {p0, p1}, Lcn/mhook/activity/dump/DumpActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/content/ClipboardManager;

    .line 338
    const-string v0, "mHookDump"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 339
    new-instance p1, Ljava/lang/StringBuilder;

    const-string/jumbo v0, "\u672a\u627e\u5230\u53ef\u6253\u5f00\u76ee\u5f55\u7684\u6587\u4ef6\u7ba1\u7406\u5668\uff0c\u8def\u5f84\u5df2\u590d\u5236\u5230\u526a\u8d34\u677f\uff1a"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private openDumpDir(Ljava/lang/String;)V
    .locals 6

    .line 206
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/dump"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 207
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 208
    const-string/jumbo p1, "\u8be5\u5e94\u7528\u5206\u6790\u76ee\u5f55\u4e0d\u5b58\u5728"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 211
    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "mHookDump/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 212
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcn/mhook/activity/dump/DumpActivity$8;

    invoke-direct {v3, p0, v1, v0, p1}, Lcn/mhook/activity/dump/DumpActivity$8;-><init>(Lcn/mhook/activity/dump/DumpActivity;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 238
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static setDump(Ljava/lang/String;Z)Z
    .locals 2

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcn/mhook/mData;->mDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/dump"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_0

    .line 354
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "mkdir -p \'"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\' && chmod 777 \'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\'"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/msu/su;->exec(Ljava/lang/String;)V

    .line 355
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    goto :goto_0

    .line 357
    :cond_0
    invoke-static {p0}, Lcom/tamsiree/rxkit/RxFileTool;->deleteDir(Ljava/lang/String;)Z

    .line 360
    :goto_0
    :try_start_0
    invoke-static {}, Lcn/mhook/msu/su;->set777()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 364
    :catchall_0
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 168
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x2330

    if-ne p1, v0, :cond_1

    const/4 p1, -0x1

    if-ne p2, p1, :cond_1

    .line 170
    const-string p1, "pkg"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    .line 171
    invoke-static {p1, p2}, Lcn/mhook/activity/dump/DumpActivity;->setDump(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 172
    const-string/jumbo p1, "\u5df2\u5f00\u542f\u52a8\u6001\u5206\u6790\uff0c\u91cd\u542f\u76ee\u6807\u5e94\u7528\u540e\u751f\u6548"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    .line 174
    :cond_0
    const-string/jumbo p1, "\u6dfb\u52a0\u5931\u8d25\uff1a\u5185\u5b58\u5206\u6790\u9700\u8981 root \u6743\u9650\u5199\u5165 /data/mHook\uff0c\u5f53\u524d\u8bbe\u5907\u4f3c\u4e4e\u672a\u6388\u4e88 root"

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    .line 176
    :goto_0
    const-string p1, ""

    invoke-direct {p0, p1}, Lcn/mhook/activity/dump/DumpActivity;->initList(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 54
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 55
    sget p1, Lcn/mhook/mhook/R$layout;->activity_dump:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/dump/DumpActivity;->setContentView(I)V

    .line 56
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lcn/mhook/activity/dump/DumpActivity;->handler:Landroid/os/Handler;

    .line 57
    sget p1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {p0, p1}, Lcn/mhook/activity/dump/DumpActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/activity/dump/DumpActivity$1;

    invoke-direct {v0, p0}, Lcn/mhook/activity/dump/DumpActivity$1;-><init>(Lcn/mhook/activity/dump/DumpActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    invoke-direct {p0}, Lcn/mhook/activity/dump/DumpActivity;->initListView()V

    .line 64
    invoke-direct {p0}, Lcn/mhook/activity/dump/DumpActivity;->initAddBtn()V

    return-void
.end method
