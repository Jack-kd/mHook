.class Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;
.super Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObserver;
.source "RxCardStackView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewDataObserver"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;


# direct methods
.method private constructor <init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V
    .locals 0

    .line 844
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;->this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObserver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$1;)V
    .locals 0

    .line 844
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;-><init>(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .locals 1

    .line 847
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewDataObserver;->this$0:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;->access$400(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;)V

    return-void
.end method
