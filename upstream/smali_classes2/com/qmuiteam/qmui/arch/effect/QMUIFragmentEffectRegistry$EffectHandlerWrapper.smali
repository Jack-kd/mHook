.class Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;
.super Ljava/lang/Object;
.source "QMUIFragmentEffectRegistry.java"

# interfaces
.implements Landroidx/lifecycle/LifecycleEventObserver;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EffectHandlerWrapper"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/qmuiteam/qmui/arch/effect/Effect;",
        ">",
        "Ljava/lang/Object;",
        "Landroidx/lifecycle/LifecycleEventObserver;"
    }
.end annotation


# instance fields
.field final mEffectType:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/effect/Effect;",
            ">;"
        }
    .end annotation
.end field

.field mEffects:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "TT;>;"
        }
    .end annotation
.end field

.field final mHandler:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler<",
            "TT;>;"
        }
    .end annotation
.end field

.field final mLifecycle:Landroidx/lifecycle/Lifecycle;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;Landroidx/lifecycle/Lifecycle;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler<",
            "TT;>;",
            "Landroidx/lifecycle/Lifecycle;",
            ")V"
        }
    .end annotation

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 119
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mEffects:Ljava/util/ArrayList;

    .line 123
    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mHandler:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;

    .line 124
    iput-object p2, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mLifecycle:Landroidx/lifecycle/Lifecycle;

    .line 125
    invoke-virtual {p2, p0}, Landroidx/lifecycle/Lifecycle;->addObserver(Landroidx/lifecycle/LifecycleObserver;)V

    .line 126
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->getHandlerEffectType(Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;)Ljava/lang/Class;

    move-result-object p1

    iput-object p1, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mEffectType:Ljava/lang/Class;

    return-void
.end method

.method private getHandlerEffectType(Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;)Ljava/lang/Class;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;",
            ")",
            "Ljava/lang/Class<",
            "+",
            "Lcom/qmuiteam/qmui/arch/effect/Effect;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 133
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_0

    .line 134
    invoke-virtual {p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v2

    const-class v3, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;

    if-eq v2, v3, :cond_0

    .line 135
    invoke-virtual {p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p1

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 138
    invoke-virtual {p1}, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;

    move-result-object p1

    .line 139
    instance-of v2, p1, Ljava/lang/reflect/ParameterizedType;

    if-eqz v2, :cond_1

    .line 140
    check-cast p1, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {p1}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object p1

    .line 141
    array-length v2, p1

    if-lez v2, :cond_1

    .line 142
    aget-object p1, p1, v0

    check-cast p1, Ljava/lang/Class;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v1, p1

    :catchall_0
    :cond_1
    if-nez v1, :cond_2

    .line 154
    const-string p1, "Error to get FragmentEffectHandler\'s generic parameter type"

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "FragmentEffectRegistry"

    invoke-static {v2, p1, v0}, Lcom/qmuiteam/qmui/QMUILog;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_2
    return-object v1
.end method


# virtual methods
.method cancel()V
    .locals 1

    .line 201
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mLifecycle:Landroidx/lifecycle/Lifecycle;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/Lifecycle;->removeObserver(Landroidx/lifecycle/LifecycleObserver;)V

    const/4 v0, 0x0

    .line 202
    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mEffects:Ljava/util/ArrayList;

    return-void
.end method

.method public onStateChanged(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Lifecycle$Event;)V
    .locals 1

    .line 185
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_START:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_1

    .line 186
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mEffects:Ljava/util/ArrayList;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    .line 187
    iget-object p1, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mEffects:Ljava/util/ArrayList;

    const/4 p2, 0x0

    .line 188
    iput-object p2, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mEffects:Ljava/util/ArrayList;

    .line 189
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 190
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mHandler:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/qmuiteam/qmui/arch/effect/Effect;

    invoke-virtual {p2, p1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;->handleEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)V

    return-void

    .line 192
    :cond_0
    iget-object p2, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mHandler:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;

    invoke-virtual {p2, p1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;->handleEffect(Ljava/util/List;)V

    return-void

    .line 195
    :cond_1
    sget-object p1, Landroidx/lifecycle/Lifecycle$Event;->ON_DESTROY:Landroidx/lifecycle/Lifecycle$Event;

    if-ne p2, p1, :cond_2

    .line 196
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->cancel()V

    :cond_2
    return-void
.end method

.method pushOrHandleEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)V
    .locals 2

    .line 169
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mHandler:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;->provideHandlePolicy()Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler$HandlePolicy;

    move-result-object v0

    .line 170
    sget-object v1, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler$HandlePolicy;->Immediately:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler$HandlePolicy;

    if-eq v0, v1, :cond_2

    sget-object v1, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler$HandlePolicy;->ImmediatelyIfStarted:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler$HandlePolicy;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mLifecycle:Landroidx/lifecycle/Lifecycle;

    .line 172
    invoke-virtual {v0}, Landroidx/lifecycle/Lifecycle;->getCurrentState()Landroidx/lifecycle/Lifecycle$State;

    move-result-object v0

    sget-object v1, Landroidx/lifecycle/Lifecycle$State;->STARTED:Landroidx/lifecycle/Lifecycle$State;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/Lifecycle$State;->isAtLeast(Landroidx/lifecycle/Lifecycle$State;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 177
    :cond_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mEffects:Ljava/util/ArrayList;

    if-nez v0, :cond_1

    .line 178
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mEffects:Ljava/util/ArrayList;

    .line 180
    :cond_1
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mEffects:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void

    .line 173
    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mHandler:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;->handleEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)V

    return-void
.end method

.method shouldHandleEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)Z
    .locals 2

    .line 163
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    iget-object v1, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mEffectType:Ljava/lang/Class;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectRegistry$EffectHandlerWrapper;->mHandler:Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;

    invoke-virtual {v0, p1}, Lcom/qmuiteam/qmui/arch/effect/QMUIFragmentEffectHandler;->shouldHandleEffect(Lcom/qmuiteam/qmui/arch/effect/Effect;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
