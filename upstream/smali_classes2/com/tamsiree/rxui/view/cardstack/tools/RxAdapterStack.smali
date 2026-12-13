.class public abstract Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;
.super Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$Adapter;
.source "RxAdapterStack.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$Adapter<",
        "Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private final mInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$Adapter;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->mContext:Landroid/content/Context;

    .line 23
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->mInflater:Landroid/view/LayoutInflater;

    .line 24
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->mData:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public abstract bindView(Ljava/lang/Object;ILcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;I",
            "Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;",
            ")V"
        }
    .end annotation
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    .line 61
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemCount()I
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getLayoutInflater()Landroid/view/LayoutInflater;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->mInflater:Landroid/view/LayoutInflater;

    return-object v0
.end method

.method public onBindViewHolder(Lcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;I)V
    .locals 1

    .line 49
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    .line 50
    invoke-virtual {p0, v0, p2, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->bindView(Ljava/lang/Object;ILcom/tamsiree/rxui/view/cardstack/RxCardStackView$ViewHolder;)V

    return-void
.end method

.method public setData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_0

    .line 35
    iget-object v0, p0, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_0
    return-void
.end method

.method public updateData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 28
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->setData(Ljava/util/List;)V

    .line 29
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/cardstack/tools/RxAdapterStack;->notifyDataSetChanged()V

    return-void
.end method
