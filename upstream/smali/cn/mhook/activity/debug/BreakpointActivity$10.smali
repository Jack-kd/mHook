.class Lcn/mhook/activity/debug/BreakpointActivity$10;
.super Ljava/lang/Object;
.source "BreakpointActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/BreakpointActivity;->runTask(Ljava/lang/String;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/BreakpointActivity;

.field final synthetic val$r:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/BreakpointActivity;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 258
    iput-object p1, p0, Lcn/mhook/activity/debug/BreakpointActivity$10;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    iput-object p2, p0, Lcn/mhook/activity/debug/BreakpointActivity$10;->val$r:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string/jumbo v0, "\u5f02\u5e38\uff1a"

    const/4 v1, 0x0

    .line 262
    :try_start_0
    iget-object v2, p0, Lcn/mhook/activity/debug/BreakpointActivity$10;->val$r:Ljava/lang/Runnable;

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 266
    :goto_0
    iget-object v0, p0, Lcn/mhook/activity/debug/BreakpointActivity$10;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$fputbusy(Lcn/mhook/activity/debug/BreakpointActivity;Z)V

    return-void

    :catchall_0
    move-exception v2

    .line 264
    :try_start_1
    iget-object v3, p0, Lcn/mhook/activity/debug/BreakpointActivity$10;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/BreakpointActivity;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    .line 266
    iget-object v2, p0, Lcn/mhook/activity/debug/BreakpointActivity$10;->this$0:Lcn/mhook/activity/debug/BreakpointActivity;

    invoke-static {v2, v1}, Lcn/mhook/activity/debug/BreakpointActivity;->-$$Nest$fputbusy(Lcn/mhook/activity/debug/BreakpointActivity;Z)V

    .line 267
    throw v0
.end method
