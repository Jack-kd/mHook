.class Lcom/arlib/floatingsearchview/FloatingSearchView$17;
.super Landroidx/core/view/ViewPropertyAnimatorListenerAdapter;
.source "FloatingSearchView.java"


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

.field final synthetic val$newTranslationY:F


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;F)V
    .locals 0

    .line 1408
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$17;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$17;->val$newTranslationY:F

    invoke-direct {p0}, Landroidx/core/view/ViewPropertyAnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/view/View;)V
    .locals 1

    .line 1411
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$17;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$100(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/view/View;

    move-result-object p1

    iget v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$17;->val$newTranslationY:F

    invoke-virtual {p1, v0}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method
