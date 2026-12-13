.class Lcom/arlib/floatingsearchview/FloatingSearchView$8;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Lcom/arlib/floatingsearchview/util/view/SearchInputView$OnKeyboardDismissedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/arlib/floatingsearchview/FloatingSearchView;->setupQueryBar()V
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

    .line 649
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$8;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onKeyboardDismissed()V
    .locals 2

    .line 652
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$8;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1800(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 653
    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$8;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1700(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V

    :cond_0
    return-void
.end method
