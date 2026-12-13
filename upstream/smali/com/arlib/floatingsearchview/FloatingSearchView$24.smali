.class Lcom/arlib/floatingsearchview/FloatingSearchView$24;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;->onRestoreInstanceState(Landroid/os/Parcelable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

.field final synthetic val$savedState:Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)V
    .locals 0

    .line 1883
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$24;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$24;->val$savedState:Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuggestionSecHeightSet()V
    .locals 3

    .line 1886
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$24;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iget-object v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$24;->val$savedState:Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;

    invoke-static {v1}, Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;->access$3400(Lcom/arlib/floatingsearchview/FloatingSearchView$SavedState;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$6000(Lcom/arlib/floatingsearchview/FloatingSearchView;Ljava/util/List;Z)V

    .line 1887
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$24;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$402(Lcom/arlib/floatingsearchview/FloatingSearchView;Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;

    .line 1890
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$24;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0, v2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$6100(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V

    return-void
.end method
