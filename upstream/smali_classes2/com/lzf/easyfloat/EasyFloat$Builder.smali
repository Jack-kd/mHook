.class public final Lcom/lzf/easyfloat/EasyFloat$Builder;
.super Ljava/lang/Object;
.source "EasyFloat.kt"

# interfaces
.implements Lcom/lzf/easyfloat/interfaces/OnPermissionResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lzf/easyfloat/EasyFloat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEasyFloat.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EasyFloat.kt\ncom/lzf/easyfloat/EasyFloat$Builder\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,283:1\n10761#2,2:284\n*E\n*S KotlinDebug\n*F\n+ 1 EasyFloat.kt\ncom/lzf/easyfloat/EasyFloat$Builder\n*L\n239#1,2:284\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u008e\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\u0007\u001a\u00020\u0008H\u0002J\u0008\u0010\t\u001a\u00020\u0008H\u0002J\u000e\u0010\n\u001a\u00020\u00002\u0006\u0010\n\u001a\u00020\u000bJ\u0010\u0010\u000c\u001a\u00020\u00002\u0006\u0010\u000c\u001a\u00020\rH\u0007J\u0010\u0010\u000e\u001a\u00020\u00082\u0006\u0010\u000f\u001a\u00020\u000bH\u0016J#\u0010\u0010\u001a\u00020\u00002\u001b\u0010\u0011\u001a\u0017\u0012\u0008\u0012\u00060\u0013R\u00020\u0014\u0012\u0004\u0012\u00020\u00080\u0012\u00a2\u0006\u0002\u0008\u0015J\u000e\u0010\u0016\u001a\u00020\u00002\u0006\u0010\u0017\u001a\u00020\u0018J\u0010\u0010\u0019\u001a\u00020\u00002\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u001bJ\u0010\u0010\u001c\u001a\u00020\u00002\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u001eJ\u000e\u0010\u001f\u001a\u00020\u00002\u0006\u0010 \u001a\u00020!J\u000e\u0010\"\u001a\u00020\u00002\u0006\u0010#\u001a\u00020\u000bJ\'\u0010$\u001a\u00020\u00002\u001a\u0010%\u001a\u000e\u0012\n\u0008\u0001\u0012\u0006\u0012\u0002\u0008\u00030\'0&\"\u0006\u0012\u0002\u0008\u00030\'\u00a2\u0006\u0002\u0010(J$\u0010)\u001a\u00020\u00002\u0006\u0010*\u001a\u00020+2\u0008\u0008\u0002\u0010,\u001a\u00020+2\u0008\u0008\u0002\u0010-\u001a\u00020+H\u0007J\u001c\u0010.\u001a\u00020\u00002\u0006\u0010/\u001a\u00020+2\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0007J\u0016\u00100\u001a\u00020\u00002\u0006\u00101\u001a\u00020+2\u0006\u00102\u001a\u00020+J\u001a\u00103\u001a\u00020\u00002\u0008\u0008\u0002\u00104\u001a\u00020\u000b2\u0008\u0008\u0002\u00105\u001a\u00020\u000bJ\u000e\u00106\u001a\u00020\u00002\u0006\u00107\u001a\u000208J\u000e\u00109\u001a\u00020\u00002\u0006\u0010:\u001a\u00020;J\u0010\u0010<\u001a\u00020\u00002\u0008\u0010=\u001a\u0004\u0018\u00010>J\u0006\u0010?\u001a\u00020\u0008R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006@"
    }
    d2 = {
        "Lcom/lzf/easyfloat/EasyFloat$Builder;",
        "Lcom/lzf/easyfloat/interfaces/OnPermissionResult;",
        "activity",
        "Landroid/app/Activity;",
        "(Landroid/app/Activity;)V",
        "config",
        "Lcom/lzf/easyfloat/data/FloatConfig;",
        "createActivityFloat",
        "",
        "createAppFloat",
        "hasEditText",
        "",
        "invokeView",
        "Lcom/lzf/easyfloat/interfaces/OnInvokeView;",
        "permissionResult",
        "isOpen",
        "registerCallback",
        "builder",
        "Lkotlin/Function1;",
        "Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;",
        "Lcom/lzf/easyfloat/interfaces/FloatCallbacks;",
        "Lkotlin/ExtensionFunctionType;",
        "registerCallbacks",
        "callbacks",
        "Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;",
        "setAnimator",
        "floatAnimator",
        "Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;",
        "setAppFloatAnimator",
        "appFloatAnimator",
        "Lcom/lzf/easyfloat/interfaces/OnAppFloatAnimator;",
        "setDisplayHeight",
        "displayHeight",
        "Lcom/lzf/easyfloat/interfaces/OnDisplayHeight;",
        "setDragEnable",
        "dragEnable",
        "setFilter",
        "clazz",
        "",
        "Ljava/lang/Class;",
        "([Ljava/lang/Class;)Lcom/lzf/easyfloat/EasyFloat$Builder;",
        "setGravity",
        "gravity",
        "",
        "offsetX",
        "offsetY",
        "setLayout",
        "layoutId",
        "setLocation",
        "x",
        "y",
        "setMatchParent",
        "widthMatch",
        "heightMatch",
        "setShowPattern",
        "showPattern",
        "Lcom/lzf/easyfloat/enums/ShowPattern;",
        "setSidePattern",
        "sidePattern",
        "Lcom/lzf/easyfloat/enums/SidePattern;",
        "setTag",
        "floatTag",
        "",
        "show",
        "easyfloat_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final config:Lcom/lzf/easyfloat/data/FloatConfig;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "activity"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 168
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lcom/lzf/easyfloat/EasyFloat$Builder;->activity:Landroid/app/Activity;

    .line 171
    new-instance v3, Lcom/lzf/easyfloat/data/FloatConfig;

    const v28, 0xffffff

    const/16 v29, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    invoke-direct/range {v3 .. v29}, Lcom/lzf/easyfloat/data/FloatConfig;-><init>(Ljava/lang/Integer;Landroid/view/View;Ljava/lang/String;ZZZZZLcom/lzf/easyfloat/enums/SidePattern;Lcom/lzf/easyfloat/enums/ShowPattern;ZZILkotlin/Pair;Lkotlin/Pair;Lcom/lzf/easyfloat/interfaces/OnInvokeView;Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;Lcom/lzf/easyfloat/interfaces/FloatCallbacks;Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;Lcom/lzf/easyfloat/interfaces/OnAppFloatAnimator;Lcom/lzf/easyfloat/interfaces/OnDisplayHeight;Ljava/util/Set;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    iput-object v3, v0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    return-void
.end method

.method private final createActivityFloat()V
    .locals 2

    .line 266
    new-instance v0, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;

    iget-object v1, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->activity:Landroid/app/Activity;

    invoke-direct {v0, v1}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;-><init>(Landroid/app/Activity;)V

    iget-object v1, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, v1}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->createFloat(Lcom/lzf/easyfloat/data/FloatConfig;)V

    return-void
.end method

.method private final createAppFloat()V
    .locals 3

    .line 271
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    iget-object v1, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->activity:Landroid/app/Activity;

    check-cast v1, Landroid/content/Context;

    iget-object v2, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, v1, v2}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->create(Landroid/content/Context;Lcom/lzf/easyfloat/data/FloatConfig;)V

    return-void
.end method

.method public static synthetic setGravity$default(Lcom/lzf/easyfloat/EasyFloat$Builder;IIIILjava/lang/Object;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move p3, v0

    .line 186
    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setGravity(III)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic setLayout$default(Lcom/lzf/easyfloat/EasyFloat$Builder;ILcom/lzf/easyfloat/interfaces/OnInvokeView;ILjava/lang/Object;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 180
    move-object p3, p2

    check-cast p3, Lcom/lzf/easyfloat/interfaces/OnInvokeView;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setLayout(ILcom/lzf/easyfloat/interfaces/OnInvokeView;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic setMatchParent$default(Lcom/lzf/easyfloat/EasyFloat$Builder;ZZILjava/lang/Object;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    move p1, v0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move p2, v0

    .line 231
    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setMatchParent(ZZ)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final hasEditText(Z)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    .line 200
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setHasEditText(Z)V

    return-object p0
.end method

.method public final invokeView(Lcom/lzf/easyfloat/interfaces/OnInvokeView;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1
    .annotation runtime Lkotlin/Deprecated;
        message = "\u5efa\u8bae\u76f4\u63a5\u5728 setLayout \u8bbe\u7f6e\u8be6\u7ec6\u5e03\u5c40"
    .end annotation

    const-string v0, "invokeView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 203
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setInvokeView(Lcom/lzf/easyfloat/interfaces/OnInvokeView;)V

    return-object p0
.end method

.method public permissionResult(Z)V
    .locals 3

    if-eqz p1, :cond_0

    .line 276
    invoke-direct {p0}, Lcom/lzf/easyfloat/EasyFloat$Builder;->createAppFloat()V

    return-void

    .line 277
    :cond_0
    iget-object p1, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getCallbacks()Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    const-string v2, "\u7cfb\u7edf\u6d6e\u7a97\u6743\u9650\u4e0d\u8db3\uff0c\u5f00\u542f\u5931\u8d25"

    if-eqz p1, :cond_1

    invoke-interface {p1, v1, v2, v0}, Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;->createdResult(ZLjava/lang/String;Landroid/view/View;)V

    .line 278
    :cond_1
    iget-object p1, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatCallbacks()Lcom/lzf/easyfloat/interfaces/FloatCallbacks;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;->getBuilder()Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;->getCreatedResult$easyfloat_release()Lkotlin/jvm/functions/Function3;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p1, v1, v2, v0}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/Unit;

    .line 279
    :cond_2
    sget-object p1, Lcom/lzf/easyfloat/utils/Logger;->INSTANCE:Lcom/lzf/easyfloat/utils/Logger;

    invoke-virtual {p1, v2}, Lcom/lzf/easyfloat/utils/Logger;->w(Ljava/lang/Object;)V

    return-void
.end method

.method public final registerCallback(Lkotlin/jvm/functions/Function1;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;",
            "Lkotlin/Unit;",
            ">;)",
            "Lcom/lzf/easyfloat/EasyFloat$Builder;"
        }
    .end annotation

    const-string v0, "builder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 215
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    .line 216
    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    new-instance v1, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;

    invoke-direct {v1}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;-><init>()V

    invoke-virtual {v1, p1}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;->registerListener(Lkotlin/jvm/functions/Function1;)V

    invoke-virtual {v0, v1}, Lcom/lzf/easyfloat/data/FloatConfig;->setFloatCallbacks(Lcom/lzf/easyfloat/interfaces/FloatCallbacks;)V

    return-object p0
.end method

.method public final registerCallbacks(Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    const-string v0, "callbacks"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setCallbacks(Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;)V

    return-object p0
.end method

.method public final setAnimator(Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    .line 220
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setFloatAnimator(Lcom/lzf/easyfloat/interfaces/OnFloatAnimator;)V

    return-object p0
.end method

.method public final setAppFloatAnimator(Lcom/lzf/easyfloat/interfaces/OnAppFloatAnimator;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    .line 223
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setAppFloatAnimator(Lcom/lzf/easyfloat/interfaces/OnAppFloatAnimator;)V

    return-object p0
.end method

.method public final setDisplayHeight(Lcom/lzf/easyfloat/interfaces/OnDisplayHeight;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    const-string v0, "displayHeight"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 229
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setDisplayHeight(Lcom/lzf/easyfloat/interfaces/OnDisplayHeight;)V

    return-object p0
.end method

.method public final setDragEnable(Z)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    .line 195
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setDragEnable(Z)V

    return-object p0
.end method

.method public final varargs setFilter([Ljava/lang/Class;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)",
            "Lcom/lzf/easyfloat/EasyFloat$Builder;"
        }
    .end annotation

    const-string v0, "clazz"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 239
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    .line 284
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 241
    iget-object v3, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v3}, Lcom/lzf/easyfloat/data/FloatConfig;->getFilterSet()Ljava/util/Set;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "it.name"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 243
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->activity:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    const-string v4, "activity.componentName"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/lzf/easyfloat/data/FloatConfig;->setFilterSelf$easyfloat_release(Z)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method public final setGravity(I)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 6

    const/4 v4, 0x6

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    invoke-static/range {v0 .. v5}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setGravity$default(Lcom/lzf/easyfloat/EasyFloat$Builder;IIIILjava/lang/Object;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final setGravity(II)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 6

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-static/range {v0 .. v5}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setGravity$default(Lcom/lzf/easyfloat/EasyFloat$Builder;IIIILjava/lang/Object;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final setGravity(III)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    .line 186
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    .line 187
    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setGravity(I)V

    .line 188
    iget-object p1, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    new-instance v0, Lkotlin/Pair;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {v0, p2, p3}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v0}, Lcom/lzf/easyfloat/data/FloatConfig;->setOffsetPair(Lkotlin/Pair;)V

    return-object p0
.end method

.method public final setLayout(I)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Builder;->setLayout$default(Lcom/lzf/easyfloat/EasyFloat$Builder;ILcom/lzf/easyfloat/interfaces/OnInvokeView;ILjava/lang/Object;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object p1

    return-object p1
.end method

.method public final setLayout(ILcom/lzf/easyfloat/interfaces/OnInvokeView;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    .line 180
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    .line 181
    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setLayoutId(Ljava/lang/Integer;)V

    .line 182
    iget-object p1, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p1, p2}, Lcom/lzf/easyfloat/data/FloatConfig;->setInvokeView(Lcom/lzf/easyfloat/interfaces/OnInvokeView;)V

    return-object p0
.end method

.method public final setLocation(II)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 2

    .line 191
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    new-instance v1, Lkotlin/Pair;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-direct {v1, p1, p2}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/lzf/easyfloat/data/FloatConfig;->setLocationPair(Lkotlin/Pair;)V

    return-object p0
.end method

.method public final setMatchParent(ZZ)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    .line 231
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    .line 232
    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setWidthMatch(Z)V

    .line 233
    iget-object p1, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {p1, p2}, Lcom/lzf/easyfloat/data/FloatConfig;->setHeightMatch(Z)V

    return-object p0
.end method

.method public final setShowPattern(Lcom/lzf/easyfloat/enums/ShowPattern;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    const-string v0, "showPattern"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 177
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setShowPattern(Lcom/lzf/easyfloat/enums/ShowPattern;)V

    return-object p0
.end method

.method public final setSidePattern(Lcom/lzf/easyfloat/enums/SidePattern;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    const-string v0, "sidePattern"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 174
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setSidePattern(Lcom/lzf/easyfloat/enums/SidePattern;)V

    return-object p0
.end method

.method public final setTag(Ljava/lang/String;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1

    .line 193
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setFloatTag(Ljava/lang/String;)V

    return-object p0
.end method

.method public final show()V
    .locals 4

    .line 250
    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->getLayoutId()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 252
    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->getShowPattern()Lcom/lzf/easyfloat/enums/ShowPattern;

    move-result-object v0

    sget-object v1, Lcom/lzf/easyfloat/enums/ShowPattern;->CURRENT_ACTIVITY:Lcom/lzf/easyfloat/enums/ShowPattern;

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lcom/lzf/easyfloat/EasyFloat$Builder;->createActivityFloat()V

    return-void

    .line 254
    :cond_0
    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->activity:Landroid/app/Activity;

    check-cast v0, Landroid/content/Context;

    invoke-static {v0}, Lcom/lzf/easyfloat/permission/PermissionUtils;->checkPermission(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/lzf/easyfloat/EasyFloat$Builder;->createAppFloat()V

    return-void

    .line 256
    :cond_1
    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->activity:Landroid/app/Activity;

    move-object v1, p0

    check-cast v1, Lcom/lzf/easyfloat/interfaces/OnPermissionResult;

    invoke-static {v0, v1}, Lcom/lzf/easyfloat/permission/PermissionUtils;->requestPermission(Landroid/app/Activity;Lcom/lzf/easyfloat/interfaces/OnPermissionResult;)V

    return-void

    .line 258
    :cond_2
    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->getCallbacks()Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-string v3, "\u672a\u8bbe\u7f6e\u6d6e\u7a97\u5e03\u5c40\u6587\u4ef6"

    if-eqz v0, :cond_3

    invoke-interface {v0, v2, v3, v1}, Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;->createdResult(ZLjava/lang/String;Landroid/view/View;)V

    .line 259
    :cond_3
    iget-object v0, p0, Lcom/lzf/easyfloat/EasyFloat$Builder;->config:Lcom/lzf/easyfloat/data/FloatConfig;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatCallbacks()Lcom/lzf/easyfloat/interfaces/FloatCallbacks;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;->getBuilder()Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;->getCreatedResult$easyfloat_release()Lkotlin/jvm/functions/Function3;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v2, v3, v1}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lkotlin/Unit;

    .line 260
    :cond_4
    sget-object v0, Lcom/lzf/easyfloat/utils/Logger;->INSTANCE:Lcom/lzf/easyfloat/utils/Logger;

    invoke-virtual {v0, v3}, Lcom/lzf/easyfloat/utils/Logger;->w(Ljava/lang/Object;)V

    return-void
.end method
