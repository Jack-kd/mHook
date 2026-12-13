.class public Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;
.super Ljava/lang/Object;
.source "QMUIFragmentLazyLifecycleOwner.java"

# interfaces
.implements Landroidx/lifecycle/LifecycleOwner;
.implements Landroidx/lifecycle/LifecycleObserver;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner$Callback;
    }
.end annotation


# instance fields
.field private mCallback:Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner$Callback;

.field private mIsViewVisible:Z

.field private mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

.field private mViewState:Landroidx/lifecycle/Lifecycle$State;


# direct methods
.method public constructor <init>(Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner$Callback;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mIsViewVisible:Z

    .line 30
    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->INITIALIZED:Landroidx/lifecycle/Lifecycle$State;

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mViewState:Landroidx/lifecycle/Lifecycle$State;

    .line 34
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mCallback:Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner$Callback;

    return-void
.end method

.method private handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V
    .locals 1

    .line 78
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->initialize()V

    .line 79
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {v0, p1}, Landroidx/lifecycle/LifecycleRegistry;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    return-void
.end method


# virtual methods
.method public getLifecycle()Landroidx/lifecycle/Lifecycle;
    .locals 1

    .line 73
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->initialize()V

    .line 74
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    return-object v0
.end method

.method initialize()V
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    if-nez v0, :cond_0

    .line 42
    new-instance v0, Landroidx/lifecycle/LifecycleRegistry;

    invoke-direct {v0, p0}, Landroidx/lifecycle/LifecycleRegistry;-><init>(Landroidx/lifecycle/LifecycleOwner;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    :cond_0
    return-void
.end method

.method isInitialized()Z
    .locals 1

    .line 67
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method onCreate(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_CREATE:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 85
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mCallback:Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner$Callback;

    invoke-interface {p1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner$Callback;->isVisibleToUser()Z

    move-result p1

    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mIsViewVisible:Z

    .line 86
    sget-object p1, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mViewState:Landroidx/lifecycle/Lifecycle$State;

    .line 87
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_CREATE:Landroidx/lifecycle/Lifecycle$Event;

    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    return-void
.end method

.method onDestroy(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 124
    sget-object p1, Landroidx/lifecycle/Lifecycle$State;->DESTROYED:Landroidx/lifecycle/Lifecycle$State;

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mViewState:Landroidx/lifecycle/Lifecycle$State;

    .line 125
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;

    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    return-void
.end method

.method onPause(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_PAUSE:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 108
    sget-object p1, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mViewState:Landroidx/lifecycle/Lifecycle$State;

    .line 109
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {p1}, Landroidx/lifecycle/LifecycleRegistry;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object p1

    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 110
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_PAUSE:Landroidx/lifecycle/Lifecycle$Event;

    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    :cond_0
    return-void
.end method

.method onResume(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_RESUME:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 100
    sget-object p1, Landroidx/lifecycle/Lifecycle$State;->RESUMED:Landroidx/lifecycle/Lifecycle$State;

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mViewState:Landroidx/lifecycle/Lifecycle$State;

    .line 101
    iget-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mIsViewVisible:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {p1}, Landroidx/lifecycle/LifecycleRegistry;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object p1

    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    if-ne p1, v0, :cond_0

    .line 102
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_RESUME:Landroidx/lifecycle/Lifecycle$Event;

    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    :cond_0
    return-void
.end method

.method onStart(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_START:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 92
    sget-object p1, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mViewState:Landroidx/lifecycle/Lifecycle$State;

    .line 93
    iget-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mIsViewVisible:Z

    if-eqz p1, :cond_0

    .line 94
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_START:Landroidx/lifecycle/Lifecycle$Event;

    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    :cond_0
    return-void
.end method

.method onStop(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 1
    .annotation runtime Landroidx/lifecycle/OnLifecycleEvent;
        value = .enum Landroidx/lifecycle/Lifecycle$Event;->ON_STOP:Landroidx/lifecycle/Lifecycle$Event;
    .end annotation

    .line 116
    sget-object p1, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mViewState:Landroidx/lifecycle/Lifecycle$State;

    .line 117
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    invoke-virtual {p1}, Landroidx/lifecycle/LifecycleRegistry;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object p1

    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 118
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_STOP:Landroidx/lifecycle/Lifecycle$Event;

    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->handleLifecycleEvent(Landroidx/lifecycle/Lifecycle$Event;)V

    :cond_0
    return-void
.end method

.method setViewVisible(Z)V
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mViewState:Landroidx/lifecycle/Lifecycle$State;

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/Lifecycle$State;->compareTo(Ljava/lang/Enum;)I

    move-result v0

    if-ltz v0, :cond_3

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->isInitialized()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mIsViewVisible:Z

    if-eqz p1, :cond_1

    .line 53
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mViewState:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/LifecycleRegistry;->markState(Landroidx/lifecycle/Lifecycle$State;)V

    return-void

    .line 55
    :cond_1
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mViewState:Landroidx/lifecycle/Lifecycle$State;

    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/Lifecycle$State;->compareTo(Ljava/lang/Enum;)I

    move-result p1

    if-lez p1, :cond_2

    .line 56
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    sget-object v0, Landroidx/lifecycle/Lifecycle$State;->CREATED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/LifecycleRegistry;->markState(Landroidx/lifecycle/Lifecycle$State;)V

    return-void

    .line 58
    :cond_2
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mLifecycleRegistry:Landroidx/lifecycle/LifecycleRegistry;

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/QMUIFragmentLazyLifecycleOwner;->mViewState:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/LifecycleRegistry;->markState(Landroidx/lifecycle/Lifecycle$State;)V

    :cond_3
    :goto_0
    return-void
.end method
