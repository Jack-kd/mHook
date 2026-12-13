.class public final Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;
.super Ljava/lang/Object;
.source "RxAnimationTool.kt"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxkit/RxAnimationTool;->cardFilpAnimation(Landroid/view/View;Landroid/view/View;)V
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
        "\u0000\u0019\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\t"
    }
    d2 = {
        "com/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1",
        "Landroid/animation/Animator$AnimatorListener;",
        "onAnimationCancel",
        "",
        "arg0",
        "Landroid/animation/Animator;",
        "onAnimationEnd",
        "onAnimationRepeat",
        "onAnimationStart",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $afterView:Landroid/view/View;

.field final synthetic $beforeView:Landroid/view/View;

.field final synthetic $finalInvisToVis:Landroid/animation/ObjectAnimator;

.field final synthetic $finalVisToInvis:Landroid/animation/ObjectAnimator;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/view/View;Landroid/animation/ObjectAnimator;Landroid/animation/ObjectAnimator;)V
    .locals 0

    .line 87
    iput-object p1, p0, Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;->$beforeView:Landroid/view/View;

    iput-object p2, p0, Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;->$afterView:Landroid/view/View;

    iput-object p3, p0, Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;->$finalInvisToVis:Landroid/animation/ObjectAnimator;

    iput-object p4, p0, Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;->$finalVisToInvis:Landroid/animation/ObjectAnimator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "arg0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 2

    const-string v0, "arg0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 89
    iget-object p1, p0, Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;->$beforeView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    const/4 v0, 0x0

    const/16 v1, 0x8

    if-ne p1, v1, :cond_0

    .line 90
    iget-object p1, p0, Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;->$afterView:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 91
    iget-object p1, p0, Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;->$finalInvisToVis:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    .line 92
    iget-object p1, p0, Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;->$beforeView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 94
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;->$afterView:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 95
    iget-object p1, p0, Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;->$finalVisToInvis:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    .line 96
    iget-object p1, p0, Lcom/tamsiree/rxkit/RxAnimationTool$cardFilpAnimation$1;->$beforeView:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "arg0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 1

    const-string v0, "arg0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
