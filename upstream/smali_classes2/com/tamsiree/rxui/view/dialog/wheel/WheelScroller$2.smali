.class Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;
.super Landroid/os/Handler;
.source "WheelScroller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)V
    .locals 0

    .line 183
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 185
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$100(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    .line 186
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$100(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->getCurrY()I

    move-result v0

    .line 187
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$000(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)I

    move-result v1

    sub-int/2addr v1, v0

    .line 188
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {v2, v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$002(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;I)I

    if-eqz v1, :cond_0

    .line 190
    iget-object v2, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$300(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$ScrollingListener;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$ScrollingListener;->onScroll(I)V

    .line 195
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$100(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)Landroid/widget/Scroller;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Scroller;->getFinalY()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1

    .line 196
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$100(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->getFinalY()I

    .line 197
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$100(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 199
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$100(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_2

    .line 200
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$400(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)Landroid/os/Handler;

    move-result-object v0

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void

    .line 201
    :cond_2
    iget p1, p1, Landroid/os/Message;->what:I

    if-nez p1, :cond_3

    .line 202
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->access$500(Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;)V

    return-void

    .line 204
    :cond_3
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->finishScrolling()V

    return-void
.end method
