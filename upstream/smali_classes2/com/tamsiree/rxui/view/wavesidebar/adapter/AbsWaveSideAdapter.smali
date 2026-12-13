.class abstract Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "AbsWaveSideAdapter.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        "VH:",
        "Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;",
        ">",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field protected static final TAG:Ljava/lang/String; = "AbsWaveSideAdapter"

.field public static final TYPE_EMPTY_VIEW:I = 0x20

.field public static final TYPE_FOOTER_VIEW:I = 0x80

.field public static final TYPE_HEADER_VIEW:I = 0x100

.field public static final TYPE_LOADING_VIEW:I = 0x40


# instance fields
.field protected mContext:Landroid/content/Context;

.field protected mEmptyView:Landroid/view/View;

.field protected mFooterView:Landroid/view/View;

.field protected mHeaderView:Landroid/view/View;

.field protected mLayoutInflater:Landroid/view/LayoutInflater;

.field private final mOnItemClickListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemClickListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mOnItemLongClickListeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemLongClickListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 51
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mOnItemClickListeners:Ljava/util/ArrayList;

    .line 33
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mOnItemLongClickListeners:Ljava/util/ArrayList;

    .line 52
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mContext:Landroid/content/Context;

    .line 53
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;I)Z
    .locals 0

    .line 21
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->isFullSpanType(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;)Ljava/util/ArrayList;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mOnItemClickListeners:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;)Ljava/util/ArrayList;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mOnItemLongClickListeners:Ljava/util/ArrayList;

    return-object p0
.end method

.method private createBaseViewHolder(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;
    .locals 1

    .line 115
    new-instance v0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    invoke-virtual {p0, p2, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->inflateItemView(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-direct {v0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;-><init>(Landroid/view/View;)V

    return-object v0
.end method

.method private dispatchItemClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;)V
    .locals 2

    .line 270
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mOnItemClickListeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 271
    iget-object v0, p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;->itemView:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/AdapterView;

    if-nez v0, :cond_0

    .line 272
    iget-object v0, p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;->itemView:Landroid/view/View;

    new-instance v1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$2;

    invoke-direct {v1, p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$2;-><init>(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 284
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mOnItemLongClickListeners:Ljava/util/ArrayList;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 285
    iget-object v0, p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;->itemView:Landroid/view/View;

    instance-of v0, v0, Landroid/widget/AdapterView;

    if-nez v0, :cond_1

    .line 286
    iget-object v0, p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;->itemView:Landroid/view/View;

    new-instance v1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$3;

    invoke-direct {v1, p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$3;-><init>(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_1
    return-void
.end method

.method private isFullSpanType(I)Z
    .locals 1

    const/16 v0, 0x100

    if-eq p1, v0, :cond_1

    const/16 v0, 0x80

    if-eq p1, v0, :cond_1

    const/16 v0, 0x40

    if-eq p1, v0, :cond_1

    const/16 v0, 0x20

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method


# virtual methods
.method public addFooterView(Landroid/view/View;)V
    .locals 1

    if-nez p1, :cond_0

    .line 182
    const-string p1, "AbsWaveSideAdapter"

    const-string v0, "footer is null!!!"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 185
    :cond_0
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mFooterView:Landroid/view/View;

    .line 186
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public addHeaderView(Landroid/view/View;)V
    .locals 1

    if-nez p1, :cond_0

    .line 166
    const-string p1, "AbsWaveSideAdapter"

    const-string v0, "header is null!!!"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 169
    :cond_0
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mHeaderView:Landroid/view/View;

    .line 170
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public addOnItemClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemClickListener;)V
    .locals 1

    .line 254
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mOnItemClickListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addOnItemLongClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemLongClickListener;)V
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mOnItemLongClickListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected abstract bindHolder(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;I)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TVH;I)V"
        }
    .end annotation
.end method

.method protected getDefItemViewType(I)I
    .locals 0

    .line 76
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result p1

    return p1
.end method

.method public getEmptyView()Landroid/view/View;
    .locals 1

    .line 211
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mEmptyView:Landroid/view/View;

    return-object v0
.end method

.method public getEmptyViewCount()I
    .locals 1

    .line 161
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mEmptyView:Landroid/view/View;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public getFooterViewCount()I
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mFooterView:Landroid/view/View;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public getHeaderViewCount()I
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mHeaderView:Landroid/view/View;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public abstract getItem(I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation
.end method

.method public abstract getItemCount()I
.end method

.method protected inflateItemView(ILandroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 119
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mLayoutInflater:Landroid/view/LayoutInflater;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method protected abstract isEmpty()Z
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 2

    .line 217
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    .line 218
    instance-of v1, v0, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v1, :cond_0

    .line 219
    check-cast v0, Landroidx/recyclerview/widget/GridLayoutManager;

    .line 220
    invoke-virtual {v0}, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanSizeLookup()Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;

    move-result-object v1

    instance-of v1, v1, Landroidx/recyclerview/widget/GridLayoutManager$DefaultSpanSizeLookup;

    if-eqz v1, :cond_0

    .line 221
    new-instance v1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$1;

    invoke-direct {v1, p0, p1, v0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$1;-><init>(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/GridLayoutManager;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/GridLayoutManager;->setSpanSizeLookup(Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 21
    check-cast p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->onBindViewHolder(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;I)V

    return-void
.end method

.method public final onBindViewHolder(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;I)V
    .locals 2

    .line 125
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;->getItemViewType()I

    move-result v0

    const/16 v1, 0x20

    if-eq v0, v1, :cond_0

    const/16 v1, 0x40

    if-eq v0, v1, :cond_0

    const/16 v1, 0x80

    if-eq v0, v1, :cond_0

    const/16 v1, 0x100

    if-eq v0, v1, :cond_0

    .line 136
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->bindHolder(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;I)V

    :cond_0
    return-void
.end method

.method protected abstract onCreateDefViewHolder(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;
.end method

.method protected onCreateLoadingViewHolder(Landroid/view/ViewGroup;)Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 21
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;
    .locals 1

    const/16 v0, 0x20

    if-eq p2, v0, :cond_4

    const/16 v0, 0x40

    if-eq p2, v0, :cond_2

    const/16 v0, 0x80

    if-eq p2, v0, :cond_1

    const/16 v0, 0x100

    if-eq p2, v0, :cond_0

    .line 99
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->onCreateDefViewHolder(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    move-result-object p1

    .line 100
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->dispatchItemClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;)V

    return-object p1

    .line 96
    :cond_0
    new-instance p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mHeaderView:Landroid/view/View;

    invoke-direct {p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;-><init>(Landroid/view/View;)V

    return-object p1

    .line 93
    :cond_1
    new-instance p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mFooterView:Landroid/view/View;

    invoke-direct {p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;-><init>(Landroid/view/View;)V

    return-object p1

    .line 84
    :cond_2
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->onCreateLoadingViewHolder(Landroid/view/ViewGroup;)Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    move-result-object p2

    if-nez p2, :cond_3

    .line 86
    sget p2, Lcom/tamsiree/rxui/R$layout;->footer_item_default_loading:I

    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->createBaseViewHolder(Landroid/view/ViewGroup;I)Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    move-result-object p1

    return-object p1

    :cond_3
    return-object p2

    .line 90
    :cond_4
    new-instance p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mEmptyView:Landroid/view/View;

    invoke-direct {p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;-><init>(Landroid/view/View;)V

    return-object p1
.end method

.method public bridge synthetic onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 21
    check-cast p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->onViewAttachedToWindow(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;)V

    return-void
.end method

.method public onViewAttachedToWindow(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;)V
    .locals 1

    .line 237
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 238
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;->getLayoutPosition()I

    move-result v0

    .line 239
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->getItemViewType(I)I

    move-result v0

    .line 240
    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->isFullSpanType(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 241
    iget-object p1, p1, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;->itemView:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 242
    instance-of v0, p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;

    if-eqz v0, :cond_0

    .line 243
    check-cast p1, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;

    const/4 v0, 0x1

    .line 244
    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/StaggeredGridLayoutManager$LayoutParams;->setFullSpan(Z)V

    :cond_0
    return-void
.end method

.method public removeFooterView(Landroid/view/View;)V
    .locals 0

    .line 190
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mFooterView:Landroid/view/View;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 191
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mFooterView:Landroid/view/View;

    .line 192
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public removeHeaderView()V
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mHeaderView:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 175
    iput-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mHeaderView:Landroid/view/View;

    .line 176
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public removeOnItemClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemClickListener;)V
    .locals 1

    .line 258
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mOnItemClickListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public removeOnItemLongClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemLongClickListener;)V
    .locals 1

    .line 266
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mOnItemLongClickListeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public setEmptyView(Landroid/view/View;)V
    .locals 0

    .line 200
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->mEmptyView:Landroid/view/View;

    return-void
.end method
