.class Lcom/tamsiree/rxui/view/RxShoppingView$3;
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

    .line 365
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$3;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 369
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView$3;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$602(Lcom/tamsiree/rxui/view/RxShoppingView;I)I

    .line 371
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$3;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$100(Lcom/tamsiree/rxui/view/RxShoppingView;)Z

    move-result p1

    const/4 v0, 0x4

    if-eqz p1, :cond_0

    .line 372
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$3;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$600(Lcom/tamsiree/rxui/view/RxShoppingView;)I

    move-result p1

    const/16 v1, 0xff

    if-ne p1, v1, :cond_1

    .line 373
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$3;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$402(Lcom/tamsiree/rxui/view/RxShoppingView;I)I

    return-void

    .line 376
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$3;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$600(Lcom/tamsiree/rxui/view/RxShoppingView;)I

    move-result p1

    if-nez p1, :cond_1

    .line 377
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$3;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$402(Lcom/tamsiree/rxui/view/RxShoppingView;I)I

    :cond_1
    return-void
.end method
