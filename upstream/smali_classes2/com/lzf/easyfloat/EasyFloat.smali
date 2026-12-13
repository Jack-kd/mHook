.class public final Lcom/lzf/easyfloat/EasyFloat;
.super Ljava/lang/Object;
.source "EasyFloat.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lzf/easyfloat/EasyFloat$Builder;,
        Lcom/lzf/easyfloat/EasyFloat$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0004\u0018\u0000 \u00042\u00020\u0001:\u0002\u0003\u0004B\u0005\u00a2\u0006\u0002\u0010\u0002\u00a8\u0006\u0005"
    }
    d2 = {
        "Lcom/lzf/easyfloat/EasyFloat;",
        "",
        "()V",
        "Builder",
        "Companion",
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
.field public static final Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

.field private static activityWr:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static isDebug:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getActivityWr$cp()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 24
    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->activityWr:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method public static final synthetic access$isDebug$cp()Z
    .locals 1

    .line 24
    sget-boolean v0, Lcom/lzf/easyfloat/EasyFloat;->isDebug:Z

    return v0
.end method

.method public static final synthetic access$setActivityWr$cp(Ljava/lang/ref/WeakReference;)V
    .locals 0

    .line 24
    sput-object p0, Lcom/lzf/easyfloat/EasyFloat;->activityWr:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static final synthetic access$setDebug$cp(Z)V
    .locals 0

    .line 24
    sput-boolean p0, Lcom/lzf/easyfloat/EasyFloat;->isDebug:Z

    return-void
.end method

.method public static final appFloatDragEnable(Z)V
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, p0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->appFloatDragEnable$default(Lcom/lzf/easyfloat/EasyFloat$Companion;ZLjava/lang/String;ILjava/lang/Object;)V

    return-void
.end method

.method public static final appFloatDragEnable(ZLjava/lang/String;)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->appFloatDragEnable(ZLjava/lang/String;)V

    return-void
.end method

.method public static final appFloatIsShow()Z
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->appFloatIsShow$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static final appFloatIsShow(Ljava/lang/String;)Z
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->appFloatIsShow(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final clearFilters()Lkotlin/Unit;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->clearFilters$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static final clearFilters(Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->clearFilters(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final dismiss()Lkotlin/Unit;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-static {v0, v1, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->dismiss$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static final dismiss(Landroid/app/Activity;)Lkotlin/Unit;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, p0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->dismiss$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final dismiss(Landroid/app/Activity;Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->dismiss(Landroid/app/Activity;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final dismissAppFloat()Lkotlin/Unit;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->dismissAppFloat$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static final dismissAppFloat(Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->dismissAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final varargs filterActivities(Ljava/lang/String;[Ljava/lang/Class;)V
    .locals 1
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

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->filterActivities(Ljava/lang/String;[Ljava/lang/Class;)V

    return-void
.end method

.method public static final varargs filterActivities([Ljava/lang/Class;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, p0, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->filterActivities$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;[Ljava/lang/Class;ILjava/lang/Object;)V

    return-void
.end method

.method public static final filterActivity(Landroid/app/Activity;)Ljava/lang/Boolean;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, p0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->filterActivity$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final filterActivity(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->filterActivity(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final getAppFloatView()Landroid/view/View;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getAppFloatView$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public static final getAppFloatView(Ljava/lang/String;)Landroid/view/View;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getAppFloatView(Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static final getFloatView()Landroid/view/View;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-static {v0, v1, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getFloatView$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public static final getFloatView(Landroid/app/Activity;)Landroid/view/View;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, p0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getFloatView$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static final getFloatView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->getFloatView(Landroid/app/Activity;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public static final hide()Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-static {v0, v1, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->hide$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object v0

    return-object v0
.end method

.method public static final hide(Landroid/app/Activity;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, p0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->hide$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p0

    return-object p0
.end method

.method public static final hide(Landroid/app/Activity;Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->hide(Landroid/app/Activity;Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p0

    return-object p0
.end method

.method public static final hideAppFloat()Lkotlin/Unit;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->hideAppFloat$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static final hideAppFloat(Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->hideAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final init(Landroid/app/Application;)V
    .locals 4
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, p0, v3, v1, v2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->init$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Application;ZILjava/lang/Object;)V

    return-void
.end method

.method public static final init(Landroid/app/Application;Z)V
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->init(Landroid/app/Application;Z)V

    return-void
.end method

.method public static final isShow()Ljava/lang/Boolean;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-static {v0, v1, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->isShow$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public static final isShow(Landroid/app/Activity;)Ljava/lang/Boolean;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, p0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->isShow$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final isShow(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->isShow(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final removeFilter(Landroid/app/Activity;)Ljava/lang/Boolean;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, p0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->removeFilter$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final removeFilter(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->removeFilter(Landroid/app/Activity;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final varargs removeFilters(Ljava/lang/String;[Ljava/lang/Class;)V
    .locals 1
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

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->removeFilters(Ljava/lang/String;[Ljava/lang/Class;)V

    return-void
.end method

.method public static final varargs removeFilters([Ljava/lang/Class;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)V"
        }
    .end annotation

    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, p0, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->removeFilters$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;[Ljava/lang/Class;ILjava/lang/Object;)V

    return-void
.end method

.method public static final setDragEnable(Landroid/app/Activity;Z)Lkotlin/Unit;
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move v2, p1

    invoke-static/range {v0 .. v5}, Lcom/lzf/easyfloat/EasyFloat$Companion;->setDragEnable$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;ZLjava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final setDragEnable(Landroid/app/Activity;ZLjava/lang/String;)Lkotlin/Unit;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1, p2}, Lcom/lzf/easyfloat/EasyFloat$Companion;->setDragEnable(Landroid/app/Activity;ZLjava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final setDragEnable(Z)Lkotlin/Unit;
    .locals 6
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v4, 0x5

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    move v2, p0

    invoke-static/range {v0 .. v5}, Lcom/lzf/easyfloat/EasyFloat$Companion;->setDragEnable$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;ZLjava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final show()Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x3

    invoke-static {v0, v1, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->show$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object v0

    return-object v0
.end method

.method public static final show(Landroid/app/Activity;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {v0, p0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->show$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Landroid/app/Activity;Ljava/lang/String;ILjava/lang/Object;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p0

    return-object p0
.end method

.method public static final show(Landroid/app/Activity;Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0, p1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->show(Landroid/app/Activity;Ljava/lang/String;)Lcom/lzf/easyfloat/widget/activityfloat/FloatingView;

    move-result-object p0

    return-object p0
.end method

.method public static final showAppFloat()Lkotlin/Unit;
    .locals 3
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lcom/lzf/easyfloat/EasyFloat$Companion;->showAppFloat$default(Lcom/lzf/easyfloat/EasyFloat$Companion;Ljava/lang/String;ILjava/lang/Object;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method

.method public static final showAppFloat(Ljava/lang/String;)Lkotlin/Unit;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->showAppFloat(Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static final with(Landroid/app/Activity;)Lcom/lzf/easyfloat/EasyFloat$Builder;
    .locals 1
    .annotation runtime Lkotlin/jvm/JvmStatic;
    .end annotation

    sget-object v0, Lcom/lzf/easyfloat/EasyFloat;->Companion:Lcom/lzf/easyfloat/EasyFloat$Companion;

    invoke-virtual {v0, p0}, Lcom/lzf/easyfloat/EasyFloat$Companion;->with(Landroid/app/Activity;)Lcom/lzf/easyfloat/EasyFloat$Builder;

    move-result-object p0

    return-object p0
.end method
