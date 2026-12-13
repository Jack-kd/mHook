.class Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$1;
.super Ljava/lang/Object;
.source "RxTextViewVerticalMore.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->setViews(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;

.field final synthetic val$position:I

.field final synthetic val$views:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;ILjava/util/List;)V
    .locals 0

    .line 64
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$1;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;

    iput p2, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$1;->val$position:I

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$1;->val$views:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 67
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$1;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->access$000(Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;)Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$OnItemClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 68
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$1;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;->access$000(Lcom/tamsiree/rxui/view/RxTextViewVerticalMore;)Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$OnItemClickListener;

    move-result-object p1

    iget v0, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$1;->val$position:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$1;->val$views:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-interface {p1, v0, v1}, Lcom/tamsiree/rxui/view/RxTextViewVerticalMore$OnItemClickListener;->onItemClick(ILandroid/view/View;)V

    :cond_0
    return-void
.end method
