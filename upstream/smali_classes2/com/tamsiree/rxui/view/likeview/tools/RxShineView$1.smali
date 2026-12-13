.class Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$1;
.super Ljava/lang/Object;
.source "RxShineView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;-><init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/likeview/RxShineButton;Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$1;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$1;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickValue:F

    .line 103
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$1;->this$0:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->invalidate()V

    return-void
.end method
