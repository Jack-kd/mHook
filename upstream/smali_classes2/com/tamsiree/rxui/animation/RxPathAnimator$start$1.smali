.class public final Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;
.super Ljava/lang/Object;
.source "RxPathAnimator.kt"

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/animation/RxPathAnimator;->start(Landroid/view/View;Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/tamsiree/rxui/animation/RxPathAnimator$start$1",
        "Landroid/view/animation/Animation$AnimationListener;",
        "onAnimationEnd",
        "",
        "animation",
        "Landroid/view/animation/Animation;",
        "onAnimationRepeat",
        "onAnimationStart",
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
.field final synthetic $child:Landroid/view/View;

.field final synthetic $parent:Landroid/view/ViewGroup;

.field final synthetic this$0:Lcom/tamsiree/rxui/animation/RxPathAnimator;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/animation/RxPathAnimator;Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    .line 37
    iput-object p1, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;->this$0:Lcom/tamsiree/rxui/animation/RxPathAnimator;

    iput-object p2, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;->$parent:Landroid/view/ViewGroup;

    iput-object p3, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;->$child:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    iget-object p1, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;->this$0:Lcom/tamsiree/rxui/animation/RxPathAnimator;

    invoke-static {p1}, Lcom/tamsiree/rxui/animation/RxPathAnimator;->access$getMHandler$p(Lcom/tamsiree/rxui/animation/RxPathAnimator;)Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1$onAnimationEnd$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1$onAnimationEnd$1;-><init>(Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;)V

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 40
    iget-object p1, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;->this$0:Lcom/tamsiree/rxui/animation/RxPathAnimator;

    invoke-static {p1}, Lcom/tamsiree/rxui/animation/RxPathAnimator;->access$getMCounter$p(Lcom/tamsiree/rxui/animation/RxPathAnimator;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .locals 1

    const-string v0, "animation"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    iget-object p1, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;->this$0:Lcom/tamsiree/rxui/animation/RxPathAnimator;

    invoke-static {p1}, Lcom/tamsiree/rxui/animation/RxPathAnimator;->access$getMCounter$p(Lcom/tamsiree/rxui/animation/RxPathAnimator;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    return-void
.end method
