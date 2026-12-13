.class Lcn/mhook/activity/debug/FridaTaskActivity$10;
.super Ljava/lang/Object;
.source "FridaTaskActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaTaskActivity;->listMethods()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

.field final synthetic val$cls:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 213
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10;->val$cls:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 216
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mindex(Lcn/mhook/activity/debug/FridaTaskActivity;)Lcn/mhook/debug/ApkClassIndex;

    move-result-object v0

    if-nez v0, :cond_0

    .line 218
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    const-string/jumbo v1, "\u7d22\u5f15\u4e0d\u53ef\u7528"

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    return-void

    .line 222
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10;->val$cls:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcn/mhook/debug/ApkClassIndex;->listMethods(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 223
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10;->val$cls:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u7684\u65b9\u6cd5 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u4e2a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    .line 224
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaTaskActivity$10$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/debug/FridaTaskActivity$10$1;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity$10;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 231
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u5217\u65b9\u6cd5\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    return-void
.end method
