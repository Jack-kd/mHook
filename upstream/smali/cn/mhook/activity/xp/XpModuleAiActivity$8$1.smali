.class Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;
.super Ljava/lang/Object;
.source "XpModuleAiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/xp/XpModuleAiActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$8;

.field final synthetic val$t:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcn/mhook/activity/xp/XpModuleAiActivity$8;Ljava/lang/Throwable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 237
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$8;

    iput-object p2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;->val$t:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 240
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$8;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fputextracting(Lcn/mhook/activity/xp/XpModuleAiActivity;Z)V

    .line 241
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$8;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2717 \u63d0\u53d6\u5931\u8d25\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;->val$t:Ljava/lang/Throwable;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 242
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$8;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u63d0\u53d6\u5931\u8d25: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;->val$t:Ljava/lang/Throwable;

    invoke-virtual {v3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 243
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$8;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$8;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;->val$t:Ljava/lang/Throwable;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/widget/GlassToast;->error(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
