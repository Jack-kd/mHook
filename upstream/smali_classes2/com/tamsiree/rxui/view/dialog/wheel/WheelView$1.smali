.class Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;
.super Ljava/lang/Object;
.source "WheelView.java"

# interfaces
.implements Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller$ScrollingListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)V
    .locals 0

    .line 122
    iput-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFinished()V
    .locals 2

    .line 145
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$000(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 146
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->notifyScrollingListenersAboutEnd()V

    .line 147
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$002(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;Z)Z

    .line 150
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$202(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;I)I

    .line 151
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->invalidate()V

    return-void
.end method

.method public onJustify()V
    .locals 3

    .line 156
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$200(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 157
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$300(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$200(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->scroll(II)V

    :cond_0
    return-void
.end method

.method public onScroll(I)V
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$100(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;I)V

    .line 133
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->getHeight()I

    move-result p1

    .line 134
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$200(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)I

    move-result v0

    if-le v0, p1, :cond_0

    .line 135
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$202(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;I)I

    .line 136
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$300(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->stopScrolling()V

    return-void

    .line 137
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$200(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)I

    move-result v0

    neg-int p1, p1

    if-ge v0, p1, :cond_1

    .line 138
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {v0, p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$202(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;I)I

    .line 139
    iget-object p1, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$300(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;)Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelScroller;->stopScrolling()V

    :cond_1
    return-void
.end method

.method public onStarted()V
    .locals 2

    .line 125
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->access$002(Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;Z)Z

    .line 126
    iget-object v0, p0, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView$1;->this$0:Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/dialog/wheel/WheelView;->notifyScrollingListenersAboutStart()V

    return-void
.end method
