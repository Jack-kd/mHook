.class Lcn/mhook/activity/debug/FridaDebugActivity$16;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity;->runTask(Ljava/lang/String;Lcn/mhook/activity/debug/FridaDebugActivity$Task;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

.field final synthetic val$task:Lcn/mhook/activity/debug/FridaDebugActivity$Task;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity;Lcn/mhook/activity/debug/FridaDebugActivity$Task;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 318
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16;->val$task:Lcn/mhook/activity/debug/FridaDebugActivity$Task;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string/jumbo v0, "\u5f02\u5e38\uff1a"

    const/4 v1, 0x0

    .line 322
    :try_start_0
    iget-object v2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16;->val$task:Lcn/mhook/activity/debug/FridaDebugActivity$Task;

    invoke-interface {v2}, Lcn/mhook/activity/debug/FridaDebugActivity$Task;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 326
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fputbusy(Lcn/mhook/activity/debug/FridaDebugActivity;Z)V

    .line 327
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/debug/FridaDebugActivity$16$1;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$16$1;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity$16;)V

    :goto_0
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    move-exception v2

    .line 324
    :try_start_1
    iget-object v3, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaDebugActivity;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 326
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fputbusy(Lcn/mhook/activity/debug/FridaDebugActivity;Z)V

    .line 327
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/debug/FridaDebugActivity$16$1;

    invoke-direct {v1, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$16$1;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity$16;)V

    goto :goto_0

    :catchall_1
    move-exception v0

    .line 326
    iget-object v2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v2, v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fputbusy(Lcn/mhook/activity/debug/FridaDebugActivity;Z)V

    .line 327
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$16;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaDebugActivity$16$1;

    invoke-direct {v2, p0}, Lcn/mhook/activity/debug/FridaDebugActivity$16$1;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity$16;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 333
    throw v0
.end method
