.class Lcom/arlib/floatingsearchview/FloatingSearchView$12;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;->setSearchFocused(Z)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

.field final synthetic val$focused:Z


# direct methods
.method constructor <init>(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V
    .locals 0

    .line 1245
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$12;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iput-boolean p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$12;->val$focused:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSuggestionSecHeightSet()V
    .locals 2

    .line 1248
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$12;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iget-boolean v1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$12;->val$focused:Z

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1700(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V

    .line 1249
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$12;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$402(Lcom/arlib/floatingsearchview/FloatingSearchView;Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnSuggestionSecHeightSetListener;

    return-void
.end method
