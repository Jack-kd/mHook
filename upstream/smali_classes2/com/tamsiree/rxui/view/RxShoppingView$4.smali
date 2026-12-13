.class Lcom/tamsiree/rxui/view/RxShoppingView$4;
.super Ljava/lang/Object;
.source "RxShoppingView.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxShoppingView;->startRotateAnim()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxShoppingView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxShoppingView;)V
    .locals 0

    .line 393
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$4;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 3

    .line 397
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView$4;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$702(Lcom/tamsiree/rxui/view/RxShoppingView;I)I

    .line 399
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$4;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$100(Lcom/tamsiree/rxui/view/RxShoppingView;)Z

    move-result p1

    const/4 v0, 0x4

    if-eqz p1, :cond_0

    .line 400
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$4;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$700(Lcom/tamsiree/rxui/view/RxShoppingView;)I

    move-result p1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$4;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$200(Lcom/tamsiree/rxui/view/RxShoppingView;)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-ne p1, v1, :cond_1

    .line 401
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$4;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$402(Lcom/tamsiree/rxui/view/RxShoppingView;I)I

    return-void

    .line 404
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$4;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$700(Lcom/tamsiree/rxui/view/RxShoppingView;)I

    move-result p1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$4;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$200(Lcom/tamsiree/rxui/view/RxShoppingView;)I

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView$4;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$300(Lcom/tamsiree/rxui/view/RxShoppingView;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    if-ne p1, v1, :cond_1

    .line 405
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$4;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$402(Lcom/tamsiree/rxui/view/RxShoppingView;I)I

    :cond_1
    return-void
.end method
