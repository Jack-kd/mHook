.class Lcom/arlib/floatingsearchview/FloatingSearchView$18;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Landroidx/core/view/ViewPropertyAnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;->updateSuggestionsSectionHeight(Ljava/util/List;Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

.field final synthetic val$fullyInvisibleTranslationY:F


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;F)V
    .locals 0

    .line 1398
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$18;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$18;->val$fullyInvisibleTranslationY:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/view/View;)V
    .locals 1

    .line 1402
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$18;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$3200(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1403
    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p1

    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$18;->val$fullyInvisibleTranslationY:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 1404
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$18;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$3200(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionsListHeightChanged;->onSuggestionsListHeightChanged(F)V

    :cond_0
    return-void
.end method
