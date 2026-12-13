.class Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$3;
.super Ljava/lang/Object;
.source "RxShapeLoadingView.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->freeFall()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;)V
    .locals 0

    .line 245
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$3;->this$0:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;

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

    .line 255
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$3;->this$0:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->access$000(Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;)Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeView;->changeShape()V

    .line 256
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView$3;->this$0:Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/shapeloadingview/RxShapeLoadingView;->upThrow()V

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
