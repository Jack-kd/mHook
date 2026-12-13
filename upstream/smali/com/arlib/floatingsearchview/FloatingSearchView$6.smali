.class Lcom/arlib/floatingsearchview/FloatingSearchView$6;
.super Lcom/arlib/floatingsearchview/util/adapter/TextWatcherAdapter;
.source "FloatingSearchView.java"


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

    .line 609
    iput-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-direct {p0}, Lcom/arlib/floatingsearchview/util/adapter/TextWatcherAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 614
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1100(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z

    move-result p1

    const/4 p2, 0x0

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1200(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z

    move-result p1

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 617
    :cond_0
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 p3, 0x4

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    .line 618
    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1300(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getVisibility()I

    move-result p1

    if-ne p1, p3, :cond_1

    .line 619
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1300(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/widget/ImageView;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 620
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1300(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 621
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1300(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-static {p1}, Landroidx/core/view/ViewCompat;->animate(Landroid/view/View;)Landroidx/core/view/ViewPropertyAnimatorCompat;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroidx/core/view/ViewPropertyAnimatorCompat;->alpha(F)Landroidx/core/view/ViewPropertyAnimatorCompat;

    move-result-object p1

    const-wide/16 p2, 0x1f4

    invoke-virtual {p1, p2, p3}, Landroidx/core/view/ViewPropertyAnimatorCompat;->setDuration(J)Landroidx/core/view/ViewPropertyAnimatorCompat;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/core/view/ViewPropertyAnimatorCompat;->start()V

    goto :goto_0

    .line 622
    :cond_1
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_2

    .line 623
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1300(Lcom/arlib/floatingsearchview/FloatingSearchView;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 626
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1400(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;

    move-result-object p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1200(Lcom/arlib/floatingsearchview/FloatingSearchView;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1500(Lcom/arlib/floatingsearchview/FloatingSearchView;)Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    .line 627
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1400(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;

    move-result-object p1

    iget-object p2, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1500(Lcom/arlib/floatingsearchview/FloatingSearchView;)Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p3}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    move-result-object p3

    invoke-virtual {p3}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lcom/arlib/floatingsearchview/FloatingSearchView$OnQueryChangeListener;->onSearchTextChanged(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 615
    :cond_3
    :goto_1
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1102(Lcom/arlib/floatingsearchview/FloatingSearchView;Z)Z

    .line 632
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/arlib/floatingsearchview/FloatingSearchView$6;->this$0:Lcom/arlib/floatingsearchview/FloatingSearchView;

    invoke-static {p1}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$900(Lcom/arlib/floatingsearchview/FloatingSearchView;)Lcom/arlib/floatingsearchview/util/view/SearchInputView;

    move-result-object p2

    invoke-virtual {p2}, Lcom/arlib/floatingsearchview/util/view/SearchInputView;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/arlib/floatingsearchview/FloatingSearchView;->access$1502(Lcom/arlib/floatingsearchview/FloatingSearchView;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method
