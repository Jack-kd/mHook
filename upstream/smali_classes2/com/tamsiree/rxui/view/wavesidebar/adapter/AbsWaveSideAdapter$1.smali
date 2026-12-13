.class Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$1;
.super Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;
.source "AbsWaveSideAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;

.field final synthetic val$gridLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

.field final synthetic val$recyclerView:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/GridLayoutManager;)V
    .locals 0

    .line 221
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$1;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$1;->val$recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p3, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$1;->val$gridLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-direct {p0}, Landroidx/recyclerview/widget/GridLayoutManager$SpanSizeLookup;-><init>()V

    return-void
.end method


# virtual methods
.method public getSpanSize(I)I
    .locals 2

    .line 224
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$1;->val$recyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;

    .line 225
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$1;->this$0:Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/BaseWaveSideAdapter;->getItemViewType(I)I

    move-result p1

    invoke-static {v1, p1}, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;->access$000(Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter;I)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 226
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/adapter/AbsWaveSideAdapter$1;->val$gridLayoutManager:Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method
