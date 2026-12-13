.class Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;
.super Landroid/os/Handler;
.source "WheelScroller.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)V
    .locals 0

    .line 211
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 213
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->computeScrollOffset()Z

    .line 214
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->getCurrentScrollerPosition()I

    move-result v0

    .line 215
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->access$000(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)I

    move-result v1

    sub-int/2addr v1, v0

    .line 216
    iget-object v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-static {v2, v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->access$002(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;I)I

    if-eqz v1, :cond_0

    .line 218
    iget-object v2, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->access$200(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;

    move-result-object v2

    invoke-interface {v2, v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$ScrollingListener;->onScroll(I)V

    .line 223
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->getFinalScrollerPosition()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_1

    .line 225
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0, v1}, Landroid/widget/Scroller;->forceFinished(Z)V

    .line 227
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->scroller:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_2

    .line 228
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->access$300(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)Landroid/os/Handler;

    move-result-object v0

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void

    .line 229
    :cond_2
    iget p1, p1, Landroid/os/Message;->what:I

    if-nez p1, :cond_3

    .line 230
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->access$400(Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;)V

    return-void

    .line 232
    :cond_3
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller$2;->this$0:Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/wheelhorizontal/WheelScroller;->finishScrolling()V

    return-void
.end method
