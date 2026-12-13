.class Lcom/tamsiree/rxui/view/RxTextViewVertical$2;
.super Ljava/lang/Object;
.source "RxTextViewVertical.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxTextViewVertical;->makeView()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxTextViewVertical;)V
    .locals 0

    .line 134
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$2;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 137
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$2;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$300(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Lcom/tamsiree/rxui/view/RxTextViewVertical$OnItemClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$2;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$000(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$2;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$100(Lcom/tamsiree/rxui/view/RxTextViewVertical;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 138
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$2;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$300(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Lcom/tamsiree/rxui/view/RxTextViewVertical$OnItemClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$2;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$100(Lcom/tamsiree/rxui/view/RxTextViewVertical;)I

    move-result v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$2;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$000(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    rem-int/2addr v0, v1

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/RxTextViewVertical$OnItemClickListener;->onItemClick(I)V

    :cond_0
    return-void
.end method
