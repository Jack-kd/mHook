.class public Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;
.super Landroidx/recyclerview/widget/LinearSnapHelper;
.source "CardLinearSnapHelper.java"


# instance fields
.field public mNoNeedToScroll:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 14
    invoke-direct {p0}, Landroidx/recyclerview/widget/LinearSnapHelper;-><init>()V

    const/4 v0, 0x0

    .line 15
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;->mNoNeedToScroll:Z

    return-void
.end method


# virtual methods
.method public calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I
    .locals 1

    .line 19
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;->mNoNeedToScroll:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 20
    filled-new-array {p1, p1}, [I

    move-result-object p1

    return-object p1

    .line 22
    :cond_0
    invoke-super {p0, p1, p2}, Landroidx/recyclerview/widget/LinearSnapHelper;->calculateDistanceToFinalSnap(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;Landroid/view/View;)[I

    move-result-object p1

    return-object p1
.end method
