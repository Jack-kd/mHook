.class public Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "RecyclerViewPageChangeListenerHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;
    }
.end annotation


# instance fields
.field private oldPosition:I

.field private onPageChangeListener:Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;

.field private snapHelper:Landroidx/recyclerview/widget/SnapHelper;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/SnapHelper;Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;)V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    const/4 v0, -0x1

    .line 21
    iput v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;->oldPosition:I

    .line 24
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;->snapHelper:Landroidx/recyclerview/widget/SnapHelper;

    .line 25
    iput-object p2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;->onPageChangeListener:Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;

    return-void
.end method


# virtual methods
.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 2

    .line 38
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 40
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    .line 42
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;->snapHelper:Landroidx/recyclerview/widget/SnapHelper;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/SnapHelper;->findSnapView(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 45
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getPosition(Landroid/view/View;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 47
    :goto_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;->onPageChangeListener:Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;

    if-eqz v1, :cond_1

    .line 48
    invoke-interface {v1, p1, p2}, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;->onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V

    if-nez p2, :cond_1

    .line 50
    iget p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;->oldPosition:I

    if-eq p1, v0, :cond_1

    .line 51
    iput v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;->oldPosition:I

    .line 52
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;->onPageChangeListener:Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;->onPageSelected(I)V

    :cond_1
    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 1

    .line 30
    invoke-super {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;->onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V

    .line 31
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;->onPageChangeListener:Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;

    if-eqz v0, :cond_0

    .line 32
    invoke-interface {v0, p1, p2, p3}, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;->onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V

    :cond_0
    return-void
.end method
