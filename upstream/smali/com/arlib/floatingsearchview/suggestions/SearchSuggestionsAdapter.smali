.class public Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "SearchSuggestionsAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;,
        Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;,
        Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$OnBindSuggestionCallback;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "SearchSuggestionsAdapter"


# instance fields
.field private mBodyTextSizePx:I

.field private mContext:Landroid/content/Context;

.field private mListener:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;

.field private mOnBindSuggestionCallback:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$OnBindSuggestionCallback;

.field private mRightIconColor:I

.field private mRightIconDrawable:Landroid/graphics/drawable/Drawable;

.field private mSearchSuggestions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;",
            ">;"
        }
    .end annotation
.end field

.field private mShowRightMoveUpBtn:Z

.field private mTextColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;ILcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;)V
    .locals 1

    .line 116
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mSearchSuggestions:Ljava/util/List;

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mShowRightMoveUpBtn:Z

    const/4 v0, -0x1

    .line 51
    iput v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mTextColor:I

    .line 52
    iput v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mRightIconColor:I

    .line 117
    iput-object p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mContext:Landroid/content/Context;

    .line 118
    iput-object p3, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mListener:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;

    .line 119
    iput p2, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mBodyTextSizePx:I

    .line 121
    sget p2, Lcom/arlib/floatingsearchview/R$drawable;->ic_arrow_back_black_24dp:I

    invoke-static {p1, p2}, Lcom/arlib/floatingsearchview/util/Util;->getWrappedDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mRightIconDrawable:Landroid/graphics/drawable/Drawable;

    .line 122
    iget-object p2, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mContext:Landroid/content/Context;

    sget p3, Lcom/arlib/floatingsearchview/R$color;->gray_active_icon:I

    invoke-static {p2, p3}, Lcom/arlib/floatingsearchview/util/Util;->getColor(Landroid/content/Context;I)I

    move-result p2

    invoke-static {p1, p2}, Landroidx/core/graphics/drawable/DrawableCompat;->setTint(Landroid/graphics/drawable/Drawable;I)V

    return-void
.end method

.method static synthetic access$100(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;)Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mListener:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$Listener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;)Ljava/util/List;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mSearchSuggestions:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public getDataSet()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "+",
            "Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;",
            ">;"
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mSearchSuggestions:Ljava/util/List;

    return-object v0
.end method

.method public getItemCount()I
    .locals 1

    .line 203
    iget-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mSearchSuggestions:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 7

    .line 174
    check-cast p1, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;

    .line 176
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mShowRightMoveUpBtn:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 177
    iget-object v0, p1, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->rightIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 178
    iget-object v0, p1, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->rightIcon:Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    .line 180
    :cond_0
    iget-object v0, p1, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->rightIcon:Landroid/widget/ImageView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setEnabled(Z)V

    .line 181
    iget-object v0, p1, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->rightIcon:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 184
    :goto_0
    iget-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mSearchSuggestions:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;

    .line 185
    iget-object v0, p1, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->body:Landroid/widget/TextView;

    invoke-interface {v5}, Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;->getBody()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 187
    iget v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mTextColor:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    .line 188
    iget-object v0, p1, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->body:Landroid/widget/TextView;

    iget v2, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mTextColor:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 191
    :cond_1
    iget v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mRightIconColor:I

    if-eq v0, v1, :cond_2

    .line 192
    iget-object v0, p1, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->rightIcon:Landroid/widget/ImageView;

    iget v1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mRightIconColor:I

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/util/Util;->setIconColor(Landroid/widget/ImageView;I)V

    .line 195
    :cond_2
    iget-object v1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mOnBindSuggestionCallback:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$OnBindSuggestionCallback;

    if-eqz v1, :cond_3

    .line 196
    iget-object v2, p1, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->itemView:Landroid/view/View;

    iget-object v3, p1, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->leftIcon:Landroid/widget/ImageView;

    iget-object v4, p1, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->body:Landroid/widget/TextView;

    move v6, p2

    invoke-interface/range {v1 .. v6}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$OnBindSuggestionCallback;->onBindSuggestion(Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/TextView;Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;I)V

    :cond_3
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 2

    .line 141
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lcom/arlib/floatingsearchview/R$layout;->search_suggestion_item:I

    const/4 v1, 0x0

    .line 142
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 143
    new-instance p2, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;

    new-instance v0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$1;

    invoke-direct {v0, p0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$1;-><init>(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;)V

    invoke-direct {p2, p1, v0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;-><init>(Landroid/view/View;Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder$Listener;)V

    .line 165
    iget-object p1, p2, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->rightIcon:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mRightIconDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 166
    iget-object p1, p2, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$SearchSuggestionViewHolder;->body:Landroid/widget/TextView;

    iget v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mBodyTextSizePx:I

    int-to-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/TextView;->setTextSize(IF)V

    return-object p2
.end method

.method public reverseList()V
    .locals 1

    .line 243
    iget-object v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mSearchSuggestions:Ljava/util/List;

    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 244
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setOnBindSuggestionCallback(Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$OnBindSuggestionCallback;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mOnBindSuggestionCallback:Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter$OnBindSuggestionCallback;

    return-void
.end method

.method public setRightIconColor(I)V
    .locals 1

    .line 221
    iget v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mRightIconColor:I

    if-eq v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 224
    :goto_0
    iput p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mRightIconColor:I

    if-eqz v0, :cond_1

    .line 226
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method

.method public setShowMoveUpIcon(Z)V
    .locals 1

    .line 233
    iget-boolean v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mShowRightMoveUpBtn:Z

    if-eq v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 236
    :goto_0
    iput-boolean p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mShowRightMoveUpBtn:Z

    if-eqz v0, :cond_1

    .line 238
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method

.method public setTextColor(I)V
    .locals 1

    .line 209
    iget v0, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mTextColor:I

    if-eq v0, p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 212
    :goto_0
    iput p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mTextColor:I

    if-eqz v0, :cond_1

    .line 214
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->notifyDataSetChanged()V

    :cond_1
    return-void
.end method

.method public swapData(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/arlib/floatingsearchview/suggestions/model/SearchSuggestion;",
            ">;)V"
        }
    .end annotation

    .line 126
    iput-object p1, p0, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->mSearchSuggestions:Ljava/util/List;

    .line 127
    invoke-virtual {p0}, Lcom/arlib/floatingsearchview/suggestions/SearchSuggestionsAdapter;->notifyDataSetChanged()V

    return-void
.end method
