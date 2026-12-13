.class Lcom/arlib/floatingsearchview/FloatingSearchView$1;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;->onLayout(ZIIII)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

.field final synthetic val$finalHeight:I


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;I)V
    .locals 0

    .line 413
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$1;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$1;->val$finalHeight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 2

    .line 417
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$1;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$000(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/widget/RelativeLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v0

    iget v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$1;->val$finalHeight:I

    if-ne v0, v1, :cond_0

    .line 418
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$1;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$100(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/arlib/floatingsearchview/util/Util;->removeGlobalLayoutObserver(Landroid/view/View;Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 420
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$1;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$202(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)Z

    .line 421
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$1;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$300(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    .line 422
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$1;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$400(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 423
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$1;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$400(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;->onSuggestionSecHeightSet()V

    .line 424
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$1;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$402(Lcom/arlib/floatingsearchview/FloatingSearchView;Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;

    :cond_0
    return-void
.end method
