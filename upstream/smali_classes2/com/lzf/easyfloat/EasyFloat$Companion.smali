.class public final Lcom/lzf/easyfloat/EasyFloat$Companion;
.super Ljava/lang/Object;
.source "EasyFloat.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/lzf/easyfloat/EasyFloat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEasyFloat.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EasyFloat.kt\ncom/lzf/easyfloat/EasyFloat$Companion\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,283:1\n10761#2,2:284\n10761#2,2:286\n*E\n*S KotlinDebug\n*F\n+ 1 EasyFloat.kt\ncom/lzf/easyfloat/EasyFloat$Companion\n*L\n142#1,2:284\n152#1,2:286\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000f\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\t\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u001c\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u00072\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007J\u0014\u0010\u0011\u001a\u00020\u00072\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007J\u001b\u0010\u0012\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007\u00a2\u0006\u0002\u0010\u0013J\'\u0010\u0014\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007\u00a2\u0006\u0002\u0010\u0016J\u001b\u0010\u0017\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007\u00a2\u0006\u0002\u0010\u0013J5\u0010\u0018\u001a\u00020\r2\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u001a\u0010\u0019\u001a\u000e\u0012\n\u0008\u0001\u0012\u0006\u0012\u0002\u0008\u00030\u001b0\u001a\"\u0006\u0012\u0002\u0008\u00030\u001bH\u0007\u00a2\u0006\u0002\u0010\u001cJ#\u0010\u001d\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0015\u001a\u00020\u00052\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007\u00a2\u0006\u0002\u0010\u001eJ\u0016\u0010\u001f\u001a\u0004\u0018\u00010 2\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007J\u0014\u0010!\u001a\u0004\u0018\u00010\"2\u0008\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0002J\"\u0010#\u001a\u0004\u0018\u00010 2\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007J\"\u0010$\u001a\u0004\u0018\u00010%2\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007J\u001b\u0010&\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007\u00a2\u0006\u0002\u0010\u0013J\u001a\u0010\'\u001a\u00020\r2\u0006\u0010(\u001a\u00020)2\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u0007J\'\u0010*\u001a\u0004\u0018\u00010\u00072\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007\u00a2\u0006\u0002\u0010\u001eJ\u0014\u0010+\u001a\u0004\u0018\u00010,2\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0005H\u0002J#\u0010-\u001a\u0004\u0018\u00010\u00072\u0006\u0010\u0015\u001a\u00020\u00052\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007\u00a2\u0006\u0002\u0010\u001eJ5\u0010.\u001a\u00020\r2\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u00102\u001a\u0010\u0019\u001a\u000e\u0012\n\u0008\u0001\u0012\u0006\u0012\u0002\u0008\u00030\u001b0\u001a\"\u0006\u0012\u0002\u0008\u00030\u001bH\u0007\u00a2\u0006\u0002\u0010\u001cJ/\u0010/\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u000e\u001a\u00020\u00072\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007\u00a2\u0006\u0002\u00100J\"\u00101\u001a\u0004\u0018\u00010%2\n\u0008\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007J\u001b\u00102\u001a\u0004\u0018\u00010\r2\n\u0008\u0002\u0010\u000f\u001a\u0004\u0018\u00010\u0010H\u0007\u00a2\u0006\u0002\u0010\u0013J\u0010\u00103\u001a\u0002042\u0006\u0010\u0015\u001a\u00020\u0005H\u0007R\u0016\u0010\u0003\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0006\u001a\u00020\u0007X\u0080\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0008\u0010\t\"\u0004\u0008\n\u0010\u000b\u00a8\u00065"
    }
    d2 = {
        "Lcom/lzf/easyfloat/EasyFloat$Companion;",
        "",
        "()V",
        "activityWr",
        "Ljava/lang/ref/WeakReference;",
        "Landroid/app/Activity;",
        "isDebug",
        "",
        "isDebug$easyfloat_release",
        "()Z",
        "setDebug$easyfloat_release",
        "(Z)V",
        "appFloatDragEnable",
        "",
        "dragEnable",
        "tag",
        "",
        "appFloatIsShow",
        "clearFilters",
        "(Ljava/lang/String;)Lkotlin/Unit;",
        "dismiss",
        "activity",
        "(Landroid/app/Activity;Ljava/lang/String;)Lkotlin/Unit;",
        "dismissAppFloat",
        "filterActivities",
        "clazz",
        "",
        "Ljava/lang/Class;",
        "(Ljava/lang/String;[Ljava/lang/Class;)V",
        "filterActivity",
        "(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;",
        "getAppFloatView",
        "Landroid/view/View;",
        "getConfig",
        "Lcom/lzf/easyfloat/data/FloatConfig;",
        "getFloatView",
        "hide",
        "Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;",
        "hideAppFloat",
        "init",
        "application",
        "Landroid/app/Application;",
        "isShow",
        "manager",
        "Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;",
        "removeFilter",
        "removeFilters",
        "setDragEnable",
        "(Landroid/app/Activity;ZLjava/lang/String;)Lkotlin/Unit;",
        "show",
        "showAppFloat",
        "with",
        "Lcom/lzf/easyfloat/EasyFloat$Builder;",
        "easyfloat_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Lcom/lzf/easyfloat/EasyFloat$Companion;-><init>()V

    return-void
.end method

.method public static synthetic appFloatDragEnable$default(Lcom/lzf/easyfloat/EasyFloat$Companion;ZLjava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 114
    move-object p3, p2

    check-cast p3, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->appFloatDragEnable(ZLjava/lang/String;)V

    return-void
.end method

.method public static synthetic appFloatIsShow$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 122
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->appFloatIsShow(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic clearFilters$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 156
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->clearFilters(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic dismiss$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;
    .locals 1

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    .line 49
    move-object p1, v0

    check-cast p1, Landroid/app/Activity;

    move-object p1, v0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move-object p2, v0

    check-cast p2, Ljava/lang/String;

    move-object p2, v0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->dismiss(Landroid/app/Activity;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic dismissAppFloat$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 93
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->dismissAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic filterActivities$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;[Ljava/lang/Class;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    .line 141
    move-object p3, p1

    check-cast p3, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->filterActivities(Ljava/lang/String;[Ljava/lang/Class;)V

    return-void
.end method

.method public static synthetic filterActivity$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Boolean;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 136
    move-object p3, p2

    check-cast p3, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->filterActivity(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getAppFloatView$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Landroid/view/View;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 129
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getAppFloatView(Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private final getConfig(Ljava/lang/String;)Lcom/lzf/easyfloat/data/FloatConfig;
    .locals 1

    .line 161
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->getAppFloatManager(Ljava/lang/String;)Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public static synthetic getFloatView$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Landroid/view/View;
    .locals 1

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    .line 76
    move-object p1, v0

    check-cast p1, Landroid/app/Activity;

    move-object p1, v0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move-object p2, v0

    check-cast p2, Ljava/lang/String;

    move-object p2, v0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getFloatView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic hide$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 1

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    .line 54
    move-object p1, v0

    check-cast p1, Landroid/app/Activity;

    move-object p1, v0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move-object p2, v0

    check-cast p2, Ljava/lang/String;

    move-object p2, v0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->hide(Landroid/app/Activity;Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic hideAppFloat$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 100
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->hideAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic init$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Application;ZILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 33
    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->init(Landroid/app/Application;Z)V

    return-void
.end method

.method public static synthetic isShow$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Boolean;
    .locals 1

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    .line 69
    move-object p1, v0

    check-cast p1, Landroid/app/Activity;

    move-object p1, v0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move-object p2, v0

    check-cast p2, Ljava/lang/String;

    move-object p2, v0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->isShow(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private final manager(Landroid/app/Activity;)Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;
    .locals 1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    goto :goto_0

    .line 83
    :cond_0
    invoke-static {}, Lcom/lzf/easyfloat/EasyFloat;->access$getActivityWr$cp()Ljava/lang/ref/WeakReference;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_0
    if-eqz p1, :cond_2

    .line 84
    new-instance v0, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;

    invoke-direct {v0, p1}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;-><init>(Landroid/app/Activity;)V

    :cond_2
    return-object v0
.end method

.method public static synthetic removeFilter$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Boolean;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 146
    move-object p3, p2

    check-cast p3, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->removeFilter(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic removeFilters$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;[Ljava/lang/Class;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    const/4 p1, 0x0

    .line 151
    move-object p3, p1

    check-cast p3, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->removeFilters(Ljava/lang/String;[Ljava/lang/Class;)V

    return-void
.end method

.method public static synthetic setDragEnable$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;ZLjava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;
    .locals 1

    and-int/lit8 p5, p4, 0x1

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    .line 64
    move-object p1, v0

    check-cast p1, Landroid/app/Activity;

    move-object p1, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move-object p3, v0

    check-cast p3, Ljava/lang/String;

    move-object p3, v0

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/lzf/easyfloat/EasyFloat$Companion;->setDragEnable(Landroid/app/Activity;ZLjava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic show$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 1

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    .line 59
    move-object p1, v0

    check-cast p1, Landroid/app/Activity;

    move-object p1, v0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move-object p2, v0

    check-cast p2, Ljava/lang/String;

    move-object p2, v0

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->show(Landroid/app/Activity;Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic showAppFloat$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 107
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->showAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final appFloatDragEnable(Z)V
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->appFloatDragEnable$default(Lcom/lzf/easyfloat/EasyFloat$Companion;ZLjava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public final appFloatDragEnable(ZLjava/lang/String;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 115
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getConfig(Ljava/lang/String;)Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setDragEnable(Z)V

    :cond_0
    return-void
.end method

.method public final appFloatIsShow()Z
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->appFloatIsShow$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final appFloatIsShow(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 122
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getConfig(Ljava/lang/String;)Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getConfig(Ljava/lang/String;)Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->isShow()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public final clearFilters()Lkotlin/Unit;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->clearFilters$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public final clearFilters(Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 156
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getConfig(Ljava/lang/String;)Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getFilterSet()Ljava/util/Set;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final dismiss()Lkotlin/Unit;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {p0, v0, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->dismiss$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public final dismiss(Landroid/app/Activity;)Lkotlin/Unit;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->dismiss$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public final dismiss(Landroid/app/Activity;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 50
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->manager(Landroid/app/Activity;)Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->dismiss(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final dismissAppFloat()Lkotlin/Unit;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->dismissAppFloat$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public final dismissAppFloat(Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 93
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->dismiss(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public final varargs filterActivities(Ljava/lang/String;[Ljava/lang/Class;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "clazz"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 284
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    .line 142
    sget-object v3, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {v3, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getConfig(Ljava/lang/String;)Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/lzf/easyfloat/data/FloatConfig;->getFilterSet()Ljava/util/Set;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v4, "c.name"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final varargs filterActivities([Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, p1, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->filterActivities$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;[Ljava/lang/Class;ILjava/lang/Object;)V

    return-void
.end method

.method public final filterActivity(Landroid/app/Activity;)Ljava/lang/Boolean;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->filterActivity$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public final filterActivity(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getConfig(Ljava/lang/String;)Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getFilterSet()Ljava/util/Set;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    const-string v0, "activity.componentName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "activity.componentName.className"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getAppFloatView()Landroid/view/View;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getAppFloatView$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final getAppFloatView(Ljava/lang/String;)Landroid/view/View;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 129
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getConfig(Ljava/lang/String;)Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getLayoutView()Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getFloatView()Landroid/view/View;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {p0, v0, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getFloatView$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final getFloatView(Landroid/app/Activity;)Landroid/view/View;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getFloatView$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public final getFloatView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 77
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->manager(Landroid/app/Activity;)Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->getFloatView(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final hide()Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {p0, v0, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->hide$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object v0

    return-object v0
.end method

.method public final hide(Landroid/app/Activity;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->hide$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p1

    return-object p1
.end method

.method public final hide(Landroid/app/Activity;Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 55
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->manager(Landroid/app/Activity;)Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;

    move-result-object p1

    if-eqz p1, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p1, p2, v0}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->setVisibility(Ljava/lang/String;I)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final hideAppFloat()Lkotlin/Unit;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->hideAppFloat$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public final hideAppFloat(Ljava/lang/String;)Lkotlin/Unit;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 100
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1, v1}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->visible(ZLjava/lang/String;Z)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public final init(Landroid/app/Application;)V
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, p1, v2, v0, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->init$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Application;ZILjava/lang/Object;)V

    return-void
.end method

.method public final init(Landroid/app/Application;Z)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {p0, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->setDebug$easyfloat_release(Z)V

    .line 36
    sget-object p2, Lcom/lzf/easyfloat/utils/LifecycleUtils;->INSTANCE:Lcom/lzf/easyfloat/utils/LifecycleUtils;

    invoke-virtual {p2, p1}, Lcom/lzf/easyfloat/utils/LifecycleUtils;->setLifecycleCallbacks(Landroid/app/Application;)V

    return-void
.end method

.method public final isDebug$easyfloat_release()Z
    .locals 1

    .line 27
    invoke-static {}, Lcom/lzf/easyfloat/EasyFloat;->access$isDebug$cp()Z

    move-result v0

    return v0
.end method

.method public final isShow()Ljava/lang/Boolean;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {p0, v0, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->isShow$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public final isShow(Landroid/app/Activity;)Ljava/lang/Boolean;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->isShow$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public final isShow(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 69
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->manager(Landroid/app/Activity;)Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->isShow(Ljava/lang/String;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final removeFilter(Landroid/app/Activity;)Ljava/lang/Boolean;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->removeFilter$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

.method public final removeFilter(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 147
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getConfig(Ljava/lang/String;)Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getFilterSet()Ljava/util/Set;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    const-string v0, "activity.componentName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final varargs removeFilters(Ljava/lang/String;[Ljava/lang/Class;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "clazz"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 286
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    .line 152
    sget-object v3, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {v3, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getConfig(Ljava/lang/String;)Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/lzf/easyfloat/data/FloatConfig;->getFilterSet()Ljava/util/Set;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final varargs removeFilters([Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, p1, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->removeFilters$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;[Ljava/lang/Class;ILjava/lang/Object;)V

    return-void
.end method

.method public final setDebug$easyfloat_release(Z)V
    .locals 0

    .line 27
    invoke-static {p1}, Lcom/lzf/easyfloat/EasyFloat;->access$setDebug$cp(Z)V

    return-void
.end method

.method public final setDragEnable(Landroid/app/Activity;Z)Lkotlin/Unit;
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    invoke-static/range {v0 .. v5}, Lcom/lzf/easyfloat/EasyFloat$Companion;->setDragEnable$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;ZLjava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public final setDragEnable(Landroid/app/Activity;ZLjava/lang/String;)Lkotlin/Unit;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 65
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->manager(Landroid/app/Activity;)Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1, p2, p3}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->setDragEnable(ZLjava/lang/String;)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final setDragEnable(Z)Lkotlin/Unit;
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v4, 0x5

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v2, p1

    invoke-static/range {v0 .. v5}, Lcom/lzf/easyfloat/EasyFloat$Companion;->setDragEnable$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;ZLjava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public final show()Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-static {p0, v0, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->show$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object v0

    return-object v0
.end method

.method public final show(Landroid/app/Activity;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p0, p1, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->show$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p1

    return-object p1
.end method

.method public final show(Landroid/app/Activity;Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 60
    move-object v0, p0

    check-cast v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->manager(Landroid/app/Activity;)Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->setVisibility(Ljava/lang/String;I)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final showAppFloat()Lkotlin/Unit;
    .locals 2
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->showAppFloat$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public final showAppFloat(Ljava/lang/String;)Lkotlin/Unit;
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    .line 107
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v1, 0x1

    const/4 v3, 0x0

    move-object v2, p1

    invoke-static/range {v0 .. v5}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->visible$default(Lcom/lzf/easyfloat/widget/appfloat/FloatManager;ZLjava/lang/String;ZILjava/lang/Object;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public final with(Landroid/app/Activity;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 41
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v0}, Lcom/lzf/easyfloat/EasyFloat;->access$setActivityWr$cp(Ljava/lang/ref/WeakReference;)V

    .line 42
    new-instance v0, Lcom/lzf/easyfloat/EasyFloat$Builder;

    invoke-direct {v0, p1}, Lcom/lzf/easyfloat/EasyFloat$Builder;-><init>(Landroid/app/Activity;)V

    return-object v0
.end method
