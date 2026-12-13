.class Lcom/tamsiree/rxui/view/TUnReadView$1;
.super Landroid/os/Handler;
.source "TUnReadView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/TUnReadView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/TUnReadView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/TUnReadView;)V
    .locals 0

    .line 53
    iput-object p1, p0, Lcom/tamsiree/rxui/view/TUnReadView$1;->this$0:Lcom/tamsiree/rxui/view/TUnReadView;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 57
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 p1, 0x2

    if-eq v0, p1, :cond_0

    return-void

    .line 62
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/TUnReadView$1;->this$0:Lcom/tamsiree/rxui/view/TUnReadView;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    iget-object p1, p0, Lcom/tamsiree/rxui/view/TUnReadView$1;->this$0:Lcom/tamsiree/rxui/view/TUnReadView;

    iget-object p1, p1, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    sget v0, Lcom/tamsiree/rxui/R$drawable;->skin_tips_new:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundResource(I)V

    return-void

    .line 59
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/TUnReadView$1;->this$0:Lcom/tamsiree/rxui/view/TUnReadView;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/TUnReadView;->tipTextView:Landroid/widget/TextView;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
