.class public Lcn/mhook/floatprint/FloatActivity;
.super Ljava/lang/Object;
.source "FloatActivity.java"


# instance fields
.field private activity:Landroid/app/Activity;

.field private adapter:Lcn/mhook/floatprint/log/FloatPrintLogAdapter;

.field private canshow:Z

.field private context:Landroid/content/Context;

.field private datas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcn/mhook/floatprint/log/FloatPrintLogItem;",
            ">;"
        }
    .end annotation
.end field

.field private endId:I

.field private handler:Landroid/os/Handler;

.field private recyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private stop:Ljava/lang/Boolean;

.field private task:Ljava/lang/Runnable;


# direct methods
.method static bridge synthetic -$$Nest$fgetadapter(Lcn/mhook/floatprint/FloatActivity;)Lcn/mhook/floatprint/log/FloatPrintLogAdapter;
    .locals 0

    iget-object p0, p0, Lcn/mhook/floatprint/FloatActivity;->adapter:Lcn/mhook/floatprint/log/FloatPrintLogAdapter;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcontext(Lcn/mhook/floatprint/FloatActivity;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcn/mhook/floatprint/FloatActivity;->context:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdatas(Lcn/mhook/floatprint/FloatActivity;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcn/mhook/floatprint/FloatActivity;->datas:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetendId(Lcn/mhook/floatprint/FloatActivity;)I
    .locals 0

    iget p0, p0, Lcn/mhook/floatprint/FloatActivity;->endId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Lcn/mhook/floatprint/FloatActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lcn/mhook/floatprint/FloatActivity;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrecyclerView(Lcn/mhook/floatprint/FloatActivity;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    iget-object p0, p0, Lcn/mhook/floatprint/FloatActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstop(Lcn/mhook/floatprint/FloatActivity;)Ljava/lang/Boolean;
    .locals 0

    iget-object p0, p0, Lcn/mhook/floatprint/FloatActivity;->stop:Ljava/lang/Boolean;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettask(Lcn/mhook/floatprint/FloatActivity;)Ljava/lang/Runnable;
    .locals 0

    iget-object p0, p0, Lcn/mhook/floatprint/FloatActivity;->task:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputcanshow(Lcn/mhook/floatprint/FloatActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lcn/mhook/floatprint/FloatActivity;->canshow:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputendId(Lcn/mhook/floatprint/FloatActivity;I)V
    .locals 0

    iput p1, p0, Lcn/mhook/floatprint/FloatActivity;->endId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputstop(Lcn/mhook/floatprint/FloatActivity;Ljava/lang/Boolean;)V
    .locals 0

    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity;->stop:Ljava/lang/Boolean;

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetFloatHeight(Lcn/mhook/floatprint/FloatActivity;)F
    .locals 0

    invoke-direct {p0}, Lcn/mhook/floatprint/FloatActivity;->getFloatHeight()F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$minitDragAndResize(Lcn/mhook/floatprint/FloatActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/floatprint/FloatActivity;->initDragAndResize(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minitIcon(Lcn/mhook/floatprint/FloatActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/floatprint/FloatActivity;->initIcon()V

    return-void
.end method

.method static bridge synthetic -$$Nest$minitLogPanel(Lcn/mhook/floatprint/FloatActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/floatprint/FloatActivity;->initLogPanel(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minitTabs(Lcn/mhook/floatprint/FloatActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/floatprint/FloatActivity;->initTabs(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowFloat(Lcn/mhook/floatprint/FloatActivity;)V
    .locals 0

    invoke-direct {p0}, Lcn/mhook/floatprint/FloatActivity;->showFloat()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateFloatHeight(Lcn/mhook/floatprint/FloatActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcn/mhook/floatprint/FloatActivity;->updateFloatHeight(I)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;Landroid/content/Context;)V
    .locals 2

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcn/mhook/floatprint/FloatActivity;->handler:Landroid/os/Handler;

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcn/mhook/floatprint/FloatActivity;->datas:Ljava/util/List;

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcn/mhook/floatprint/FloatActivity;->endId:I

    .line 49
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, p0, Lcn/mhook/floatprint/FloatActivity;->stop:Ljava/lang/Boolean;

    .line 50
    iput-boolean v0, p0, Lcn/mhook/floatprint/FloatActivity;->canshow:Z

    .line 304
    new-instance v0, Lcn/mhook/floatprint/FloatActivity$13;

    invoke-direct {v0, p0}, Lcn/mhook/floatprint/FloatActivity$13;-><init>(Lcn/mhook/floatprint/FloatActivity;)V

    iput-object v0, p0, Lcn/mhook/floatprint/FloatActivity;->task:Ljava/lang/Runnable;

    .line 53
    iput-object p1, p0, Lcn/mhook/floatprint/FloatActivity;->activity:Landroid/app/Activity;

    .line 54
    iput-object p2, p0, Lcn/mhook/floatprint/FloatActivity;->context:Landroid/content/Context;

    .line 55
    invoke-direct {p0}, Lcn/mhook/floatprint/FloatActivity;->initFloat()V

    return-void
.end method

.method private dp(I)I
    .locals 1

    .line 335
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr v0, p1

    float-to-int p1, v0

    return p1
.end method

.method private getFloatHeight()F
    .locals 2

    .line 255
    const-string v0, "print"

    invoke-static {v0}, Lcom/lzf/easyfloat/EasyFloat;->getAppFloatView(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 256
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v1, :cond_0

    .line 257
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    :goto_0
    int-to-float v0, v0

    return v0

    :cond_0
    const/16 v0, 0x154

    .line 259
    invoke-direct {p0, v0}, Lcn/mhook/floatprint/FloatActivity;->dp(I)I

    move-result v0

    goto :goto_0
.end method

.method private initDragAndResize(Landroid/view/View;)V
    .locals 3

    .line 217
    sget v0, Lcn/mhook/mhook/R$id;->bar:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/floatprint/FloatActivity$10;

    invoke-direct {v1, p0}, Lcn/mhook/floatprint/FloatActivity$10;-><init>(Lcn/mhook/floatprint/FloatActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 227
    sget v0, Lcn/mhook/mhook/R$id;->resizeHandle:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0xdc

    .line 228
    invoke-direct {p0, v0}, Lcn/mhook/floatprint/FloatActivity;->dp(I)I

    move-result v0

    .line 229
    iget-object v1, p0, Lcn/mhook/floatprint/FloatActivity;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v1, v1

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 230
    new-instance v2, Lcn/mhook/floatprint/FloatActivity$11;

    invoke-direct {v2, p0, v0, v1}, Lcn/mhook/floatprint/FloatActivity$11;-><init>(Lcn/mhook/floatprint/FloatActivity;II)V

    invoke-virtual {p1, v2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private initFloat()V
    .locals 3

    .line 59
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/lzf/easyfloat/permission/PermissionUtils;->checkPermission(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    invoke-direct {p0}, Lcn/mhook/floatprint/FloatActivity;->showFloat()V

    return-void

    .line 62
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcn/mhook/floatprint/FloatActivity;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string/jumbo v1, "\u63d0\u793a"

    .line 63
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u4f7f\u7528\u8c03\u8bd5\u529f\u80fd\u9700\u8981\u60a8\u6388\u4e88\u60ac\u6d6e\u7a97\u6743\u9650"

    .line 64
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string/jumbo v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    .line 65
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcn/mhook/floatprint/FloatActivity$1;

    invoke-direct {v1, p0}, Lcn/mhook/floatprint/FloatActivity$1;-><init>(Lcn/mhook/floatprint/FloatActivity;)V

    .line 66
    const-string/jumbo v2, "\u53bb\u5f00\u542f"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 73
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private initIcon()V
    .locals 4

    .line 277
    const-string v0, "icon"

    invoke-static {v0}, Lcom/lzf/easyfloat/EasyFloat;->getAppFloatView(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 278
    invoke-static {v0}, Lcom/lzf/easyfloat/EasyFloat;->showAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    return-void

    .line 281
    :cond_0
    new-instance v1, Lcn/mhook/floatprint/FloatActivity$12;

    invoke-direct {v1, p0}, Lcn/mhook/floatprint/FloatActivity$12;-><init>(Lcn/mhook/floatprint/FloatActivity;)V

    .line 294
    iget-object v2, p0, Lcn/mhook/floatprint/FloatActivity;->activity:Landroid/app/Activity;

    invoke-static {v2}, Lcom/lzf/easyfloat/EasyFloat;->with(Landroid/app/Activity;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v2

    sget v3, Lcn/mhook/mhook/R$layout;->float_print_icon:I

    .line 295
    invoke-virtual {v2, v3, v1}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setLayout(ILcom/lzf/easyfloat/interfaces/OnInvokeView;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v1

    sget-object v2, Lcom/lzf/easyfloat/enums/ShowPattern;->ALL_TIME:Lcom/lzf/easyfloat/enums/ShowPattern;

    .line 296
    invoke-virtual {v1, v2}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setShowPattern(Lcom/lzf/easyfloat/enums/ShowPattern;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v1

    sget-object v2, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_HORIZONTAL:Lcom/lzf/easyfloat/enums/SidePattern;

    .line 297
    invoke-virtual {v1, v2}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setSidePattern(Lcom/lzf/easyfloat/enums/SidePattern;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v1

    .line 298
    invoke-virtual {v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setTag(Ljava/lang/String;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 299
    invoke-virtual {v0, v1}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setAppFloatAnimator(Lcom/lzf/easyfloat/interfaces/OnAppFloatAnimator;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x12c

    .line 300
    invoke-virtual {v0, v1, v2}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setLocation(II)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v0

    .line 301
    invoke-virtual {v0}, Lcom/lzf/easyfloat/EasyFloat$Builder;->show()V

    return-void
.end method

.method private initLogPanel(Landroid/view/View;)V
    .locals 3

    .line 146
    sget v0, Lcn/mhook/mhook/R$id;->config_recycler_view:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcn/mhook/floatprint/FloatActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 147
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v1, p0, Lcn/mhook/floatprint/FloatActivity;->context:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 148
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 149
    iget-object v1, p0, Lcn/mhook/floatprint/FloatActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 150
    new-instance v0, Lcn/mhook/floatprint/log/FloatPrintLogAdapter;

    sget v1, Lcn/mhook/mhook/R$layout;->float_print_item:I

    iget-object v2, p0, Lcn/mhook/floatprint/FloatActivity;->datas:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Lcn/mhook/floatprint/log/FloatPrintLogAdapter;-><init>(ILjava/util/List;)V

    iput-object v0, p0, Lcn/mhook/floatprint/FloatActivity;->adapter:Lcn/mhook/floatprint/log/FloatPrintLogAdapter;

    .line 151
    iget-object v1, p0, Lcn/mhook/floatprint/FloatActivity;->recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 152
    invoke-static {}, Lcom/tamsiree/rxkit/RxTool;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/mhook/contentprovider/PrintData;->delAll(Landroid/content/Context;)V

    .line 153
    iget-object v0, p0, Lcn/mhook/floatprint/FloatActivity;->handler:Landroid/os/Handler;

    iget-object v1, p0, Lcn/mhook/floatprint/FloatActivity;->task:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 155
    sget v0, Lcn/mhook/mhook/R$id;->cleanAll:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/floatprint/FloatActivity$4;

    invoke-direct {v1, p0}, Lcn/mhook/floatprint/FloatActivity$4;-><init>(Lcn/mhook/floatprint/FloatActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    sget v0, Lcn/mhook/mhook/R$id;->stop:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/floatprint/FloatActivity$5;

    invoke-direct {v1, p0, p1}, Lcn/mhook/floatprint/FloatActivity$5;-><init>(Lcn/mhook/floatprint/FloatActivity;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 169
    sget v0, Lcn/mhook/mhook/R$id;->sx:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcn/mhook/floatprint/FloatActivity$6;

    invoke-direct {v1, p0}, Lcn/mhook/floatprint/FloatActivity$6;-><init>(Lcn/mhook/floatprint/FloatActivity;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 175
    sget v0, Lcn/mhook/mhook/R$id;->dc:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcn/mhook/floatprint/FloatActivity$7;

    invoke-direct {v0, p0}, Lcn/mhook/floatprint/FloatActivity$7;-><init>(Lcn/mhook/floatprint/FloatActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private initTabs(Landroid/view/View;)V
    .locals 7

    .line 191
    sget v0, Lcn/mhook/mhook/R$id;->tab_debug:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/TextView;

    .line 192
    sget v0, Lcn/mhook/mhook/R$id;->tab_other:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Landroid/widget/TextView;

    .line 193
    sget v0, Lcn/mhook/mhook/R$id;->log_panel:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 194
    sget v0, Lcn/mhook/mhook/R$id;->setting_panel:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 195
    new-instance v1, Lcn/mhook/floatprint/FloatActivity$8;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lcn/mhook/floatprint/FloatActivity$8;-><init>(Lcn/mhook/floatprint/FloatActivity;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 204
    new-instance v1, Lcn/mhook/floatprint/FloatActivity$9;

    invoke-direct/range {v1 .. v6}, Lcn/mhook/floatprint/FloatActivity$9;-><init>(Lcn/mhook/floatprint/FloatActivity;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;)V

    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private showFloat()V
    .locals 3

    .line 78
    new-instance v0, Lcn/mhook/floatprint/FloatActivity$2;

    invoke-direct {v0, p0}, Lcn/mhook/floatprint/FloatActivity$2;-><init>(Lcn/mhook/floatprint/FloatActivity;)V

    .line 102
    iget-object v1, p0, Lcn/mhook/floatprint/FloatActivity;->activity:Landroid/app/Activity;

    invoke-static {v1}, Lcom/lzf/easyfloat/EasyFloat;->with(Landroid/app/Activity;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$layout;->float_layout:I

    .line 103
    invoke-virtual {v1, v2, v0}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setLayout(ILcom/lzf/easyfloat/interfaces/OnInvokeView;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v0

    sget-object v1, Lcom/lzf/easyfloat/enums/ShowPattern;->ALL_TIME:Lcom/lzf/easyfloat/enums/ShowPattern;

    .line 104
    invoke-virtual {v0, v1}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setShowPattern(Lcom/lzf/easyfloat/enums/ShowPattern;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v0

    sget-object v1, Lcom/lzf/easyfloat/enums/SidePattern;->RESULT_HORIZONTAL:Lcom/lzf/easyfloat/enums/SidePattern;

    .line 105
    invoke-virtual {v0, v1}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setSidePattern(Lcom/lzf/easyfloat/enums/SidePattern;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 106
    invoke-virtual {v0, v1, v2}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setMatchParent(ZZ)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v0

    .line 107
    const-string v1, "print"

    invoke-virtual {v0, v1}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setTag(Ljava/lang/String;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v0

    .line 108
    invoke-virtual {v0, v2}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setDragEnable(Z)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v0

    new-instance v2, Lcn/mhook/floatprint/FloatActivity$3;

    invoke-direct {v2, p0}, Lcn/mhook/floatprint/FloatActivity$3;-><init>(Lcn/mhook/floatprint/FloatActivity;)V

    .line 109
    invoke-virtual {v0, v2}, Lcom/lzf/easyfloat/EasyFloat$Builder;->registerCallbacks(Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object v0

    .line 140
    invoke-virtual {v0}, Lcom/lzf/easyfloat/EasyFloat$Builder;->show()V

    .line 141
    invoke-static {v1}, Lcom/lzf/easyfloat/EasyFloat;->showAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    return-void
.end method

.method private updateFloatHeight(I)V
    .locals 2

    .line 263
    const-string v0, "print"

    invoke-static {v0}, Lcom/lzf/easyfloat/EasyFloat;->getAppFloatView(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 265
    :cond_0
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_1

    .line 266
    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 268
    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 269
    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 270
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_1
    :goto_0
    return-void
.end method
