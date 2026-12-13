.class Lcn/mhook/activity/xp/XpModuleAiActivity$7$2;
.super Ljava/lang/Object;
.source "XpModuleAiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/xp/XpModuleAiActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$7;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcn/mhook/activity/xp/XpModuleAiActivity$7;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 162
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$2;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$7;

    iput-object p2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$2;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 165
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$2;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2717 \u590d\u5236\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$2;->val$t:Ljava/lang/Throwable;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 166
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$2;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u590d\u5236\u5931\u8d25: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$2;->val$t:Ljava/lang/Throwable;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 167
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$2;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$2;->val$t:Ljava/lang/Throwable;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
