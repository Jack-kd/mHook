.class Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$1;
.super Landroid/os/Handler;
.source "QMUILinkTextView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;


# direct methods
.method constructor <init>(Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;Landroid/os/Looper;)V
    .locals 0

    .line 239
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$1;->this$0:Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    const/16 v0, 0x3e8

    .line 242
    iget v1, p1, Landroid/os/Message;->what:I

    if-eq v0, v1, :cond_0

    goto/16 :goto_0

    .line 246
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleMessage: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LinkTextView"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v0, v0, Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 248
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    .line 249
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$1;->this$0:Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;

    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;->access$000(Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;)Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$OnLinkClickListener;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 250
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    .line 251
    const-string v1, "tel:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 252
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 253
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$1;->this$0:Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;

    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;->access$000(Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;)Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$OnLinkClickListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$OnLinkClickListener;->onTelLinkClick(Ljava/lang/String;)V

    return-void

    .line 254
    :cond_1
    const-string v1, "mailto:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 255
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    .line 256
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$1;->this$0:Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;

    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;->access$000(Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;)Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$OnLinkClickListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$OnLinkClickListener;->onMailLinkClick(Ljava/lang/String;)V

    return-void

    .line 257
    :cond_2
    const-string v1, "http"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "https"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 258
    :cond_3
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$1;->this$0:Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;

    invoke-static {v0}, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;->access$000(Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView;)Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$OnLinkClickListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/qmuiteam/qmui/widget/textview/QMUILinkTextView$OnLinkClickListener;->onWebUrlLinkClick(Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method
