.class Lcom/tamsiree/rxui/view/RxShoppingView$2;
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

    .line 337
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$2;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 341
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView$2;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$502(Lcom/tamsiree/rxui/view/RxShoppingView;I)I

    .line 343
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$2;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$100(Lcom/tamsiree/rxui/view/RxShoppingView;)Z

    move-result p1

    const/4 v0, 0x4

    if-eqz p1, :cond_0

    .line 344
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$2;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$500(Lcom/tamsiree/rxui/view/RxShoppingView;)I

    move-result p1

    const/16 v1, 0x168

    if-ne p1, v1, :cond_1

    .line 345
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$2;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$402(Lcom/tamsiree/rxui/view/RxShoppingView;I)I

    return-void

    .line 348
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$2;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$500(Lcom/tamsiree/rxui/view/RxShoppingView;)I

    move-result p1

    if-nez p1, :cond_1

    .line 349
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView$2;->this$0:Lcom/tamsiree/rxui/view/RxShoppingView;

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/RxShoppingView;->access$402(Lcom/tamsiree/rxui/view/RxShoppingView;I)I

    :cond_1
    return-void
.end method
