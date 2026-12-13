.class public Lcn/mhook/fragment/page/HookPage;
.super Ljava/lang/Object;
.source "HookPage.java"

# interfaces
.implements Lcn/mhook/fragment/page/InlinePage;


# instance fields
.field private adapter:Lcn/mhook/activity/hook/HookActivityAdapter;

.field private datas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/activity/hook/HookActivityItem;",
            ">;"
        }
    .end annotation
.end field

.field private handler:Landroid/os/Handler;

.field private final host:Landroid/app/Activity;

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

.field private final root:Landroid/view/View;

.field private selectAllText:Landroid/widget/TextView;

.field private selectBar:Landroid/widget/LinearLayout;

.field private final selectedKeys:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetadapter(Lcn/mhook/fragment/page/HookPage;)Lcn/mhook/activity/hook/HookActivityAdapter;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/HookPage;->adapter:Lcn/mhook/activity/hook/HookActivityAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdatas(Lcn/mhook/fragment/page/HookPage;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/HookPage;->datas:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lcn/mhook/fragment/page/HookPage;)Landroid/app/Activity;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrefreshLayout(Lcn/mhook/fragment/page/HookPage;)Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;
    .locals 0

    iget-object p0, p0, Lcn/mhook/fragment/page/HookPage;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcloseSelf(Lcn/mhook/fragment/page/HookPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->closeSelf()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdeleteSelected(Lcn/mhook/fragment/page/HookPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->deleteSelected()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdownload(Lcn/mhook/fragment/page/HookPage;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/HookPage;->download(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$menterSelectMode(Lcn/mhook/fragment/page/HookPage;Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/HookPage;->enterSelectMode(Lcn/mhook/activity/hook/HookActivityItem;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mexitSelectMode(Lcn/mhook/fragment/page/HookPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->exitSelectMode()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mimportByNetwork(Lcn/mhook/fragment/page/HookPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/HookPage;->importByNetwork(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mimportFromClipboard(Lcn/mhook/fragment/page/HookPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->importFromClipboard()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mimportFromNetwork(Lcn/mhook/fragment/page/HookPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->importFromNetwork()V

    return-void
.end method

.method static bridge synthetic -$$Nest$minitList(Lcn/mhook/fragment/page/HookPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->initList()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mselectAll(Lcn/mhook/fragment/page/HookPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->selectAll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshareSelected(Lcn/mhook/fragment/page/HookPage;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->shareSelected()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtoggleSelect(Lcn/mhook/fragment/page/HookPage;Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/fragment/page/HookPage;->toggleSelect(Lcn/mhook/activity/hook/HookActivityItem;)V

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V
    .locals 2

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/fragment/page/HookPage;->datas:Ljava/util/List;

    .line 53
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    .line 71
    iput-object p1, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    .line 72
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v0, Lcn/mhook/mhook/R$layout;->page_hook:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    return-void
.end method

.method private closeSelf()V
    .locals 0

    return-void
.end method

.method public static create(Landroid/app/Activity;Landroid/view/ViewGroup;)Lcn/mhook/fragment/page/HookPage;
    .locals 1

    .line 65
    new-instance v0, Lcn/mhook/fragment/page/HookPage;

    invoke-direct {v0, p0, p1}, Lcn/mhook/fragment/page/HookPage;-><init>(Landroid/app/Activity;Landroid/view/ViewGroup;)V

    .line 66
    invoke-direct {v0}, Lcn/mhook/fragment/page/HookPage;->initViews()V

    return-object v0
.end method

.method private deleteSelected()V
    .locals 5

    .line 249
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    .line 250
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 251
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u8bf7\u5148\u52fe\u9009\u914d\u7f6e"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 254
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 255
    const-string/jumbo v2, "\u5220\u9664"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u786e\u5b9a\u8981\u5220\u9664\u9009\u4e2d\u7684 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 256
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u4e2a\u914d\u7f6e\u5417\uff1f"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string/jumbo v3, "\u53d6\u6d88"

    const/4 v4, 0x0

    .line 257
    invoke-virtual {v1, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcn/mhook/fragment/page/HookPage$11;

    invoke-direct {v3, p0, v0}, Lcn/mhook/fragment/page/HookPage$11;-><init>(Lcn/mhook/fragment/page/HookPage;Ljava/util/List;)V

    .line 258
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 269
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private download(Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 346
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p1

    check-cast p1, Ljava/net/HttpURLConnection;

    .line 347
    const-string v0, "GET"

    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/16 v0, 0x2710

    .line 348
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v0, 0x3a98

    .line 349
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 350
    const-string v0, "User-Agent"

    const-string v1, "Mozilla/5.0"

    invoke-virtual {p1, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_1

    const/16 v1, 0xce

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 353
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "HTTP "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1

    .line 355
    :cond_1
    :goto_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    .line 356
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x1000

    .line 357
    new-array v2, v2, [B

    .line 359
    :goto_1
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_2

    const/4 v4, 0x0

    .line 360
    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 362
    :cond_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 363
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 364
    new-instance p1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p1
.end method

.method private enterSelectMode(Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 1

    .line 180
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 181
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-virtual {p1}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 182
    iget-object p1, p0, Lcn/mhook/fragment/page/HookPage;->adapter:Lcn/mhook/activity/hook/HookActivityAdapter;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcn/mhook/activity/hook/HookActivityAdapter;->setSelectMode(Z)V

    .line 183
    iget-object p1, p0, Lcn/mhook/fragment/page/HookPage;->selectBar:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 184
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->updateSelectAllText()V

    return-void
.end method

.method private exitSelectMode()V
    .locals 2

    .line 273
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 274
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->adapter:Lcn/mhook/activity/hook/HookActivityAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcn/mhook/activity/hook/HookActivityAdapter;->setSelectMode(Z)V

    .line 275
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private getSelectedItems()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcn/mhook/activity/hook/HookActivityItem;",
            ">;"
        }
    .end annotation

    .line 209
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 210
    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage;->datas:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/mhook/activity/hook/HookActivityItem;

    .line 211
    iget-object v3, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-virtual {v2}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 212
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private importByNetwork(Ljava/lang/String;)V
    .locals 2

    .line 316
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u6b63\u5728\u4ece\u7f51\u7edc\u5bfc\u5165..."

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->info(Landroid/content/Context;Ljava/lang/String;)V

    .line 317
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcn/mhook/fragment/page/HookPage$14;

    invoke-direct {v1, p0, p1}, Lcn/mhook/fragment/page/HookPage$14;-><init>(Lcn/mhook/fragment/page/HookPage;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 342
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private importFromClipboard()V
    .locals 3

    .line 279
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxClipboardTool;->getText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 280
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 284
    :cond_0
    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcn/mhook/fragment/page/HookPage$12;

    invoke-direct {v2, p0}, Lcn/mhook/fragment/page/HookPage$12;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    invoke-static {v1, v0, v2}, Lcn/mhook/activity/hook/HookImport;->importFromJson(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 281
    :cond_1
    :goto_0
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u526a\u8d34\u677f\u5185\u5bb9\u4e3a\u7a7a"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method private importFromNetwork()V
    .locals 4

    .line 293
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 294
    const-string/jumbo v1, "\u8f93\u5165Hook\u914d\u7f6e\u5206\u4eab\u94fe\u63a5"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v1, 0x1

    .line 295
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 296
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v2, "\u7f51\u7edc\u5bfc\u5165"

    .line 297
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 298
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string/jumbo v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    .line 299
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/HookPage$13;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/HookPage$13;-><init>(Lcn/mhook/fragment/page/HookPage;Landroid/widget/EditText;)V

    .line 300
    const-string/jumbo v0, "\u5bfc\u5165"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 312
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void
.end method

.method private initActionButtons()V
    .locals 2

    .line 98
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_add:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/HookPage$2;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/HookPage$2;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_clipboard:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/HookPage$3;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/HookPage$3;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_network:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/HookPage$4;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/HookPage$4;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initList()V
    .locals 4

    .line 368
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->handler:Landroid/os/Handler;

    new-instance v1, Lcn/mhook/fragment/page/HookPage$15;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/HookPage$15;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private initListView()V
    .locals 4

    .line 119
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->config_recycler_view:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcn/mhook/fragment/page/HookPage;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 120
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->refresh_layout:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    iput-object v0, p0, Lcn/mhook/fragment/page/HookPage;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    .line 121
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 122
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 123
    iget-object v2, p0, Lcn/mhook/fragment/page/HookPage;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 124
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 125
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    new-instance v1, Lcn/mhook/fragment/page/HookPage$5;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/HookPage$5;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    invoke-virtual {v0, v1}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setOnRefreshListener(Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout$OnRefreshListener;)V

    .line 131
    new-instance v0, Lcn/mhook/activity/hook/HookActivityAdapter;

    sget v1, Lcn/mhook/mhook/R$layout;->activity_hook_item:I

    iget-object v2, p0, Lcn/mhook/fragment/page/HookPage;->datas:Ljava/util/List;

    iget-object v3, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    invoke-direct {v0, v1, v2, v3}, Lcn/mhook/activity/hook/HookActivityAdapter;-><init>(ILjava/util/List;Landroid/app/Activity;)V

    iput-object v0, p0, Lcn/mhook/fragment/page/HookPage;->adapter:Lcn/mhook/activity/hook/HookActivityAdapter;

    .line 132
    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$layout;->view_empty:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/hook/HookActivityAdapter;->setEmptyView(Landroid/view/View;)V

    .line 133
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->adapter:Lcn/mhook/activity/hook/HookActivityAdapter;

    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-virtual {v0, v1}, Lcn/mhook/activity/hook/HookActivityAdapter;->setSelected(Ljava/util/Set;)V

    .line 134
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->adapter:Lcn/mhook/activity/hook/HookActivityAdapter;

    new-instance v1, Lcn/mhook/fragment/page/HookPage$6;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/HookPage$6;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    invoke-virtual {v0, v1}, Lcn/mhook/activity/hook/HookActivityAdapter;->setSelectListener(Lcn/mhook/activity/hook/HookActivityAdapter$OnSelectListener;)V

    .line 145
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage;->adapter:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 146
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->initSelectBar()V

    .line 147
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->initList()V

    return-void
.end method

.method private initSelectBar()V
    .locals 2

    .line 151
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->selectBar:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectBar:Landroid/widget/LinearLayout;

    .line 152
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->selectAll:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectAllText:Landroid/widget/TextView;

    .line 153
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->selectAll:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/HookPage$7;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/HookPage$7;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 159
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->shareSelected:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/HookPage$8;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/HookPage$8;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 165
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->deleteSelected:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/HookPage$9;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/HookPage$9;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 171
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->exitSelect:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/HookPage$10;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/HookPage$10;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initViews()V
    .locals 2

    .line 85
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcn/mhook/fragment/page/HookPage;->handler:Landroid/os/Handler;

    .line 87
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    sget v1, Lcn/mhook/mhook/R$id;->btn_back:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/HookPage$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/HookPage$1;-><init>(Lcn/mhook/fragment/page/HookPage;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 93
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->initListView()V

    .line 94
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->initActionButtons()V

    return-void
.end method

.method private selectAll()V
    .locals 3

    .line 196
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->datas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage;->datas:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    .line 197
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    goto :goto_1

    .line 199
    :cond_0
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 200
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->datas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcn/mhook/activity/hook/HookActivityItem;

    .line 201
    iget-object v2, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-virtual {v1}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 204
    :cond_1
    :goto_1
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->adapter:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-virtual {v0}, Lcn/mhook/activity/hook/HookActivityAdapter;->isSelectMode()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcn/mhook/activity/hook/HookActivityAdapter;->setSelectMode(Z)V

    .line 205
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->updateSelectAllText()V

    return-void
.end method

.method private shareSelected()V
    .locals 4

    .line 224
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->getSelectedItems()Ljava/util/List;

    move-result-object v0

    .line 225
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 226
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u8bf7\u5148\u52fe\u9009\u914d\u7f6e"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->warning(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 229
    :cond_0
    new-instance v1, Lcom/alibaba/fastjson/JSONArray;

    invoke-direct {v1}, Lcom/alibaba/fastjson/JSONArray;-><init>()V

    .line 230
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_0
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcn/mhook/activity/hook/HookActivityItem;

    .line 232
    :try_start_0
    invoke-virtual {v2}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcn/mhook/mhook/contentprovider/jsonCfg;->getCfgByKey(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 234
    const-string v3, "hooks"

    invoke-virtual {v2, v3}, Lcom/alibaba/fastjson/JSONObject;->getJSONArray(Ljava/lang/String;)Lcom/alibaba/fastjson/JSONArray;

    move-result-object v3

    invoke-static {v2, v3}, Lcn/mhook/activity/hook/HookImport;->exportConfig(Lcom/alibaba/fastjson/JSONObject;Lcom/alibaba/fastjson/JSONArray;)Lcom/alibaba/fastjson/JSONObject;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/alibaba/fastjson/JSONArray;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 239
    :cond_2
    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 240
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    const-string/jumbo v1, "\u5206\u4eab\u5931\u8d25"

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 243
    :cond_3
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->toJSONString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/tamsiree/rxkit/RxClipboardTool;->copyText(Landroid/content/Context;Ljava/lang/CharSequence;)V

    .line 244
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->host:Landroid/app/Activity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u5df2\u590d\u5236 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/alibaba/fastjson/JSONArray;->size()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a\u914d\u7f6e\u5230\u526a\u8d34\u677f"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->success(Landroid/content/Context;Ljava/lang/String;)V

    .line 245
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->exitSelectMode()V

    return-void
.end method

.method private toggleSelect(Lcn/mhook/activity/hook/HookActivityItem;)V
    .locals 2

    .line 188
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-virtual {p1}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 189
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-virtual {p1}, Lcn/mhook/activity/hook/HookActivityItem;->getCfgKey()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 191
    :cond_0
    iget-object p1, p0, Lcn/mhook/fragment/page/HookPage;->adapter:Lcn/mhook/activity/hook/HookActivityAdapter;

    invoke-virtual {p1}, Lcn/mhook/activity/hook/HookActivityAdapter;->isSelectMode()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcn/mhook/activity/hook/HookActivityAdapter;->setSelectMode(Z)V

    .line 192
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->updateSelectAllText()V

    return-void
.end method

.method private updateSelectAllText()V
    .locals 2

    .line 219
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->datas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->selectedKeys:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage;->datas:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 220
    :goto_0
    iget-object v1, p0, Lcn/mhook/fragment/page/HookPage;->selectAllText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string/jumbo v0, "\u53d6\u6d88\u5168\u9009"

    goto :goto_1

    :cond_1
    const-string/jumbo v0, "\u5168\u9009"

    :goto_1
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 77
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->root:Landroid/view/View;

    return-object v0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    return-void
.end method

.method public onReceiveMsg(Lcn/mhook/mhook/EventMessage;)V
    .locals 1
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 402
    invoke-virtual {p1}, Lcn/mhook/mhook/EventMessage;->getType()Ljava/lang/String;

    move-result-object p1

    const-string/jumbo v0, "sync"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 403
    iget-object p1, p0, Lcn/mhook/fragment/page/HookPage;->refreshLayout:Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/swiperefreshlayout/widget/SwipeRefreshLayout;->setRefreshing(Z)V

    .line 404
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->initList()V

    :cond_0
    return-void
.end method

.method public onShow()V
    .locals 1

    .line 59
    iget-object v0, p0, Lcn/mhook/fragment/page/HookPage;->adapter:Lcn/mhook/activity/hook/HookActivityAdapter;

    if-eqz v0, :cond_0

    .line 60
    invoke-direct {p0}, Lcn/mhook/fragment/page/HookPage;->initList()V

    :cond_0
    return-void
.end method
