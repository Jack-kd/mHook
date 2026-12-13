.class Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$1;
.super Ljava/lang/Object;
.source "RxCardStackView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->updateSelectPosition(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

.field final synthetic val$selectPosition:I


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;I)V
    .locals 0

    .line 199
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$1;->this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    iput p2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$1;->val$selectPosition:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 202
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$1;->this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->access$100(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)Ljava/util/List;

    move-result-object v1

    iget v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$1;->val$selectPosition:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    iget v2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$1;->val$selectPosition:I

    invoke-static {v0, v1, v2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->access$200(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V

    return-void
.end method
