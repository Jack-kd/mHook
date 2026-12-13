.class public final Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
.source "TIndicator.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/indicator/TIndicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "InternalRecyclerScrollListener"
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nTIndicator.kt\nKotlin\n*S Kotlin\n*F\n+ 1 TIndicator.kt\ncom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener\n*L\n1#1,417:1\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\u0008\u0080\u0004\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0004H\u0002J\n\u0010\u0008\u001a\u0004\u0018\u00010\u0004H\u0002J \u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u000eH\u0016J\u0012\u0010\u0010\u001a\u00020\n2\u0008\u0010\u0011\u001a\u0004\u0018\u00010\u0004H\u0002R\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;",
        "Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;",
        "(Lcom/tamsiree/rxui/view/indicator/TIndicator;)V",
        "previousMostVisibleChild",
        "Landroid/view/View;",
        "calculatePercentVisible",
        "",
        "child",
        "getMostVisibleChild",
        "onScrolled",
        "",
        "recyclerView",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "dx",
        "",
        "dy",
        "setIntermediateSelectedItemPosition",
        "mostVisibleChild",
        "RxUI_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field private previousMostVisibleChild:Landroid/view/View;

.field final synthetic this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/indicator/TIndicator;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 332
    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method

.method private final calculatePercentVisible(Landroid/view/View;)F
    .locals 3

    .line 395
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v0

    .line 396
    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v1

    .line 397
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    if-gez v0, :cond_0

    :goto_0
    int-to-float v0, v1

    int-to-float p1, p1

    div-float/2addr v0, p1

    return v0

    .line 401
    :cond_0
    iget-object v2, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getWidth()I

    move-result v2

    if-le v1, v2, :cond_1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->getWidth()I

    move-result v1

    sub-int/2addr v1, v0

    goto :goto_0

    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    return p1
.end method

.method private final getMostVisibleChild()Landroid/view/View;
    .locals 7

    const/4 v0, 0x0

    .line 378
    move-object v1, v0

    check-cast v1, Landroid/view/View;

    .line 380
    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->access$getRecyclerView$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-nez v1, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    move-object v3, v0

    :goto_1
    if-ltz v1, :cond_4

    .line 381
    iget-object v4, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->access$getRecyclerView$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    goto :goto_2

    :cond_2
    move-object v4, v0

    :goto_2
    if-eqz v4, :cond_3

    .line 383
    invoke-direct {p0, v4}, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->calculatePercentVisible(Landroid/view/View;)F

    move-result v5

    cmpl-float v6, v5, v2

    if-ltz v6, :cond_3

    move-object v3, v4

    move v2, v5

    :cond_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_1

    :cond_4
    return-object v3
.end method

.method private final setIntermediateSelectedItemPosition(Landroid/view/View;)V
    .locals 2

    .line 407
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->access$getRecyclerView$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v0, p1}, Landroidx/recyclerview/widget/RecyclerView;->findContainingViewHolder(Landroid/view/View;)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->getAdapterPosition()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    .line 408
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->access$isRtl(Lcom/tamsiree/rxui/view/indicator/TIndicator;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->access$getVerticalSupport$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 409
    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-static {v1, p1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->access$getRTLPosition(Lcom/tamsiree/rxui/view/indicator/TIndicator;I)I

    move-result p1

    .line 408
    :cond_3
    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->access$setIntermediateSelectedItemPosition$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;I)V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 3

    const-string p3, "recyclerView"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 351
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->getMostVisibleChild()Landroid/view/View;

    move-result-object p3

    if-eqz p3, :cond_0

    .line 354
    invoke-direct {p0, p3}, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->setIntermediateSelectedItemPosition(Landroid/view/View;)V

    .line 355
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-virtual {p3}, Landroid/view/View;->getLeft()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->access$setOffsetPercent$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;F)V

    .line 358
    :cond_0
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object p1

    if-eqz p1, :cond_3

    check-cast p1, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-ltz p2, :cond_1

    .line 360
    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findLastVisibleItemPosition()I

    move-result p2

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result p2

    .line 362
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->previousMostVisibleChild:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object p1

    if-eq v0, p1, :cond_2

    .line 363
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->access$getIntermediateSelectedItemPosition$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;)I

    move-result p2

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->access$setSelectedItemPosition$p(Lcom/tamsiree/rxui/view/indicator/TIndicator;I)V

    .line 367
    :cond_2
    iput-object p3, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->previousMostVisibleChild:Landroid/view/View;

    .line 368
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TIndicator$InternalRecyclerScrollListener;->this$0:Lcom/tamsiree/rxui/view/indicator/TIndicator;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/indicator/TIndicator;->invalidate()V

    return-void

    .line 358
    :cond_3
    new-instance p1, Lkotlin/TypeCastException;

    const-string p2, "null cannot be cast to non-null type androidx.recyclerview.widget.LinearLayoutManager"

    invoke-direct {p1, p2}, Lkotlin/TypeCastException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
