.class Lcom/tamsiree/rxui/view/RxSeatMovie$ZoomAnimation;
.super Ljava/lang/Object;
.source "RxSeatMovie.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeatMovie;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ZoomAnimation"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V
    .locals 0

    .line 1048
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$ZoomAnimation;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    return-void
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 1052
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$ZoomAnimation;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$102(Lcom/tamsiree/rxui/view/RxSeatMovie;F)F

    .line 1053
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie$ZoomAnimation;->this$0:Lcom/tamsiree/rxui/view/RxSeatMovie;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$100(Lcom/tamsiree/rxui/view/RxSeatMovie;)F

    move-result v0

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->access$200(Lcom/tamsiree/rxui/view/RxSeatMovie;F)V

    return-void
.end method
