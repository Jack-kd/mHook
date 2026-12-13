.class Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$2;
.super Ljava/lang/Object;
.source "TVideoTimeline.java"

# interfaces
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->init(Landroid/util/AttributeSet;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)V
    .locals 0

    .line 294
    iput-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$2;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .locals 4

    .line 297
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$2;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    iget-boolean v0, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastMoveState:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 298
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$2;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 299
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$2;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 300
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$2;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->handler:Landroid/os/Handler;

    const-wide/16 v2, 0x44c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 302
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$2;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->scaleTimebarByFactor(FZ)V

    return v1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .locals 1

    .line 313
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$2;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$402(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Z)Z

    return-void
.end method
