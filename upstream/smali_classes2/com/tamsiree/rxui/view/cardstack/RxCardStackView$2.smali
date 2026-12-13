.class Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$2;
.super Ljava/lang/Object;
.source "RxCardStackView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->setClickAnimator(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$2;->this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 285
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$2;->this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->access$300(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    .line 288
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$2;->this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->access$100(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$2;->this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->access$300(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->performItemClick(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V

    return-void
.end method
