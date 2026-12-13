.class public final Lcom/lzf/easyfloat/utils/LifecycleUtils;
.super Ljava/lang/Object;
.source "LifecycleUtils.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nLifecycleUtils.kt\nKotlin\n*S Kotlin\n*F\n+ 1 LifecycleUtils.kt\ncom/lzf/easyfloat/utils/LifecycleUtils\n+ 2 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,84:1\n149#2,2:85\n149#2,2:87\n*E\n*S KotlinDebug\n*F\n+ 1 LifecycleUtils.kt\ncom/lzf/easyfloat/utils/LifecycleUtils\n*L\n56#1,2:85\n73#1,2:87\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u00c0\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010\u0007\u001a\u00020\u0008H\u0002J\u0012\u0010\t\u001a\u00020\u00082\u0008\u0010\n\u001a\u0004\u0018\u00010\u000bH\u0002J\u0008\u0010\u000c\u001a\u00020\rH\u0002J\u000e\u0010\u000e\u001a\u00020\u00082\u0006\u0010\u0005\u001a\u00020\u0006J#\u0010\u000f\u001a\u0004\u0018\u00010\u00082\u0008\u0008\u0002\u0010\u0010\u001a\u00020\r2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0012H\u0002\u00a2\u0006\u0002\u0010\u0013R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/lzf/easyfloat/utils/LifecycleUtils;",
        "",
        "()V",
        "activityCount",
        "",
        "application",
        "Landroid/app/Application;",
        "checkHide",
        "",
        "checkShow",
        "activity",
        "Landroid/app/Activity;",
        "isForeground",
        "",
        "setLifecycleCallbacks",
        "setVisible",
        "isShow",
        "tag",
        "",
        "(ZLjava/lang/String;)Lkotlin/Unit;",
        "easyfloat_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0xf
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/lzf/easyfloat/utils/LifecycleUtils;

.field private static activityCount:I

.field private static application:Landroid/app/Application;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 14
    new-instance v0, Lcom/lzf/easyfloat/utils/LifecycleUtils;

    invoke-direct {v0}, Lcom/lzf/easyfloat/utils/LifecycleUtils;-><init>()V

    sput-object v0, Lcom/lzf/easyfloat/utils/LifecycleUtils;->INSTANCE:Lcom/lzf/easyfloat/utils/LifecycleUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$checkHide(Lcom/lzf/easyfloat/utils/LifecycleUtils;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Lcom/lzf/easyfloat/utils/LifecycleUtils;->checkHide()V

    return-void
.end method

.method public static final synthetic access$checkShow(Lcom/lzf/easyfloat/utils/LifecycleUtils;Landroid/app/Activity;)V
    .locals 0

    .line 14
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/utils/LifecycleUtils;->checkShow(Landroid/app/Activity;)V

    return-void
.end method

.method public static final synthetic access$getActivityCount$p(Lcom/lzf/easyfloat/utils/LifecycleUtils;)I
    .locals 0

    .line 14
    sget p0, Lcom/lzf/easyfloat/utils/LifecycleUtils;->activityCount:I

    return p0
.end method

.method public static final synthetic access$setActivityCount$p(Lcom/lzf/easyfloat/utils/LifecycleUtils;I)V
    .locals 0

    .line 14
    sput p1, Lcom/lzf/easyfloat/utils/LifecycleUtils;->activityCount:I

    return-void
.end method

.method private final checkHide()V
    .locals 5

    .line 72
    invoke-direct {p0}, Lcom/lzf/easyfloat/utils/LifecycleUtils;->isForeground()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 73
    :cond_0
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->getFloatMap()Ljava/util/Map;

    move-result-object v0

    .line 87
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    .line 75
    sget-object v3, Lcom/lzf/easyfloat/utils/LifecycleUtils;->INSTANCE:Lcom/lzf/easyfloat/utils/LifecycleUtils;

    invoke-virtual {v1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lzf/easyfloat/data/FloatConfig;->getShowPattern()Lcom/lzf/easyfloat/enums/ShowPattern;

    move-result-object v1

    sget-object v4, Lcom/lzf/easyfloat/enums/ShowPattern;->FOREGROUND:Lcom/lzf/easyfloat/enums/ShowPattern;

    if-eq v1, v4, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-direct {v3, v1, v2}, Lcom/lzf/easyfloat/utils/LifecycleUtils;->setVisible(ZLjava/lang/String;)Lkotlin/Unit;

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method private final checkShow(Landroid/app/Activity;)V
    .locals 6

    if-nez p1, :cond_0

    goto :goto_1

    .line 56
    :cond_0
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    invoke-virtual {v0}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->getFloatMap()Ljava/util/Map;

    move-result-object v0

    .line 85
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;

    .line 59
    invoke-virtual {v1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lzf/easyfloat/data/FloatConfig;->getShowPattern()Lcom/lzf/easyfloat/enums/ShowPattern;

    move-result-object v3

    sget-object v4, Lcom/lzf/easyfloat/enums/ShowPattern;->BACKGROUND:Lcom/lzf/easyfloat/enums/ShowPattern;

    if-ne v3, v4, :cond_2

    sget-object v1, Lcom/lzf/easyfloat/utils/LifecycleUtils;->INSTANCE:Lcom/lzf/easyfloat/utils/LifecycleUtils;

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2}, Lcom/lzf/easyfloat/utils/LifecycleUtils;->setVisible(ZLjava/lang/String;)Lkotlin/Unit;

    goto :goto_0

    .line 61
    :cond_2
    invoke-virtual {v1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/lzf/easyfloat/data/FloatConfig;->getNeedShow$easyfloat_release()Z

    move-result v3

    if-eqz v3, :cond_1

    sget-object v3, Lcom/lzf/easyfloat/utils/LifecycleUtils;->INSTANCE:Lcom/lzf/easyfloat/utils/LifecycleUtils;

    .line 62
    invoke-virtual {v1}, Lcom/lzf/easyfloat/widget/appfloat/AppFloatManager;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object v1

    invoke-virtual {v1}, Lcom/lzf/easyfloat/data/FloatConfig;->getFilterSet()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    const-string v5, "activity.componentName"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 61
    invoke-direct {v3, v1, v2}, Lcom/lzf/easyfloat/utils/LifecycleUtils;->setVisible(ZLjava/lang/String;)Lkotlin/Unit;

    goto :goto_0

    :cond_3
    :goto_1
    return-void
.end method

.method private final isForeground()Z
    .locals 1

    .line 79
    sget v0, Lcom/lzf/easyfloat/utils/LifecycleUtils;->activityCount:I

    if-lez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private final setVisible(ZLjava/lang/String;)Lkotlin/Unit;
    .locals 6

    .line 82
    sget-object v0, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->INSTANCE:Lcom/lzf/easyfloat/widget/appfloat/FloatManager;

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move v1, p1

    move-object v2, p2

    invoke-static/range {v0 .. v5}, Lcom/lzf/easyfloat/widget/appfloat/FloatManager;->visible$default(Lcom/lzf/easyfloat/widget/appfloat/FloatManager;ZLjava/lang/String;ZILjava/lang/Object;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method static synthetic setVisible$default(Lcom/lzf/easyfloat/utils/LifecycleUtils;ZLjava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    .line 81
    invoke-direct {p0}, Lcom/lzf/easyfloat/utils/LifecycleUtils;->isForeground()Z

    move-result p1

    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/lzf/easyfloat/utils/LifecycleUtils;->setVisible(ZLjava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final setLifecycleCallbacks(Landroid/app/Application;)V
    .locals 1

    const-string v0, "application"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    sput-object p1, Lcom/lzf/easyfloat/utils/LifecycleUtils;->application:Landroid/app/Application;

    .line 21
    new-instance v0, Lcom/lzf/easyfloat/utils/LifecycleUtils$setLifecycleCallbacks$1;

    invoke-direct {v0}, Lcom/lzf/easyfloat/utils/LifecycleUtils$setLifecycleCallbacks$1;-><init>()V

    check-cast v0, Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    return-void
.end method
