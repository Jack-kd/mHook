.class public Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "SearchSuggestionsAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SearchSuggestionViewHolder"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;
    }
.end annotation


# instance fields
.field public body:Landroid/widget/TextView;

.field public leftIcon:Landroid/widget/ImageView;

.field private mListener:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;

.field public rightIcon:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;)V
    .locals 0

    .line 85
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 87
    iput-object p2, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->mListener:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;

    .line 88
    sget p2, Lcom/arlib/floatingsearchview/R$id;->body:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->body:Landroid/widget/TextView;

    .line 89
    sget p2, Lcom/arlib/floatingsearchview/R$id;->left_icon:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->leftIcon:Landroid/widget/ImageView;

    .line 90
    sget p2, Lcom/arlib/floatingsearchview/R$id;->right_icon:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->rightIcon:Landroid/widget/ImageView;

    .line 92
    new-instance p2, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$1;

    invoke-direct {p2, p0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$1;-><init>(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    iget-object p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->itemView:Landroid/view/View;

    new-instance p2, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$2;

    invoke-direct {p2, p0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$2;-><init>(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;)Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;
    .locals 0

    .line 69
    iget-object p0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->mListener:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;

    return-object p0
.end method
