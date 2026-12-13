.class Lcn/mhook/activity/debug/FridaTaskActivity$10$1;
.super Ljava/lang/Object;
.source "FridaTaskActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaTaskActivity$10;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaTaskActivity$10;

.field final synthetic val$res:Ljava/util/List;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaTaskActivity$10;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 224
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10$1;->this$1:Lcn/mhook/activity/debug/FridaTaskActivity$10;

    iput-object p2, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10$1;->val$res:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 227
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10$1;->this$1:Lcn/mhook/activity/debug/FridaTaskActivity$10;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaTaskActivity$10;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u65b9\u6cd5\uff08"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10$1;->val$res:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff09"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10$1;->val$res:Ljava/util/List;

    iget-object v3, p0, Lcn/mhook/activity/debug/FridaTaskActivity$10$1;->this$1:Lcn/mhook/activity/debug/FridaTaskActivity$10;

    iget-object v3, v3, Lcn/mhook/activity/debug/FridaTaskActivity$10;->this$0:Lcn/mhook/activity/debug/FridaTaskActivity;

    invoke-static {v3}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$fgetetMethod(Lcn/mhook/activity/debug/FridaTaskActivity;)Landroid/widget/EditText;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lcn/mhook/activity/debug/FridaTaskActivity;->-$$Nest$mshowListDialog(Lcn/mhook/activity/debug/FridaTaskActivity;Ljava/lang/String;Ljava/util/List;Landroid/widget/EditText;)V

    return-void
.end method
