.class Lcom/arlib/floatingsearchview/FloatingSearchView$16;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;->swapSuggestions(Ljava/util/List;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

.field final synthetic val$newSearchSuggestions:Ljava/util/List;

.field final synthetic val$withAnim:Z


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Ljava/util/List;Z)V
    .locals 0

    .line 1349
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$16;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$16;->val$newSearchSuggestions:Ljava/util/List;

    iput-boolean p3, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$16;->val$withAnim:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 3

    .line 1352
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$16;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/arlib/floatingsearchview/util/Util;->removeGlobalLayoutObserver(Landroid/view/View;Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 1353
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$16;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$16;->val$newSearchSuggestions:Ljava/util/List;

    iget-boolean v2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$16;->val$withAnim:Z

    invoke-static {v0, v1, v2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$3000(Lcom/arlib/floatingsearchview/FloatingSearchView;Ljava/util/List;Z)Z

    move-result v0

    .line 1356
    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$16;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 1358
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->setReverseLayout(Z)V

    goto :goto_0

    .line 1360
    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$16;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$3100(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->reverseList()V

    const/4 v0, 0x1

    .line 1361
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->setReverseLayout(Z)V

    .line 1363
    :goto_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$16;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroidx/recyclerview/widget/RecyclerView;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAlpha(F)V

    return-void
.end method
