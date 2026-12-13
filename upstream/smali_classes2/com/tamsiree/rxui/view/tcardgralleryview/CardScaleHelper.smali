.class public final Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;
.super Ljava/lang/Object;
.source "CardScaleHelper.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000c\u0018\u00002\u00020\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u001b\u001a\u00020\u001cJ\u0008\u0010\u001d\u001a\u00020\u001aH\u0002J\u0010\u0010\u001e\u001a\u00020\u00042\u0006\u0010\u001f\u001a\u00020\u0004H\u0002J\u0008\u0010 \u001a\u00020\u001aH\u0002J\u0008\u0010!\u001a\u00020\u001aH\u0002J\u000e\u0010\"\u001a\u00020\u001a2\u0006\u0010#\u001a\u00020\u0004J\u000e\u0010$\u001a\u00020\u001a2\u0006\u0010%\u001a\u00020\u0017J\u000e\u0010&\u001a\u00020\u001a2\u0006\u0010\'\u001a\u00020\u0004R\u001a\u0010\u0003\u001a\u00020\u0004X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0005\u0010\u0006\"\u0004\u0008\u0007\u0010\u0008R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u000e\u0010\r\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u0010X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0013\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006("
    }
    d2 = {
        "Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;",
        "",
        "()V",
        "currentItemPos",
        "",
        "getCurrentItemPos",
        "()I",
        "setCurrentItemPos",
        "(I)V",
        "linearSnapHelper",
        "Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;",
        "getLinearSnapHelper",
        "()Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;",
        "mCardGalleryWidth",
        "mCardWidth",
        "mContext",
        "Landroid/content/Context;",
        "mCurrentItemOffset",
        "mOnePageWidth",
        "mPagePadding",
        "mRecyclerView",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "mScale",
        "",
        "mShowLeftCardWidth",
        "attachToRecyclerView",
        "",
        "listener",
        "Lcom/tamsiree/rxkit/interfaces/OnDoIntListener;",
        "computeCurrentItemPos",
        "getDestItemOffset",
        "destPos",
        "initWidth",
        "onScrolledChangedCallback",
        "setPagePadding",
        "pagePadding",
        "setScale",
        "scale",
        "setShowLeftCardWidth",
        "showLeftCardWidth",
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
.field private currentItemPos:I

.field private final linearSnapHelper:Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;

.field private mCardGalleryWidth:I

.field private mCardWidth:I

.field private mContext:Landroid/content/Context;

.field private mCurrentItemOffset:I

.field private mOnePageWidth:I

.field private mPagePadding:I

.field private mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field private mScale:F

.field private mShowLeftCardWidth:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x3f4ccccd    # 0.8f

    .line 15
    iput v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mScale:F

    const/16 v0, 0xf

    .line 16
    iput v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mPagePadding:I

    .line 17
    iput v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mShowLeftCardWidth:I

    .line 23
    new-instance v0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->linearSnapHelper:Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;

    return-void
.end method

.method public static final synthetic access$computeCurrentItemPos(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->computeCurrentItemPos()V

    return-void
.end method

.method public static final synthetic access$getDestItemOffset(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)I
    .locals 0

    .line 12
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->getDestItemOffset(I)I

    move-result p0

    return p0
.end method

.method public static final synthetic access$getMCardGalleryWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mCardGalleryWidth:I

    return p0
.end method

.method public static final synthetic access$getMCardWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mCardWidth:I

    return p0
.end method

.method public static final synthetic access$getMContext$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)Landroid/content/Context;
    .locals 1

    .line 12
    iget-object p0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mContext:Landroid/content/Context;

    if-nez p0, :cond_0

    const-string v0, "mContext"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public static final synthetic access$getMCurrentItemOffset$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mCurrentItemOffset:I

    return p0
.end method

.method public static final synthetic access$getMOnePageWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mOnePageWidth:I

    return p0
.end method

.method public static final synthetic access$getMPagePadding$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mPagePadding:I

    return p0
.end method

.method public static final synthetic access$getMRecyclerView$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)Landroidx/recyclerview/widget/RecyclerView;
    .locals 0

    .line 12
    iget-object p0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-object p0
.end method

.method public static final synthetic access$getMShowLeftCardWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I
    .locals 0

    .line 12
    iget p0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mShowLeftCardWidth:I

    return p0
.end method

.method public static final synthetic access$onScrolledChangedCallback(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->onScrolledChangedCallback()V

    return-void
.end method

.method public static final synthetic access$setMCardGalleryWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)V
    .locals 0

    .line 12
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mCardGalleryWidth:I

    return-void
.end method

.method public static final synthetic access$setMCardWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)V
    .locals 0

    .line 12
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mCardWidth:I

    return-void
.end method

.method public static final synthetic access$setMContext$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;Landroid/content/Context;)V
    .locals 0

    .line 12
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mContext:Landroid/content/Context;

    return-void
.end method

.method public static final synthetic access$setMCurrentItemOffset$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)V
    .locals 0

    .line 12
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mCurrentItemOffset:I

    return-void
.end method

.method public static final synthetic access$setMOnePageWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)V
    .locals 0

    .line 12
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mOnePageWidth:I

    return-void
.end method

.method public static final synthetic access$setMPagePadding$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)V
    .locals 0

    .line 12
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mPagePadding:I

    return-void
.end method

.method public static final synthetic access$setMRecyclerView$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 0

    .line 12
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public static final synthetic access$setMShowLeftCardWidth$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)V
    .locals 0

    .line 12
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mShowLeftCardWidth:I

    return-void
.end method

.method private final computeCurrentItemPos()V
    .locals 3

    .line 84
    iget v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mOnePageWidth:I

    if-gtz v0, :cond_0

    goto :goto_0

    .line 87
    :cond_0
    iget v1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mCurrentItemOffset:I

    iget v2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->currentItemPos:I

    mul-int/2addr v2, v0

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mOnePageWidth:I

    if-lt v0, v1, :cond_1

    .line 92
    iget v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mCurrentItemOffset:I

    div-int/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->currentItemPos:I

    :cond_1
    :goto_0
    return-void
.end method

.method private final getDestItemOffset(I)I
    .locals 1

    .line 77
    iget v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mOnePageWidth:I

    mul-int/2addr v0, p1

    return v0
.end method

.method private final initWidth()V
    .locals 2

    .line 65
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    new-instance v1, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$initWidth$1;-><init>(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)V

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private final onScrolledChangedCallback()V
    .locals 8

    .line 101
    iget v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mCurrentItemOffset:I

    iget v1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->currentItemPos:I

    iget v2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mOnePageWidth:I

    mul-int/2addr v1, v2

    sub-int/2addr v0, v1

    .line 102
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    mul-double/2addr v0, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mOnePageWidth:I

    int-to-double v2, v2

    div-double/2addr v0, v2

    const-wide v2, 0x3f1a36e2eb1c432dL    # 1.0E-4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    double-to-float v0, v0

    const/4 v1, 0x0

    .line 105
    move-object v2, v1

    check-cast v2, Landroid/view/View;

    .line 108
    iget v2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->currentItemPos:I

    const/4 v3, 0x1

    if-lez v2, :cond_2

    .line 109
    iget-object v2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v2, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_1
    iget v4, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->currentItemPos:I

    sub-int/2addr v4, v3

    invoke-virtual {v2, v4}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v2

    goto :goto_0

    :cond_2
    move-object v2, v1

    .line 111
    :goto_0
    iget-object v4, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v4, :cond_3

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_3
    invoke-virtual {v4}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v4

    if-nez v4, :cond_4

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_4
    iget v5, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->currentItemPos:I

    invoke-virtual {v4, v5}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v4

    .line 112
    iget v5, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->currentItemPos:I

    iget-object v6, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v6, :cond_5

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_5
    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v6

    if-nez v6, :cond_6

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_6
    const-string v7, "mRecyclerView!!.adapter!!"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v6

    sub-int/2addr v6, v3

    if-ge v5, v6, :cond_9

    .line 113
    iget-object v1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v1, :cond_7

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_7
    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v1

    if-nez v1, :cond_8

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_8
    iget v5, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->currentItemPos:I

    add-int/2addr v5, v3

    invoke-virtual {v1, v5}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v1

    :cond_9
    if-eqz v2, :cond_a

    int-to-float v5, v3

    .line 117
    iget v6, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mScale:F

    sub-float/2addr v5, v6

    mul-float/2addr v5, v0

    add-float/2addr v5, v6

    invoke-virtual {v2, v5}, Landroid/view/View;->setScaleY(F)V

    :cond_a
    if-eqz v4, :cond_b

    .line 121
    iget v2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mScale:F

    int-to-float v5, v3

    sub-float/2addr v2, v5

    mul-float/2addr v2, v0

    add-float/2addr v2, v5

    invoke-virtual {v4, v2}, Landroid/view/View;->setScaleY(F)V

    :cond_b
    if-eqz v1, :cond_c

    int-to-float v2, v3

    .line 125
    iget v3, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mScale:F

    sub-float/2addr v2, v3

    mul-float/2addr v2, v0

    add-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleY(F)V

    :cond_c
    return-void
.end method


# virtual methods
.method public final attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Lcom/tamsiree/rxkit/interfaces/OnDoIntListener;)V
    .locals 3

    const-string v0, "mRecyclerView"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listener"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkParameterIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    .line 27
    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mRecyclerView.context"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mContext:Landroid/content/Context;

    .line 29
    new-instance v0, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->linearSnapHelper:Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;

    check-cast v1, Landroidx/recyclerview/widget/SnapHelper;

    .line 30
    new-instance v2, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;

    invoke-direct {v2, p0, p1, p2}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;-><init>(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;Landroidx/recyclerview/widget/RecyclerView;Lcom/tamsiree/rxkit/interfaces/OnDoIntListener;)V

    check-cast v2, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;

    .line 29
    invoke-direct {v0, v1, v2}, Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper;-><init>(Landroidx/recyclerview/widget/SnapHelper;Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;)V

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 57
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->initWidth()V

    .line 58
    iget-object p2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->linearSnapHelper:Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;

    invoke-virtual {p2, p1}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    return-void
.end method

.method public final getCurrentItemPos()I
    .locals 1

    .line 21
    iget v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->currentItemPos:I

    return v0
.end method

.method public final getLinearSnapHelper()Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;
    .locals 1

    .line 23
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->linearSnapHelper:Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;

    return-object v0
.end method

.method public final setCurrentItemPos(I)V
    .locals 0

    .line 21
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->currentItemPos:I

    return-void
.end method

.method public final setPagePadding(I)V
    .locals 0

    .line 134
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mPagePadding:I

    return-void
.end method

.method public final setScale(F)V
    .locals 0

    .line 130
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mScale:F

    return-void
.end method

.method public final setShowLeftCardWidth(I)V
    .locals 0

    .line 138
    iput p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->mShowLeftCardWidth:I

    return-void
.end method
