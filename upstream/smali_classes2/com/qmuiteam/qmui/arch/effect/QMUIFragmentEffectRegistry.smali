.class public Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;
.super Landroidx/lifecycle/ViewModel;
.source "QMUIFragmentEffectRegistry.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FragmentEffectRegistry"


# instance fields
.field private final mEffectTypeToRcs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/effect/Effect;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final transient mKeyToHandler:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;",
            ">;"
        }
    .end annotation
.end field

.field private final mNextRc:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 40
    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    .line 44
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->mNextRc:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->mKeyToHandler:Ljava/util/Map;

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->mEffectTypeToRcs:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public notifyEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/qmuiteam/qmui/arch/effect/Effect;",
            ">(TT;)V"
        }
    .end annotation

    .line 108
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->mKeyToHandler:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 109
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->mKeyToHandler:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;

    if-eqz v1, :cond_0

    .line 110
    invoke-virtual {v1, p1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->shouldHandleEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 111
    invoke-virtual {v1, p1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->pushOrHandleEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method protected onCleared()V
    .locals 3

    .line 208
    invoke-super {p0}, Landroidx/lifecycle/ViewModel;->onCleared()V

    .line 209
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->mKeyToHandler:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 210
    iget-object v2, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->mKeyToHandler:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;

    if-eqz v1, :cond_0

    .line 212
    invoke-virtual {v1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->cancel()V

    goto :goto_0

    .line 215
    :cond_1
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->mKeyToHandler:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public register(Landroidx/lifecycle/LifecycleOwner;Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;)Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistration;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/qmuiteam/qmui/arch/effect/Effect;",
            ">(",
            "Landroidx/lifecycle/LifecycleOwner;",
            "Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler<",
            "TT;>;)",
            "Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistration;"
        }
    .end annotation

    .line 65
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->mNextRc:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    .line 66
    invoke-interface {p1}, Landroidx/lifecycle/LifecycleOwner;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object p1

    .line 67
    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->mKeyToHandler:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;

    invoke-direct {v3, p2, p1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;-><init>(Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;Landroidx/lifecycle/Lifecycle;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    new-instance p2, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$1;

    invoke-direct {p2, p0, v0}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$1;-><init>(Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;I)V

    invoke-virtual {p1, p2}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    .line 77
    new-instance p1, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$2;

    invoke-direct {p1, p0, v0}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$2;-><init>(Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;I)V

    return-object p1
.end method

.method final unregister(I)V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;->mKeyToHandler:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;

    if-eqz p1, :cond_0

    .line 96
    invoke-virtual {p1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->cancel()V

    :cond_0
    return-void
.end method
