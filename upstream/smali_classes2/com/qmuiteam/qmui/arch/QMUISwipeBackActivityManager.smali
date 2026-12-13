.class public Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;
.super Ljava/lang/Object;
.source "QMUISwipeBackActivityManager.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# static fields
.field private static sInstance:Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;


# instance fields
.field private mActivityStack:Ljava/util/Stack;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Stack<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/util/Stack;

    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->mActivityStack:Ljava/util/Stack;

    return-void
.end method

.method public static getInstance()Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;
    .locals 2

    .line 36
    sget-object v0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->sInstance:Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;

    if-eqz v0, :cond_0

    return-object v0

    .line 37
    :cond_0
    new-instance v0, Ljava/lang/IllegalAccessError;

    const-string v1, "the QMUISwipeBackActivityManager is not initialized; please call QMUISwipeBackActivityManager.init(Application) in your application."

    invoke-direct {v0, v1}, Ljava/lang/IllegalAccessError;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static init(Landroid/app/Application;)V
    .locals 1

    .line 47
    sget-object v0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->sInstance:Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;

    if-nez v0, :cond_0

    .line 48
    new-instance v0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;

    invoke-direct {v0}, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;-><init>()V

    sput-object v0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->sInstance:Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;

    .line 49
    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public canSwipeBack()Z
    .locals 2

    .line 119
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->mActivityStack:Ljava/util/Stack;

    invoke-virtual {v0}, Ljava/util/Stack;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getPenultimateActivity(Landroid/app/Activity;)Landroid/app/Activity;
    .locals 5

    const/4 v0, 0x0

    .line 99
    :try_start_0
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->mActivityStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2

    .line 100
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->mActivityStack:Ljava/util/Stack;

    invoke-virtual {v1}, Ljava/util/Stack;->size()I

    move-result v3

    const/4 v4, 0x2

    sub-int/2addr v3, v4

    invoke-virtual {v1, v3}, Ljava/util/Stack;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 102
    :try_start_1
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 103
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->mActivityStack:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-lez p1, :cond_0

    .line 106
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->mActivityStack:Ljava/util/Stack;

    sub-int/2addr p1, v2

    invoke-virtual {v0, p1}, Ljava/util/Stack;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;

    return-object p1

    .line 107
    :cond_0
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->mActivityStack:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->size()I

    move-result p1

    if-ne p1, v4, :cond_1

    .line 109
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->mActivityStack:Ljava/util/Stack;

    invoke-virtual {p1}, Ljava/util/Stack;->lastElement()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/Activity;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    return-object p1

    :cond_1
    return-object v1

    :catch_0
    move-object v0, v1

    nop

    :catch_1
    :cond_2
    return-object v0
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 55
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->mActivityStack:Ljava/util/Stack;

    invoke-virtual {p2, p1}, Ljava/util/Stack;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUISwipeBackActivityManager;->mActivityStack:Ljava/util/Stack;

    invoke-virtual {v0, p1}, Ljava/util/Stack;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method
