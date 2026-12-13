.class Lcom/arlib/floatingsearchview/FloatingSearchView$15;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;->setupSuggestionSection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;)V
    .locals 0

    .line 1284
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$15;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;)V
    .locals 3

    .line 1288
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$15;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSearchListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1289
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$15;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSearchListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$OnSearchListener;->onSuggestionClicked(Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;)V

    .line 1292
    :cond_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$15;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2700(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1293
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$15;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1202(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)Z

    .line 1295
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$15;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1102(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)Z

    .line 1296
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$15;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2000(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1297
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$15;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-interface {p1}, Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;->getBody()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSearchBarTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1299
    :cond_1
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$15;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-interface {p1}, Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;->getBody()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->setSearchText(Ljava/lang/CharSequence;)V

    .line 1302
    :goto_0
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$15;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1700(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V

    :cond_2
    return-void
.end method

.method public onMoveItemToSearchClicked(Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;)V
    .locals 1

    .line 1309
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$15;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-interface {p1}, Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;->getBody()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2800(Lcom/arlib/floatingsearchview/FloatingSearchView;Ljava/lang/CharSequence;)V

    return-void
.end method
