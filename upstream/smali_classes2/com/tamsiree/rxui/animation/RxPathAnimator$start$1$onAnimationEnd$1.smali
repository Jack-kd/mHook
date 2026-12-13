.class final Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1$onAnimationEnd$1;
.super Ljava/lang/Object;
.source "RxPathAnimator.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;->onAnimationEnd(Landroid/view/animation/Animation;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "run"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;)V
    .locals 0

    iput-object p1, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1$onAnimationEnd$1;->this$0:Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 39
    iget-object v0, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1$onAnimationEnd$1;->this$0:Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;

    iget-object v0, v0, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;->$parent:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1$onAnimationEnd$1;->this$0:Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;

    iget-object v1, v1, Lcom/tamsiree/rxui/animation/RxPathAnimator$start$1;->$child:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method
