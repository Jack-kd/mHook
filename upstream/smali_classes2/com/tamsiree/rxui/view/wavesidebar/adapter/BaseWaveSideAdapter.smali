.class public abstract Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;
.super Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;
.source "BaseWaveSideAdapter.java"

# interfaces
.implements Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnLoadMoreListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "VH:",
        "Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;",
        ">",
        "Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter<",
        "TT;",
        "Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;",
        ">;",
        "Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnLoadMoreListener;"
    }
.end annotation


# static fields
.field protected static final TAG:Ljava/lang/String; = "BaseWaveSideAdapter"


# instance fields
.field protected mData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mEmptyEnable:Z

.field private mLoading:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 19
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 14
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mLoading:Z

    .line 30
    new-instance p1, Ljava/util/ArrayList;

    if-nez p2, :cond_0

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    :goto_0
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public add(ILjava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITT;)V"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 40
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 44
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1, p2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 45
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getHeaderViewCount()I

    move-result p2

    add-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->notifyItemInserted(I)V

    return-void

    .line 41
    :cond_1
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "add position = "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, ", IndexOutOfBounds, please check your code!"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "BaseWaveSideAdapter"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public add(Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 34
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 36
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getHeaderViewCount()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->notifyItemInserted(I)V

    :cond_0
    return-void
.end method

.method public addData(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 70
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getItemCount()I

    move-result v0

    .line 71
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 72
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, v0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->notifyItemRangeInserted(II)V

    :cond_0
    return-void
.end method

.method public bridge synthetic addFooterView(Landroid/view/View;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->addFooterView(Landroid/view/View;)V

    return-void
.end method

.method public bridge synthetic addHeaderView(Landroid/view/View;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->addHeaderView(Landroid/view/View;)V

    return-void
.end method

.method public bridge synthetic addOnItemClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemClickListener;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->addOnItemClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemClickListener;)V

    return-void
.end method

.method public bridge synthetic addOnItemLongClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemLongClickListener;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->addOnItemLongClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemLongClickListener;)V

    return-void
.end method

.method protected final bindHolder(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;I)V
    .locals 2

    .line 156
    iget-object p2, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;->getLayoutPosition()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getHeaderViewCount()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->convert(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;Ljava/lang/Object;)V

    return-void
.end method

.method protected abstract convert(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;Ljava/lang/Object;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;TT;)V"
        }
    .end annotation
.end method

.method public getData()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    return-object v0
.end method

.method public bridge synthetic getEmptyView()Landroid/view/View;
    .locals 1

    .line 9
    invoke-super {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->getEmptyView()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getEmptyViewCount()I
    .locals 1

    .line 9
    invoke-super {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->getEmptyViewCount()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getFooterViewCount()I
    .locals 1

    .line 9
    invoke-super {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->getFooterViewCount()I

    move-result v0

    return v0
.end method

.method public bridge synthetic getHeaderViewCount()I
    .locals 1

    .line 9
    invoke-super {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->getHeaderViewCount()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation

    if-ltz p1, :cond_1

    .line 103
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 104
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getItem position = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", IndexOutOfBounds, please check your code!"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BaseWaveSideAdapter"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemCount()I
    .locals 3

    .line 124
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mLoading:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 125
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getHeaderViewCount()I

    move-result v2

    goto :goto_0

    .line 127
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getHeaderViewCount()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getFooterViewCount()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    const/4 v2, 0x0

    .line 129
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mEmptyEnable:Z

    if-nez v0, :cond_1

    .line 131
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mEmptyEnable:Z

    .line 132
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getEmptyViewCount()I

    move-result v1

    add-int/2addr v0, v1

    :cond_1
    return v0
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public final getItemViewType(I)I
    .locals 2

    .line 140
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mHeaderView:Landroid/view/View;

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    const/16 p1, 0x100

    return p1

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mEmptyView:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getItemCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mEmptyEnable:Z

    if-eqz v0, :cond_1

    const/16 p1, 0x20

    return p1

    .line 144
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getHeaderViewCount()I

    move-result v1

    add-int/2addr v0, v1

    if-ne p1, v0, :cond_3

    .line 145
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mLoading:Z

    if-eqz v0, :cond_2

    const/16 p1, 0x40

    return p1

    .line 147
    :cond_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mFooterView:Landroid/view/View;

    if-eqz v0, :cond_3

    const/16 p1, 0x80

    return p1

    .line 151
    :cond_3
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getDefItemViewType(I)I

    move-result p1

    return p1
.end method

.method protected isEmpty()Z
    .locals 2

    .line 117
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getHeaderViewCount()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getFooterViewCount()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method loadingMoreComplete(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 176
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mLoading:Z

    .line 177
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->addData(Ljava/util/List;)V

    return-void
.end method

.method public bridge synthetic onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public onLoadingMore()V
    .locals 1

    .line 169
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mLoading:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 170
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mLoading:Z

    .line 171
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getItemCount()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->notifyItemChanged(I)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onViewAttachedToWindow(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->onViewAttachedToWindow(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;)V

    return-void
.end method

.method public remove(I)V
    .locals 2

    if-ltz p1, :cond_1

    .line 56
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 61
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getHeaderViewCount()I

    move-result v0

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->notifyItemRemoved(I)V

    return-void

    .line 57
    :cond_1
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "remove position = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ", IndexOutOfBounds, please check your code!"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "BaseWaveSideAdapter"

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public remove(Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 49
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 50
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 52
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getHeaderViewCount()I

    move-result p1

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->notifyItemRemoved(I)V

    :cond_0
    return-void
.end method

.method public removeData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 78
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 79
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public bridge synthetic removeFooterView(Landroid/view/View;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->removeFooterView(Landroid/view/View;)V

    return-void
.end method

.method public bridge synthetic removeHeaderView()V
    .locals 0

    .line 9
    invoke-super {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->removeHeaderView()V

    return-void
.end method

.method public bridge synthetic removeOnItemClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemClickListener;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->removeOnItemClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemClickListener;)V

    return-void
.end method

.method public bridge synthetic removeOnItemLongClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemLongClickListener;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->removeOnItemLongClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemLongClickListener;)V

    return-void
.end method

.method public resetData(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 85
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->addData(Ljava/util/List;)V

    return-void
.end method

.method public bridge synthetic setEmptyView(Landroid/view/View;)V
    .locals 0

    .line 9
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->setEmptyView(Landroid/view/View;)V

    return-void
.end method
