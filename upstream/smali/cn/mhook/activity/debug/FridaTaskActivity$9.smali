.class Lcn/mhook/activity/debug/FridaTaskActivity$9;
.super Ljava/lang/Object;
.source "FridaTaskActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaTaskActivity;->searchClasses()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

.field final synthetic val$kw:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 183
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$9;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaTaskActivity$9;->val$kw:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string/jumbo v0, "\uff08\u5173\u952e\u5b57\uff1a"

    const-string/jumbo v1, "\u5339\u914d\u7c7b "

    .line 186
    iget-object v2, p0, Lcn/mhook/activity/debug/FridaTaskActivity$9;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {v2}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mindex(Lcn/mhook/activity/debug/FridaTaskActivity;)Lcn/mhook/debug/ApkClassIndex;

    move-result-object v2

    if-nez v2, :cond_0

    .line 188
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity$9;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    const-string/jumbo v1, "\u7d22\u5f15\u4e0d\u53ef\u7528"

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    return-void

    .line 192
    :cond_0
    :try_start_0
    iget-object v3, p0, Lcn/mhook/activity/debug/FridaTaskActivity$9;->val$kw:Ljava/lang/String;

    const/16 v4, 0x1f4

    invoke-virtual {v2, v3, v4}, Lcn/mhook/debug/ApkClassIndex;->searchClasses(Ljava/lang/String;I)Ljava/util/List;

    move-result-object v2

    .line 193
    iget-object v3, p0, Lcn/mhook/activity/debug/FridaTaskActivity$9;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " \u4e2a"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcn/mhook/activity/debug/FridaTaskActivity$9;->val$kw:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v0, ""

    goto :goto_0

    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity$9;->val$kw:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v4, "\uff09"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    .line 194
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity$9;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/debug/FridaTaskActivity$9$1;

    invoke-direct {v1, p0, v2}, Lcn/mhook/activity/debug/FridaTaskActivity$9$1;-><init>(Lcn/mhook/activity/debug/FridaTaskActivity$9;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 201
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$9;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u641c\u7d22\u5931\u8d25\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;)V

    return-void
.end method
