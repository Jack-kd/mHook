.class public abstract Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$Adapter;
.super Ljava/lang/Object;
.source "RxCardStackView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/cardstack/RxCardStackView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Adapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<VH:",
        "Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final mObservable:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObservable;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 774
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 775
    new-instance v0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObservable;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObservable;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$Adapter;->mObservable:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObservable;

    return-void
.end method


# virtual methods
.method public bindViewHolder(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;I)V"
        }
    .end annotation

    .line 786
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$Adapter;->onBindViewHolder(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V

    return-void
.end method

.method public createView(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I)TVH;"
        }
    .end annotation

    .line 778
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$Adapter;->onCreateView(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;

    move-result-object p1

    .line 779
    iput p2, p1, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;->mItemViewType:I

    return-object p1
.end method

.method public abstract getItemCount()I
.end method

.method public getItemViewType(I)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public final notifyDataSetChanged()V
    .locals 1

    .line 798
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$Adapter;->mObservable:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObservable;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObservable;->notifyChanged()V

    return-void
.end method

.method protected abstract onBindViewHolder(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;I)V"
        }
    .end annotation
.end method

.method protected abstract onCreateView(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/ViewGroup;",
            "I)TVH;"
        }
    .end annotation
.end method

.method public registerObserver(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObserver;)V
    .locals 1

    .line 802
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$Adapter;->mObservable:Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObservable;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$AdapterDataObservable;->registerObserver(Ljava/lang/Object;)V

    return-void
.end method
