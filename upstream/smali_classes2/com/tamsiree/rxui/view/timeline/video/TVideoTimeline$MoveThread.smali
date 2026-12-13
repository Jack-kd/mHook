.class Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;
.super Ljava/lang/Thread;
.source "TVideoTimeline.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MoveThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;


# direct methods
.method private constructor <init>(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)V
    .locals 0

    .line 1081
    iput-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;)V
    .locals 0

    .line 1081
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;-><init>(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 1084
    const-string v0, "thread is start"

    const-string v1, "MOVETHREAD"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1085
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$602(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Z)Z

    .line 1086
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$700(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    const-wide/16 v3, 0x3e8

    .line 1088
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    .line 1089
    const-string v0, "thread is running"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1090
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$200(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)J

    move-result-wide v5

    add-long/2addr v5, v3

    invoke-static {v0, v5, v6}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$202(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;J)J

    .line 1091
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$000(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1092
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$100(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1093
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$800(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)J

    move-result-wide v5

    const-wide/16 v7, -0x1

    cmp-long v0, v5, v7

    if-eqz v0, :cond_0

    .line 1095
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0, v5, v6}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$202(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;J)J

    goto :goto_1

    .line 1097
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$200(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-static {v0, v5, v6}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$202(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;J)J

    .line 1098
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$702(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Z)Z

    .line 1099
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$602(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Z)Z

    goto :goto_2

    .line 1104
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->postInvalidate()V

    .line 1105
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    new-instance v3, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread$1;

    invoke-direct {v3, p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread$1;-><init>(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;)V

    invoke-virtual {v0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1114
    iget-object v3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v3, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$602(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Z)Z

    .line 1115
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    .line 1118
    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->this$0:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;

    invoke-static {v0, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->access$602(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Z)Z

    .line 1119
    const-string v0, "thread is stop"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
