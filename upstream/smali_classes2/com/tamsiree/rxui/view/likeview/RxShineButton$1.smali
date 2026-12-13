.class Lcom/tamsiree/rxui/view/likeview/RxShineButton$1;
.super Ljava/lang/Object;
.source "RxShineButton.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/likeview/RxShineButton;->doShareAnim()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V
    .locals 0

    .line 253
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$1;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 256
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$1;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setScaleX(F)V

    .line 257
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton$1;->this$0:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setScaleY(F)V

    return-void
.end method
