.class public final Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;
.super Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;
.source "RxRecyclerViewDividerTool.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0018\u00002\u00020\u0001B\'\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0007B/\u0008\u0016\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0002\u0010\nB\u0017\u0008\u0016\u0012\u0006\u0010\u000b\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0002\u0010\u000cB\u000f\u0008\u0016\u0012\u0006\u0010\u000b\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\rJ(\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0016R\u000e\u0010\u0006\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;",
        "Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;",
        "leftSpace",
        "",
        "rightSpace",
        "topSpace",
        "bottomSpace",
        "(IIII)V",
        "isTop",
        "",
        "(IIIIZ)V",
        "space",
        "(IZ)V",
        "(I)V",
        "getItemOffsets",
        "",
        "outRect",
        "Landroid/graphics/Rect;",
        "view",
        "Landroid/view/View;",
        "parent",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "state",
        "Landroidx/recyclerview/widget/RecyclerView$State;",
        "RxKit_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private bottomSpace:I

.field private isTop:Z

.field private leftSpace:I

.field private rightSpace:I

.field private space:I

.field private topSpace:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 41
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    iput p1, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->space:I

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 0

    .line 21
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    iput p1, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->leftSpace:I

    .line 22
    iput p2, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->rightSpace:I

    .line 23
    iput p3, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->topSpace:I

    .line 24
    iput p4, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->bottomSpace:I

    return-void
.end method

.method public constructor <init>(IIIIZ)V
    .locals 0

    .line 28
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    iput p1, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->leftSpace:I

    .line 29
    iput p2, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->rightSpace:I

    .line 30
    iput p3, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->topSpace:I

    .line 31
    iput p4, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->bottomSpace:I

    .line 32
    iput-boolean p5, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->isTop:Z

    return-void
.end method

.method public constructor <init>(IZ)V
    .locals 0

    .line 36
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$ItemDecoration;-><init>()V

    iput p1, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->space:I

    .line 37
    iput-boolean p2, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->isTop:Z

    return-void
.end method


# virtual methods
.method public getItemOffsets(Landroid/graphics/Rect;Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$State;)V
    .locals 1

    const-string v0, "outRect"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parent"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    iget p4, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->space:I

    if-nez p4, :cond_0

    .line 46
    iget p4, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->leftSpace:I

    iput p4, p1, Landroid/graphics/Rect;->left:I

    .line 47
    iget p4, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->rightSpace:I

    iput p4, p1, Landroid/graphics/Rect;->right:I

    .line 48
    iget p4, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->topSpace:I

    iput p4, p1, Landroid/graphics/Rect;->bottom:I

    .line 49
    iget p4, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->bottomSpace:I

    iput p4, p1, Landroid/graphics/Rect;->top:I

    goto :goto_0

    .line 52
    :cond_0
    iput p4, p1, Landroid/graphics/Rect;->left:I

    .line 53
    iget p4, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->space:I

    iput p4, p1, Landroid/graphics/Rect;->right:I

    .line 54
    iget p4, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->space:I

    iput p4, p1, Landroid/graphics/Rect;->bottom:I

    .line 55
    iget p4, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->space:I

    iput p4, p1, Landroid/graphics/Rect;->top:I

    .line 57
    :goto_0
    iget-boolean p4, p0, Lcom/tamsiree/rxkit/RxRecyclerViewDividerTool;->isTop:Z

    if-eqz p4, :cond_2

    .line 58
    invoke-virtual {p3, p2}, Landroidx/recyclerview/widget/RecyclerView;->getChildLayoutPosition(Landroid/view/View;)I

    move-result p2

    const/4 p3, 0x0

    if-nez p2, :cond_1

    .line 59
    iput p3, p1, Landroid/graphics/Rect;->top:I

    .line 61
    :cond_1
    iput p3, p1, Landroid/graphics/Rect;->left:I

    .line 62
    iput p3, p1, Landroid/graphics/Rect;->right:I

    :cond_2
    return-void
.end method
