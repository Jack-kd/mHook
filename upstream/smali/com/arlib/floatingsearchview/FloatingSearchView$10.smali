.class Lcom/arlib/floatingsearchview/FloatingSearchView$10;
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

    .line 675
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$10;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 679
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$10;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-virtual {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->isSearchBarFocused()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 680
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$10;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1700(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V

    return-void

    .line 682
    :cond_0
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$10;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    iget p1, p1, Lcom/arlib/floatingsearchview/FloatingSearchView;->mLeftActionMode:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    goto :goto_0

    .line 694
    :cond_1
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$10;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2400(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnHomeActionClickListener;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 695
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$10;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2400(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnHomeActionClickListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView$OnHomeActionClickListener;->onHomeClicked()V

    :cond_2
    :goto_0
    return-void

    .line 691
    :cond_3
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$10;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1, v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1700(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)V

    return-void

    .line 684
    :cond_4
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$10;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2100(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/view/View$OnClickListener;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 685
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$10;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2100(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/view/View$OnClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$10;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {v0}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2200(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/widget/ImageView;

    move-result-object v0

    invoke-interface {p1, v0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    return-void

    .line 687
    :cond_5
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$10;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$2300(Lcom/arlib/floatingsearchview/FloatingSearchView;)V

    return-void
.end method
