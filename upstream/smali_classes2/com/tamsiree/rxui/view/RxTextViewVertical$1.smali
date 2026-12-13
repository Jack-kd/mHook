.class Lcom/tamsiree/rxui/view/RxTextViewVertical$1;
.super Landroid/os/Handler;
.source "RxTextViewVertical.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/RxTextViewVertical;->setTextStillTime(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

.field final synthetic val$time:J


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/RxTextViewVertical;J)V
    .locals 0

    .line 78
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    iput-wide p2, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;->val$time:J

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    .line 81
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    if-eq p1, v1, :cond_0

    return-void

    .line 90
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$200(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void

    .line 83
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$000(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-lez p1, :cond_2

    .line 84
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$108(Lcom/tamsiree/rxui/view/RxTextViewVertical;)I

    .line 85
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$000(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$100(Lcom/tamsiree/rxui/view/RxTextViewVertical;)I

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$000(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    rem-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {p1, v1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->setText(Ljava/lang/CharSequence;)V

    .line 87
    :cond_2
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;->this$0:Lcom/tamsiree/rxui/view/RxTextViewVertical;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxTextViewVertical;->access$200(Lcom/tamsiree/rxui/view/RxTextViewVertical;)Landroid/os/Handler;

    move-result-object p1

    iget-wide v1, p0, Lcom/tamsiree/rxui/view/RxTextViewVertical$1;->val$time:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method
