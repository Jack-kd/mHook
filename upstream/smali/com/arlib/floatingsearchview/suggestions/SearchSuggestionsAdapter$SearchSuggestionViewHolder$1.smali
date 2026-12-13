.class Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$1;
.super Ljava/lang/Object;
.source "SearchSuggestionsAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;-><init>(Landroid/view/View;Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 96
    iget-object p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;

    invoke-virtual {p1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->getAdapterPosition()I

    move-result p1

    .line 97
    iget-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->access$000(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;)Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 98
    iget-object p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->access$000(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;)Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;

    move-result-object p1

    iget-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$1;->this$0:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;

    invoke-virtual {v0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->getAdapterPosition()I

    move-result v0

    invoke-interface {p1, v0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;->onMoveItemToSearchClicked(I)V

    :cond_0
    return-void
.end method
