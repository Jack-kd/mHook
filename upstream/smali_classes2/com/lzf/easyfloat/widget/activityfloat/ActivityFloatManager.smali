.class public final Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;
.super Ljava/lang/Object;
.source "ActivityFloatManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nActivityFloatManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ActivityFloatManager.kt\ncom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager\n*L\n1#1,97:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000J\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0010\u0008\n\u0000\u0008\u0000\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u000e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cJ\u0017\u0010\r\u001a\u0004\u0018\u00010\n2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000f\u00a2\u0006\u0002\u0010\u0010J\u0014\u0010\u0011\u001a\u0004\u0018\u00010\u00122\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0002J\u0014\u0010\u0013\u001a\u0004\u0018\u00010\u00142\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000fJ\u001a\u0010\u0015\u001a\n \u0016*\u0004\u0018\u00010\u000f0\u000f2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0002J\u0012\u0010\u0017\u001a\u00020\u00182\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000fJ\u001a\u0010\u0019\u001a\u00020\n2\u0006\u0010\u001a\u001a\u00020\u00182\n\u0008\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000fJ\u001a\u0010\u001b\u001a\u0004\u0018\u00010\u00122\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u001c\u001a\u00020\u001dR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;",
        "",
        "activity",
        "Landroid/app/Activity;",
        "(Landroid/app/Activity;)V",
        "getActivity",
        "()Landroid/app/Activity;",
        "parentFrame",
        "Landroid/widget/FrameLayout;",
        "createFloat",
        "",
        "config",
        "Lcom/lzf/easyfloat/data/FloatConfig;",
        "dismiss",
        "tag",
        "",
        "(Ljava/lang/String;)Lkotlin/Unit;",
        "floatingView",
        "Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;",
        "getFloatView",
        "Landroid/view/View;",
        "getTag",
        "kotlin.jvm.PlatformType",
        "isShow",
        "",
        "setDragEnable",
        "dragEnable",
        "setVisibility",
        "visibility",
        "",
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

.field private parentFrame:Landroid/widget/FrameLayout;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    const-string v0, "activity"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->activity:Landroid/app/Activity;

    .line 17
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const-string v0, "activity.window"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const v0, 0x1020002

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "activity.window.decorVie\u2026yId(android.R.id.content)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->parentFrame:Landroid/widget/FrameLayout;

    return-void
.end method

.method private final floatingView(Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->parentFrame:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->getTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    return-object p1
.end method

.method public static synthetic getFloatView$default(Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;Ljava/lang/String;ILjava/lang/Object;)Landroid/view/View;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 85
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->getFloatView(Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method private final getTag(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    return-object p1

    .line 95
    :cond_0
    iget-object p1, p0, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    const-string v0, "activity.componentName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public static synthetic isShow$default(Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;Ljava/lang/String;ILjava/lang/Object;)Z
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    .line 73
    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->isShow(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static synthetic setDragEnable$default(Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;ZLjava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 78
    move-object p3, p2

    check-cast p3, Ljava/lang/String;

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->setDragEnable(ZLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final createFloat(Lcom/lzf/easyfloat/data/FloatConfig;)V
    .locals 7

    const-string v0, "config"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    new-instance v0, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    iget-object v1, p0, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->activity:Landroid/app/Activity;

    check-cast v1, Landroid/content/Context;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2, v3}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 29
    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatTag()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->getTag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->setTag(Ljava/lang/Object;)V

    .line 31
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 32
    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getWidthMatch()Z

    move-result v2

    const/4 v4, -0x1

    const/4 v5, -0x2

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v5

    .line 33
    :goto_0
    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getHeightMatch()Z

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    :cond_1
    move v4, v5

    .line 31
    :goto_1
    invoke-direct {v1, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 36
    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getLocationPair()Lkotlin/Pair;

    move-result-object v2

    new-instance v4, Lkotlin/Pair;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v4, v6, v5}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getGravity()I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 34
    :cond_2
    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 39
    invoke-virtual {v0, p1}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->setFloatConfig(Lcom/lzf/easyfloat/data/FloatConfig;)V

    .line 43
    iget-object v1, p0, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->parentFrame:Landroid/widget/FrameLayout;

    move-object v2, v0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 46
    invoke-virtual {p1, v2}, Lcom/lzf/easyfloat/data/FloatConfig;->setLayoutView(Landroid/view/View;)V

    .line 47
    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getCallbacks()Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;

    move-result-object v1

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    invoke-interface {v1, v4, v3, v2}, Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;->createdResult(ZLjava/lang/String;Landroid/view/View;)V

    .line 48
    :cond_3
    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatCallbacks()Lcom/lzf/easyfloat/interfaces/FloatCallbacks;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;->getBuilder()Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;->getCreatedResult$easyfloat_release()Lkotlin/jvm/functions/Function3;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p1, v1, v3, v0}, Lkotlin/jvm/functions/Function3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlin/Unit;

    :cond_4
    return-void
.end method

.method public final dismiss(Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    .line 54
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->floatingView(Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->exitAnim$easyfloat_release()V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final getActivity()Landroid/app/Activity;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->activity:Landroid/app/Activity;

    return-object v0
.end method

.method public final getFloatView(Ljava/lang/String;)Landroid/view/View;
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->floatingView(Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/lzf/easyfloat/data/FloatConfig;->getLayoutView()Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final isShow(Ljava/lang/String;)Z
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->floatingView(Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->getVisibility()I

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final setDragEnable(ZLjava/lang/String;)V
    .locals 0

    .line 79
    invoke-direct {p0, p2}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->floatingView(Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2, p1}, Lcom/lzf/easyfloat/data/FloatConfig;->setDragEnable(Z)V

    :cond_0
    return-void
.end method

.method public final setVisibility(Ljava/lang/String;I)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 1

    .line 59
    invoke-direct {p0, p1}, Lcom/lzf/easyfloat/widget/activityfloat/ActivityFloatManager;->floatingView(Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 60
    invoke-virtual {p1, p2}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->setVisibility(I)V

    const/16 v0, 0x8

    if-ne p2, v0, :cond_1

    .line 62
    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getCallbacks()Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;

    move-result-object p2

    if-eqz p2, :cond_0

    move-object v0, p1

    check-cast v0, Landroid/view/View;

    invoke-interface {p2, v0}, Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;->hide(Landroid/view/View;)V

    .line 63
    :cond_0
    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatCallbacks()Lcom/lzf/easyfloat/interfaces/FloatCallbacks;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;->getBuilder()Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;->getHide$easyfloat_release()Lkotlin/jvm/functions/Function1;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-interface {p2, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lkotlin/Unit;

    return-object p1

    .line 65
    :cond_1
    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getCallbacks()Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;

    move-result-object p2

    if-eqz p2, :cond_2

    move-object v0, p1

    check-cast v0, Landroid/view/View;

    invoke-interface {p2, v0}, Lcom/lzf/easyfloat/interfaces/OnFloatCallbacks;->show(Landroid/view/View;)V

    .line 66
    :cond_2
    invoke-virtual {p1}, Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;->getConfig()Lcom/lzf/easyfloat/data/FloatConfig;

    move-result-object p2

    invoke-virtual {p2}, Lcom/lzf/easyfloat/data/FloatConfig;->getFloatCallbacks()Lcom/lzf/easyfloat/interfaces/FloatCallbacks;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks;->getBuilder()Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/lzf/easyfloat/interfaces/FloatCallbacks$Builder;->getShow$easyfloat_release()Lkotlin/jvm/functions/Function1;

    move-result-object p2

    if-eqz p2, :cond_3

    invoke-interface {p2, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lkotlin/Unit;

    :cond_3
    return-object p1

    :cond_4
    const/4 p1, 0x0

    return-object p1
.end method
