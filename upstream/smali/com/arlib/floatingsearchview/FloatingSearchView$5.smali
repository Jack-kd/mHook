.class Lcom/arlib/floatingsearchview/FloatingSearchView$5;
.super Ljava/lang/Object;
.source "FloatingSearchView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 599
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$5;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 602
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$5;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    move-result-object p1

    const-string v0, ""

    invoke-virtual {p1, v0}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->setText(Ljava/lang/CharSequence;)V

    .line 603
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$5;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1000(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnClearSearchActionListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 604
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$5;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1000(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnClearSearchActionListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$OnClearSearchActionListener;->onClearSearchClicked()V

    :cond_0
    return-void
.end method
