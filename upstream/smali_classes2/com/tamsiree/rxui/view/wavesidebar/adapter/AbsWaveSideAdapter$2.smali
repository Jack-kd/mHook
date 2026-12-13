.class Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$2;
.super Ljava/lang/Object;
.source "AbsWaveSideAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->dispatchItemClickListener(Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;

.field final synthetic val$vh:Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;)V
    .locals 0

    .line 272
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$2;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$2;->val$vh:Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    const/4 p1, 0x0

    .line 275
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$2;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->access$100(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 276
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$2;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->access$100(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemClickListener;

    .line 277
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$2;->val$vh:Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseViewHolder;->getLayoutPosition()I

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$2;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->getHeaderViewCount()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-interface {v0, v1, v2}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/OnItemClickListener;->onItemClick(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
