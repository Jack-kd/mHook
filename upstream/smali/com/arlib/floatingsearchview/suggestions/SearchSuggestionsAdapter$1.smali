.class Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$1;
.super Ljava/lang/Object;
.source "SearchSuggestionsAdapter.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;)V
    .locals 0

    .line 144
    iput-object p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClicked(I)V
    .locals 2

    .line 149
    iget-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->access$100(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;)Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 150
    iget-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->access$100(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;)Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;

    move-result-object v0

    iget-object v1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-static {v1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->access$200(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;

    invoke-interface {v0, p1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;->onItemSelected(Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;)V

    :cond_0
    return-void
.end method

.method public onMoveItemToSearchClicked(I)V
    .locals 2

    .line 157
    iget-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->access$100(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;)Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 158
    iget-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->access$100(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;)Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;

    move-result-object v0

    iget-object v1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;

    invoke-static {v1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->access$200(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;)Ljava/util/List;

    move-result-object v1

    .line 159
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;

    .line 158
    invoke-interface {v0, p1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;->onMoveItemToSearchClicked(Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;)V

    :cond_0
    return-void
.end method
