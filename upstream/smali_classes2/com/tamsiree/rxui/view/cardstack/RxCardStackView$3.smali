.class Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$3;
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

.field final synthetic val$holder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V
    .locals 0

    .line 291
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$3;->this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$3;->val$holder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 294
    iget-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$3;->this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$3;->val$holder:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->performItemClick(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V

    return-void
.end method
