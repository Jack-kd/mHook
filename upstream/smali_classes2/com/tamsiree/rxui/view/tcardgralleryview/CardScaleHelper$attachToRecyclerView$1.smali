.class public final Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;
.super Ljava/lang/Object;
.source "CardScaleHelper.kt"

# interfaces
.implements Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->attachToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Lcom/tamsiree/rxkit/interfaces/OnDoIntListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u001a\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\u0005H\u0016J\"\u0010\n\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u000c\u001a\u00020\u0005H\u0016\u00a8\u0006\r"
    }
    d2 = {
        "com/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1",
        "Lcom/tamsiree/rxui/view/tcardgralleryview/RecyclerViewPageChangeListenerHelper$OnPageChangeListener;",
        "onPageSelected",
        "",
        "position",
        "",
        "onScrollStateChanged",
        "recyclerView",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "newState",
        "onScrolled",
        "dx",
        "dy",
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
.field final synthetic $listener:Lcom/tamsiree/rxkit/interfaces/OnDoIntListener;

.field final synthetic $mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field final synthetic this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;Landroidx/recyclerview/widget/RecyclerView;Lcom/tamsiree/rxkit/interfaces/OnDoIntListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/recyclerview/widget/RecyclerView;",
            "Lcom/tamsiree/rxkit/interfaces/OnDoIntListener;",
            ")V"
        }
    .end annotation

    .line 30
    iput-object p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->$mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    iput-object p3, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->$listener:Lcom/tamsiree/rxkit/interfaces/OnDoIntListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageSelected(I)V
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->$listener:Lcom/tamsiree/rxkit/interfaces/OnDoIntListener;

    invoke-interface {v0, p1}, Lcom/tamsiree/rxkit/interfaces/OnDoIntListener;->doSomething(I)V

    return-void
.end method

.method public onScrollStateChanged(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 5

    const/4 p1, 0x0

    if-nez p2, :cond_3

    .line 34
    iget-object p2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->getLinearSnapHelper()Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;

    move-result-object p2

    iget-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$getMCurrentItemOffset$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$getMCurrentItemOffset$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I

    move-result v0

    iget-object v2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->$mRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v3

    if-nez v3, :cond_0

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_0
    const-string v4, "mRecyclerView.adapter!!"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-static {v2, v3}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$getDestItemOffset(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)I

    move-result v2

    if-ne v0, v2, :cond_2

    :cond_1
    move p1, v1

    :cond_2
    iput-boolean p1, p2, Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;->mNoNeedToScroll:Z

    return-void

    .line 36
    :cond_3
    iget-object p2, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->getLinearSnapHelper()Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;

    move-result-object p2

    iput-boolean p1, p2, Lcom/tamsiree/rxui/view/tcardgralleryview/CardLinearSnapHelper;->mNoNeedToScroll:Z

    return-void
.end method

.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 0

    if-eqz p2, :cond_0

    .line 44
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$getMCurrentItemOffset$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)I

    move-result p3

    add-int/2addr p3, p2

    invoke-static {p1, p3}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$setMCurrentItemOffset$p(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;I)V

    .line 45
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$computeCurrentItemPos(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)V

    .line 48
    iget-object p1, p0, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper$attachToRecyclerView$1;->this$0:Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;->access$onScrolledChangedCallback(Lcom/tamsiree/rxui/view/tcardgralleryview/CardScaleHelper;)V

    :cond_0
    return-void
.end method
