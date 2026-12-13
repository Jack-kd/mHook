.class public abstract Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;
.super Ljava/lang/Object;
.source "RxAbstractPathAnimator.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008&\u0018\u00002\u00020\u0001:\u0001\u0018B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u001e\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u0010J\u0006\u0010\u0011\u001a\u00020\u0012J\u001a\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u000e2\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0017H&R\u0014\u0010\u0002\u001a\u00020\u0003X\u0084\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006R\u000e\u0010\u0007\u001a\u00020\u0008X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;",
        "",
        "mConfig",
        "Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;",
        "(Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;)V",
        "getMConfig",
        "()Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;",
        "mRandom",
        "Ljava/util/Random;",
        "createPath",
        "Landroid/graphics/Path;",
        "counter",
        "Ljava/util/concurrent/atomic/AtomicInteger;",
        "view",
        "Landroid/view/View;",
        "factor",
        "",
        "randomRotation",
        "",
        "start",
        "",
        "child",
        "parent",
        "Landroid/view/ViewGroup;",
        "Config",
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
.field private final mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

.field private final mRandom:Ljava/util/Random;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;)V
    .locals 1

    const-string v0, "mConfig"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    .line 30
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mRandom:Ljava/util/Random;

    return-void
.end method


# virtual methods
.method public final createPath(Ljava/util/concurrent/atomic/AtomicInteger;Landroid/view/View;I)Landroid/graphics/Path;
    .locals 10

    const-string v0, "counter"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    iget-object v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mRandom:Ljava/util/Random;

    .line 38
    iget-object v1, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->getXRand()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    .line 39
    iget-object v2, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->getXRand()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    .line 40
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    iget-object v3, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->getInitY()I

    move-result v3

    sub-int/2addr p2, v3

    .line 41
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->intValue()I

    move-result p1

    mul-int/lit8 p1, p1, 0xf

    iget-object v3, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->getAnimLength()I

    move-result v3

    mul-int/2addr v3, p3

    add-int/2addr p1, v3

    iget-object p3, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    invoke-virtual {p3}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->getAnimLengthRand()I

    move-result p3

    invoke-virtual {v0, p3}, Ljava/util/Random;->nextInt(I)I

    move-result p3

    add-int/2addr p1, p3

    .line 42
    iget-object p3, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    invoke-virtual {p3}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->getBezierFactor()I

    move-result p3

    div-int p3, p1, p3

    .line 43
    iget-object v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->getXPointFactor()I

    move-result v0

    add-int/2addr v1, v0

    .line 44
    iget-object v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->getXPointFactor()I

    move-result v0

    add-int/2addr v2, v0

    sub-int v0, p2, p1

    .line 46
    div-int/lit8 p1, p1, 0x2

    sub-int p1, p2, p1

    .line 47
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 48
    iget-object v4, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    invoke-virtual {v4}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->getInitX()I

    move-result v4

    int-to-float v4, v4

    int-to-float p2, p2

    invoke-virtual {v3, v4, p2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 49
    iget-object v4, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    invoke-virtual {v4}, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;->getInitX()I

    move-result v4

    int-to-float v4, v4

    int-to-float p3, p3

    sub-float v5, p2, p3

    int-to-float v6, v1

    int-to-float v9, p1

    add-float v7, v9, p3

    move v8, v6

    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v4, v6

    .line 50
    invoke-virtual {v3, v4, v9}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float v5, v9, p3

    int-to-float v6, v2

    int-to-float v9, v0

    add-float v7, v9, p3

    move v8, v6

    .line 51
    invoke-virtual/range {v3 .. v9}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    return-object v3
.end method

.method protected final getMConfig()Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;
    .locals 1

    .line 29
    iget-object v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mConfig:Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator$Config;

    return-object v0
.end method

.method public final randomRotation()F
    .locals 2

    .line 32
    iget-object v0, p0, Lcom/tamsiree/rxui/animation/RxAbstractPathAnimator;->mRandom:Ljava/util/Random;

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    const v1, 0x41e4cccd    # 28.6f

    mul-float/2addr v0, v1

    const v1, 0x4164cccd    # 14.3f

    sub-float/2addr v0, v1

    return v0
.end method

.method public abstract start(Landroid/view/View;Landroid/view/ViewGroup;)V
.end method
