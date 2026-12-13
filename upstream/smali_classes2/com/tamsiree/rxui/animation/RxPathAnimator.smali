.class public final Lcom/tamsiree/rxui/animation/RxPathAnimator;
.super Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;
.source "RxPathAnimator.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\u000f\u0012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0002\u0010\u0004J\u001a\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lcom/tamsiree/rxui/animation/RxPathAnimator;",
        "Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;",
        "config",
        "Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;",
        "(Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;)V",
        "mCounter",
        "Ljava/util/concurrent/atomic/AtomicInteger;",
        "mHandler",
        "Landroid/os/Handler;",
        "start",
        "",
        "child",
        "Landroid/view/View;",
        "parent",
        "Landroid/view/ViewGroup;",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private final mCounter:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final mHandler:Landroid/os/Handler;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;)V
    .locals 1

    if-nez p1, :cond_0

    .line 29
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;-><init>(Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;)V

    .line 30
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object p1, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator;->mCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 53
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method public static final synthetic access$getMCounter$p(Lcom/tamsiree/rxui/animation/RxPathAnimator;)Ljava/util/concurrent/atomic/AtomicInteger;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator;->mCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    return-object p0
.end method

.method public static final synthetic access$getMHandler$p(Lcom/tamsiree/rxui/animation/RxPathAnimator;)Landroid/os/Handler;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator;->mHandler:Landroid/os/Handler;

    return-object p0
.end method


# virtual methods
.method public start(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 4

    const-string v0, "child"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    if-nez p2, :cond_0

    .line 33
    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/animation/RxPathAnimator;->getMConfig()Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    move-result-object v1

    iget v1, v1, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->heartWidth:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/animation/RxPathAnimator;->getMConfig()Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    move-result-object v2

    iget v2, v2, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->heartHeight:I

    invoke-direct {v0, v1, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p2, p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 34
    new-instance v0, Lcom/tamsiree/rxui/animation/FloatAnimation;

    iget-object v1, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator;->mCounter:Ljava/util/concurrent/atomic/AtomicInteger;

    move-object v2, p2

    check-cast v2, Landroid/view/View;

    const/4 v3, 0x2

    invoke-virtual {p0, v1, v2, v3}, Lcom/tamsiree/rxui/animation/RxPathAnimator;->createPath(Ljava/util/concurrent/atomic/AtomicInteger;Landroid/view/View;I)Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/animation/RxPathAnimator;->randomRotation()F

    move-result v3

    invoke-direct {v0, v1, v3, v2, p1}, Lcom/tamsiree/rxui/animation/FloatAnimation;-><init>(Landroid/graphics/Path;FLandroid/view/View;Landroid/view/View;)V

    .line 35
    invoke-virtual {p0}, Lcom/tamsiree/rxui/animation/RxPathAnimator;->getMConfig()Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    move-result-object v1

    iget v1, v1, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->animDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/animation/FloatAnimation;->setDuration(J)V

    .line 36
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    check-cast v1, Landroid/view/animation/Interpolator;

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/animation/FloatAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 37
    new-instance v1, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;

    invoke-direct {v1, p0, p2, p1}, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;-><init>(Lcom/tamsiree/rxui/animation/RxPathAnimator;Landroid/view/ViewGroup;Landroid/view/View;)V

    check-cast v1, Landroid/view/animation/Animation$AnimationListener;

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/animation/FloatAnimation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 48
    new-instance p2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    check-cast p2, Landroid/view/animation/Interpolator;

    invoke-virtual {v0, p2}, Lcom/tamsiree/rxui/animation/FloatAnimation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 49
    check-cast v0, Landroid/view/animation/Animation;

    invoke-virtual {p1, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    return-void
.end method
