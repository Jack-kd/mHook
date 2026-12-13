.class Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;
.super Ljava/lang/Object;
.source "TVideoTimeline.java"

# interfaces
.implements Landroid/os/Handler$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;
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

    .line 108
    iput-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)Z
    .locals 7

    .line 112
    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto/16 :goto_0

    .line 117
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$000(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 118
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$100(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 119
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "NO VIDEO currentTimeInMillisecond:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$200(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " lastcurrentTimeInMillisecond:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    iget-wide v0, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastcurrentTimeInMillisecond:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ACTION_UP"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 120
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    iget-wide v0, p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastcurrentTimeInMillisecond:J

    invoke-static {p1, v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$202(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;J)J

    .line 121
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->invalidate()V

    .line 122
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    iget-boolean v0, p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastCheckState:Z

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$002(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Z)Z

    .line 123
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$300(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 124
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$300(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    move-result-object v0

    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenLeftTimeInMillisecond()J

    move-result-wide v1

    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenRightTimeInMillisecond()J

    move-result-wide v3

    const-wide/16 v5, -0x1

    invoke-interface/range {v0 .. v6}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;->onBarMove(JJJ)V

    goto :goto_0

    .line 127
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$300(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 128
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$300(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    move-result-object v0

    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenLeftTimeInMillisecond()J

    move-result-wide v1

    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenRightTimeInMillisecond()J

    move-result-wide v3

    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$200(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)J

    move-result-wide v5

    invoke-interface/range {v0 .. v6}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;->OnBarMoveFinish(JJJ)V

    goto :goto_0

    .line 132
    :cond_2
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$300(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 133
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$300(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    move-result-object v0

    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenLeftTimeInMillisecond()J

    move-result-wide v1

    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenRightTimeInMillisecond()J

    move-result-wide v3

    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$200(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)J

    move-result-wide v5

    invoke-interface/range {v0 .. v6}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;->OnBarMoveFinish(JJJ)V

    goto :goto_0

    .line 114
    :cond_3
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->openMove()V

    :cond_4
    :goto_0
    const/4 p1, 0x0

    return p1
.end method
