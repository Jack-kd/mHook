.class Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread$1;
.super Ljava/lang/Object;
.source "TVideoTimeline.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;)V
    .locals 0

    .line 1105
    iput-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread$1;->this$1:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1108
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread$1;->this$1:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$300(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1109
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread$1;->this$1:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$300(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    move-result-object v1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread$1;->this$1:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenLeftTimeInMillisecond()J

    move-result-wide v2

    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread$1;->this$1:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenRightTimeInMillisecond()J

    move-result-wide v4

    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread$1;->this$1:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;

    iget-object v0, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$200(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)J

    move-result-wide v6

    invoke-interface/range {v1 .. v7}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;->onBarMove(JJJ)V

    :cond_0
    return-void
.end method
