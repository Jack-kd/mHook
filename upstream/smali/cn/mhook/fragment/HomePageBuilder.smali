.class public Lcn/mhook/fragment/HomePageBuilder;
.super Ljava/lang/Object;
.source "HomePageBuilder.java"


# static fields
.field public static final PAGE_AGREEMENT:I = 0x16

.field public static final PAGE_AI:I = 0x11

.field public static final PAGE_APPXW:I = 0x13

.field public static final PAGE_CLOUD_ACCOUNT:I = 0x1b

.field public static final PAGE_CLOUD_REGISTER:I = 0x1d

.field public static final PAGE_CLOUD_UNPACK:I = 0x1c

.field public static final PAGE_CONSOLE:I = 0x4

.field public static final PAGE_DONATE:I = 0x18

.field public static final PAGE_DUMP:I = 0xa

.field public static final PAGE_FORUM:I = 0x20

.field public static final PAGE_FRIDA:I = 0x15

.field public static final PAGE_HOOK:I = 0x1

.field public static final PAGE_HOOK_CFG:I = 0x12

.field public static final PAGE_MKFIX:I = 0x19

.field public static final PAGE_PATCH:I = 0x2

.field public static final PAGE_PROTECT:I = 0x10

.field public static final PAGE_ROOTLESS:I = 0xf

.field public static final PAGE_SANDBOX:I = 0xc

.field public static final PAGE_SANDBOX_EBPF:I = 0xd

.field public static final PAGE_SETTINGS:I = 0x3

.field public static final PAGE_SHELL:I = 0x0

.field public static final PAGE_SIGN:I = 0xe

.field public static final PAGE_SODUMP:I = 0x1e

.field public static final PAGE_STRESS:I = 0x1f

.field public static final PAGE_THANKS:I = 0x17

.field public static final PAGE_XP:I = 0x14


# direct methods
.method static bridge synthetic -$$Nest$smopenInlinePage(Landroid/content/Context;I)V
    .locals 0

    invoke-static {p0, p1}, Lcn/mhook/fragment/HomePageBuilder;->openInlinePage(Landroid/content/Context;I)V

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static build(Landroid/content/Context;Landroid/view/ViewGroup;I)Landroid/view/View;
    .locals 5

    .line 75
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcn/mhook/mhook/R$layout;->fragment_home:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 77
    sget v0, Lcn/mhook/mhook/R$id;->recycler:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x3

    if-ne p2, v1, :cond_0

    .line 79
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {p2, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 80
    new-instance p2, Lcn/mhook/fragment/GlassListAdapter;

    sget v1, Lcn/mhook/mhook/R$layout;->item_glass_list:I

    invoke-static {p0}, Lcn/mhook/fragment/HomePageBuilder;->buildSettings(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-direct {p2, v1, v2}, Lcn/mhook/fragment/GlassListAdapter;-><init>(ILjava/util/List;)V

    .line 81
    const-string v1, "debug"

    invoke-static {v1}, Lcn/mhook/App;->enable(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-virtual {p2, v1}, Lcn/mhook/fragment/GlassListAdapter;->setToggleState(Z)V

    .line 82
    new-instance v1, Lcn/mhook/fragment/HomePageBuilder$1;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/HomePageBuilder$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v1}, Lcn/mhook/fragment/GlassListAdapter;->setToggleListener(Lcn/mhook/fragment/GlassListAdapter$ToggleListener;)V

    .line 95
    invoke-virtual {v0, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-object p1

    .line 97
    :cond_0
    new-instance v1, Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    .line 98
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 99
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    .line 100
    new-instance v4, Lcn/mhook/fragment/GridSpacingDecoration;

    invoke-direct {v4, v2, v1}, Lcn/mhook/fragment/GridSpacingDecoration;-><init>(II)V

    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 101
    invoke-static {p0, v1}, Lcn/mhook/fragment/HomePageBuilder;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v3}, Lcn/mhook/fragment/HomePageBuilder;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcn/mhook/fragment/HomePageBuilder;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x42c00000    # 96.0f

    invoke-static {p0, v4}, Lcn/mhook/fragment/HomePageBuilder;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroidx/recyclerview/widget/RecyclerView;->setPadding(IIII)V

    .line 102
    new-instance v1, Lcn/mhook/fragment/GlassCardAdapter;

    sget v2, Lcn/mhook/mhook/R$layout;->item_glass_card:I

    invoke-static {p0, p2}, Lcn/mhook/fragment/HomePageBuilder;->buildGrid(Landroid/content/Context;I)Ljava/util/List;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lcn/mhook/fragment/GlassCardAdapter;-><init>(ILjava/util/List;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-object p1
.end method

.method private static buildGrid(Landroid/content/Context;I)Ljava/util/List;
    .locals 33
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "I)",
            "Ljava/util/List<",
            "Lcn/mhook/fragment/GlassItem;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 112
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 113
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v11

    .line 114
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcn/mhook/mhook/R$color;->md_success:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v16

    .line 115
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v21

    .line 116
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    .line 117
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v23

    .line 118
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcn/mhook/mhook/R$color;->md_danger:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v9

    .line 119
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget v5, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v26

    const/4 v4, 0x1

    if-eq v1, v4, :cond_1

    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    .line 158
    new-instance v22, Lcn/mhook/fragment/GlassItem;

    sget v25, Lcn/mhook/mhook/R$drawable;->ic_shield:I

    new-instance v1, Lcn/mhook/fragment/HomePageBuilder$9;

    invoke-direct {v1, v0}, Lcn/mhook/fragment/HomePageBuilder$9;-><init>(Landroid/content/Context;)V

    move/from16 v28, v23

    const-string/jumbo v23, "\u5185\u5b58\u5206\u6790"

    const-string/jumbo v24, "\u7eafJava\u5185\u5b58\u5206\u6790\uff0cdump\u52a0\u56fa\u540e\u7684dex"

    const-string/jumbo v27, "\u9700Xposed"

    const/16 v29, 0x0

    move-object/from16 v30, v1

    invoke-direct/range {v22 .. v30}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    move-object/from16 v3, v22

    move/from16 v1, v26

    move/from16 v23, v28

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 162
    new-instance v17, Lcn/mhook/fragment/GlassItem;

    sget v20, Lcn/mhook/mhook/R$drawable;->ic_bug:I

    new-instance v3, Lcn/mhook/fragment/HomePageBuilder$10;

    invoke-direct {v3, v0}, Lcn/mhook/fragment/HomePageBuilder$10;-><init>(Landroid/content/Context;)V

    const-string v18, "eBPF\u6df1\u5ea6\u8c03\u8bd5"

    const-string/jumbo v19, "\u5185\u6838\u6001 uprobe \u88ab\u52a8\u6293\u53d6\u5df2\u6267\u884c\u7684 dex \u5e76\u56de\u586b\u62bd\u53d6\u65b9\u6cd5\uff0c\u9002\u5408\u62bd\u53d6\u58f3"

    const-string/jumbo v22, "\u9700root"

    const/16 v24, 0x0

    move-object/from16 v25, v3

    invoke-direct/range {v17 .. v25}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    move-object/from16 v3, v17

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    new-instance v12, Lcn/mhook/fragment/GlassItem;

    sget v15, Lcn/mhook/mhook/R$drawable;->ic_sandbox:I

    new-instance v3, Lcn/mhook/fragment/HomePageBuilder$11;

    invoke-direct {v3, v0}, Lcn/mhook/fragment/HomePageBuilder$11;-><init>(Landroid/content/Context;)V

    const-string/jumbo v13, "\u6c99\u7bb1\u5206\u6790"

    const-string/jumbo v14, "\u9009APK\u81ea\u52a8\u88c5\u5165\u6c99\u7bb1\u8fd0\u884c\u5e76dump\uff0c\u4e3b\u52a8\u52a0\u8f7d+\u8865\u7801\u56de\u6536\uff0c\u5168\u7a0b\u514droot"

    const-string/jumbo v17, "\u514droot"

    const/16 v19, 0x0

    move/from16 v18, v16

    move-object/from16 v20, v3

    invoke-direct/range {v12 .. v20}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 174
    new-instance v22, Lcn/mhook/fragment/GlassItem;

    sget v25, Lcn/mhook/mhook/R$drawable;->ic_sandbox:I

    new-instance v3, Lcn/mhook/fragment/HomePageBuilder$12;

    invoke-direct {v3, v0}, Lcn/mhook/fragment/HomePageBuilder$12;-><init>(Landroid/content/Context;)V

    const-string/jumbo v23, "\u91cd\u6253\u5305\u5206\u6790"

    const-string v24, "NPatch\u6ce8\u5165\u52a8\u6001\u5206\u6790\u6a21\u5757\u5e76\u91cd\u7b7e\u540d\uff0c\u5b89\u88c5\u8fd0\u884c\u5373\u81ea\u52a8\u52a8\u6001\u5206\u6790"

    const-string/jumbo v27, "\u514droot"

    move/from16 v26, v28

    move-object/from16 v30, v3

    invoke-direct/range {v22 .. v30}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    move-object/from16 v3, v22

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    new-instance v24, Lcn/mhook/fragment/GlassItem;

    sget v27, Lcn/mhook/mhook/R$drawable;->ic_shield:I

    new-instance v3, Lcn/mhook/fragment/HomePageBuilder$13;

    invoke-direct {v3, v0}, Lcn/mhook/fragment/HomePageBuilder$13;-><init>(Landroid/content/Context;)V

    const-string/jumbo v25, "\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b"

    const-string/jumbo v26, "\u9009APK\u9009\u6a21\u5f0f\u7b7e\u540d\u5f3a\u5ea6\u68c0\u6d4b\u5e76\u91cd\u7b7e\u540d\uff0c\u8f93\u51faDownload/mhook_dump"

    const-string/jumbo v29, "\u514droot"

    const/16 v31, 0x0

    move/from16 v30, v1

    move/from16 v28, v1

    move-object/from16 v32, v3

    invoke-direct/range {v24 .. v32}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    move-object/from16 v0, v24

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v2

    .line 141
    :cond_0
    new-instance v22, Lcn/mhook/fragment/GlassItem;

    sget v25, Lcn/mhook/mhook/R$drawable;->ic_fix:I

    new-instance v1, Lcn/mhook/fragment/HomePageBuilder$6;

    invoke-direct {v1, v0}, Lcn/mhook/fragment/HomePageBuilder$6;-><init>(Landroid/content/Context;)V

    move/from16 v28, v23

    const-string v23, "MK\u70ed\u4fee\u590d"

    const-string/jumbo v24, "\u65e0\u611f\u77e5\u4fee\u590d\u5f02\u5e38"

    const-string/jumbo v27, "\u9700Xposed"

    const/16 v29, 0x0

    move/from16 v26, v28

    move-object/from16 v30, v1

    invoke-direct/range {v22 .. v30}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    move-object/from16 v1, v22

    move/from16 v23, v26

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$drawable;->ic_analyze:I

    new-instance v13, Lcn/mhook/fragment/HomePageBuilder$7;

    invoke-direct {v13, v0}, Lcn/mhook/fragment/HomePageBuilder$7;-><init>(Landroid/content/Context;)V

    const-string/jumbo v6, "\u5e94\u7528\u5206\u6790"

    const-string v7, "AI\u751f\u6210Hook\u914d\u7f6e / \u81ea\u52a8\u6539\u5305"

    const-string v10, "AI"

    const/4 v12, 0x0

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    new-instance v17, Lcn/mhook/fragment/GlassItem;

    sget v20, Lcn/mhook/mhook/R$drawable;->ic_shield:I

    new-instance v1, Lcn/mhook/fragment/HomePageBuilder$8;

    invoke-direct {v1, v0}, Lcn/mhook/fragment/HomePageBuilder$8;-><init>(Landroid/content/Context;)V

    const-string/jumbo v18, "\u5e94\u7528\u4fdd\u62a4"

    const-string/jumbo v19, "\u591a\u6863\u4f4d\u52a0\u56fa\uff1a\u6df7\u6dc6 / \u62bd\u53d6 / VMP / \u53cd\u8c03\u8bd5 / \u81ea\u6821\u9a8c\uff0c\u652f\u6301\u81ea\u6709\u7b7e\u540d"

    const-string/jumbo v22, "\u52a0\u56fa"

    const/16 v24, 0x0

    move-object/from16 v25, v1

    invoke-direct/range {v17 .. v25}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    move-object/from16 v0, v17

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v2

    .line 123
    :cond_1
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$drawable;->ic_hook:I

    new-instance v13, Lcn/mhook/fragment/HomePageBuilder$2;

    invoke-direct {v13, v0}, Lcn/mhook/fragment/HomePageBuilder$2;-><init>(Landroid/content/Context;)V

    const-string/jumbo v6, "\u81ea\u5b9a\u4e49Hook"

    const-string/jumbo v7, "\u6dfb\u52a0\u548c\u7ba1\u7406\u81ea\u5b9a\u4e49Hook"

    const-string/jumbo v10, "\u9700Xposed"

    const/4 v12, 0x0

    move v9, v11

    move/from16 v11, v23

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    move v11, v9

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    new-instance v17, Lcn/mhook/fragment/GlassItem;

    sget v20, Lcn/mhook/mhook/R$drawable;->ic_control:I

    new-instance v1, Lcn/mhook/fragment/HomePageBuilder$3;

    invoke-direct {v1, v0}, Lcn/mhook/fragment/HomePageBuilder$3;-><init>(Landroid/content/Context;)V

    const-string/jumbo v18, "\u5e94\u7528\u884c\u4e3a\u63a7\u5236"

    const-string/jumbo v19, "\u5206\u6790\u548c\u63a7\u5236\u5e94\u7528\u7684\u64cd\u4f5c\u884c\u4e3a"

    const-string/jumbo v22, "\u9700Xposed"

    const/16 v24, 0x0

    move-object/from16 v25, v1

    invoke-direct/range {v17 .. v25}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    move-object/from16 v1, v17

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 131
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$drawable;->ic_xp:I

    new-instance v13, Lcn/mhook/fragment/HomePageBuilder$4;

    invoke-direct {v13, v0}, Lcn/mhook/fragment/HomePageBuilder$4;-><init>(Landroid/content/Context;)V

    const-string v6, "XP\u6a21\u5757\u5206\u6790"

    const-string/jumbo v7, "\u5206\u6790XP\u6a21\u5757APK\u5e76\u5bfc\u5165Hook\u914d\u7f6e"

    const-string v10, "AI"

    move v9, v3

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 135
    new-instance v22, Lcn/mhook/fragment/GlassItem;

    sget v25, Lcn/mhook/mhook/R$drawable;->ic_bug:I

    new-instance v1, Lcn/mhook/fragment/HomePageBuilder$5;

    invoke-direct {v1, v0}, Lcn/mhook/fragment/HomePageBuilder$5;-><init>(Landroid/content/Context;)V

    move/from16 v28, v23

    const-string/jumbo v23, "\u52a8\u6001\u8c03\u8bd5"

    const-string/jumbo v24, "\u6258\u7ba1 frida-server / \u8fd0\u884c\u65f6\u8c03\u8bd5"

    const-string/jumbo v27, "\u9700Root"

    const/16 v29, 0x0

    move-object/from16 v30, v1

    invoke-direct/range {v22 .. v30}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    move-object/from16 v0, v22

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v2
.end method

.method private static buildSettings(Landroid/content/Context;)Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcn/mhook/fragment/GlassItem;",
            ">;"
        }
    .end annotation

    .line 188
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 189
    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "v"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/tamsiree/rxkit/RxAppTool;->getAppVersionName(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 191
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcn/mhook/mhook/R$color;->md_primary:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v9

    .line 194
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$drawable;->ic_bug:I

    const/4 v12, 0x1

    const/4 v13, 0x0

    const-string/jumbo v6, "\u8c03\u8bd5\u6a21\u5f0f"

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 196
    new-instance v2, Lcn/mhook/fragment/GlassItem;

    sget v5, Lcn/mhook/mhook/R$drawable;->ic_fix:I

    new-instance v10, Lcn/mhook/fragment/HomePageBuilder$14;

    invoke-direct {v10, p0}, Lcn/mhook/fragment/HomePageBuilder$14;-><init>(Landroid/content/Context;)V

    const-string/jumbo v3, "\u68c0\u6d4b\u66f4\u65b0"

    const/4 v8, 0x0

    move v6, v9

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v10}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    move v9, v6

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 204
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$drawable;->ic_setting:I

    new-instance v13, Lcn/mhook/fragment/HomePageBuilder$15;

    invoke-direct {v13, p0}, Lcn/mhook/fragment/HomePageBuilder$15;-><init>(Landroid/content/Context;)V

    const-string v6, "AI\u8bbe\u7f6e"

    const-string/jumbo v7, "\u6a21\u578b\u5730\u5740 / Key / \u53c2\u6570"

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 208
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$drawable;->ic_doc:I

    new-instance v13, Lcn/mhook/fragment/HomePageBuilder$16;

    invoke-direct {v13, p0}, Lcn/mhook/fragment/HomePageBuilder$16;-><init>(Landroid/content/Context;)V

    const-string v6, "MCP\u8bbe\u7f6e"

    const-string v7, "MCP \u670d\u52a1\u5668\u4e0e\u540e\u7aef\u7ba1\u7406"

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 212
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$drawable;->ic_doc:I

    new-instance v13, Lcn/mhook/fragment/HomePageBuilder$17;

    invoke-direct {v13, p0}, Lcn/mhook/fragment/HomePageBuilder$17;-><init>(Landroid/content/Context;)V

    const-string/jumbo v6, "\u7528\u6237\u534f\u8bae"

    const-string/jumbo v7, "\u91cd\u65b0\u9605\u8bfb\u7528\u6237\u534f\u8bae\u4e0e\u4f7f\u7528\u9700\u77e5"

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$drawable;->ic_heart:I

    new-instance v13, Lcn/mhook/fragment/HomePageBuilder$18;

    invoke-direct {v13, p0}, Lcn/mhook/fragment/HomePageBuilder$18;-><init>(Landroid/content/Context;)V

    const-string/jumbo v6, "\u611f\u8c22\u9879\u76ee"

    const-string/jumbo v7, "\u672c\u5e94\u7528\u57fa\u4e8e\u4ee5\u4e0b\u5f00\u6e90\u9879\u76ee\u6784\u5efa"

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 220
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$drawable;->ic_shield:I

    new-instance v13, Lcn/mhook/fragment/HomePageBuilder$19;

    invoke-direct {v13, p0}, Lcn/mhook/fragment/HomePageBuilder$19;-><init>(Landroid/content/Context;)V

    const-string/jumbo v6, "\u63a8\u4ecb-\u667a\u76fe\u52a0\u56fa"

    const-string/jumbo v7, "\u4e3a\u4f60\u7684app\u4fdd\u9a7e\u62a4\u822a"

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 224
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$drawable;->ic_hook:I

    new-instance v13, Lcn/mhook/fragment/HomePageBuilder$20;

    invoke-direct {v13, p0}, Lcn/mhook/fragment/HomePageBuilder$20;-><init>(Landroid/content/Context;)V

    const-string/jumbo v6, "\u63a8\u4ecb-HookNext"

    const-string/jumbo v7, "\u57fa\u4e8e LSPosed \u7684\u5b89\u5353 Hook \u5de5\u5177"

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 228
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$drawable;->ic_gift:I

    new-instance v13, Lcn/mhook/fragment/HomePageBuilder$21;

    invoke-direct {v13, p0}, Lcn/mhook/fragment/HomePageBuilder$21;-><init>(Landroid/content/Context;)V

    const-string/jumbo v6, "\u6253\u8d4f\u652f\u6301"

    const/4 v7, 0x0

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 232
    new-instance v5, Lcn/mhook/fragment/GlassItem;

    sget v8, Lcn/mhook/mhook/R$mipmap;->ic_messaging_posttype_chat:I

    new-instance v13, Lcn/mhook/fragment/HomePageBuilder$22;

    invoke-direct {v13, p0}, Lcn/mhook/fragment/HomePageBuilder$22;-><init>(Landroid/content/Context;)V

    const-string/jumbo v6, "\u52a0\u5165\u4ea4\u6d41\u7fa4"

    const-string/jumbo v7, "\u70b9\u51fb\u52a0\u5165 QQ \u4ea4\u6d41\u7fa4"

    invoke-direct/range {v5 .. v13}, Lcn/mhook/fragment/GlassItem;-><init>(Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;IILandroid/view/View$OnClickListener;)V

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 108
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static openInlinePage(Landroid/content/Context;I)V
    .locals 1

    .line 241
    instance-of v0, p0, Lcn/mhook/activity/MainActivity;

    if-eqz v0, :cond_0

    .line 242
    check-cast p0, Lcn/mhook/activity/MainActivity;

    invoke-virtual {p0, p1}, Lcn/mhook/activity/MainActivity;->openInlinePage(I)V

    :cond_0
    return-void
.end method

.method public static openUrl(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .line 249
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    .line 250
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v1, 0x10000000

    .line 251
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 252
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 254
    :catchall_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u65e0\u6cd5\u6253\u5f00\u94fe\u63a5\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
