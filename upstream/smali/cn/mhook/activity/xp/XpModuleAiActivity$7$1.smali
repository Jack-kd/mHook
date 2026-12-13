.class Lcn/mhook/activity/xp/XpModuleAiActivity$7$1;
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


# direct methods
.method constructor <init>(Lcn/mhook/activity/xp/XpModuleAiActivity$7;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$1;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 156
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$1;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u2713 APK \u5df2\u5c31\u7eea\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$1;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$7;

    iget-object v2, v2, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v2}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgetapkFile(Lcn/mhook/activity/xp/XpModuleAiActivity;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 157
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$1;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string/jumbo v2, "\u5df2\u9009\u62e9\uff1a"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$1;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$7;

    iget-object v2, v2, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v2}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgetapkFile(Lcn/mhook/activity/xp/XpModuleAiActivity;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "\uff0c\u6b63\u5728\u63d0\u53d6 hook \u70b9\u2026"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$msetStatus(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/lang/String;)V

    .line 158
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7$1;->this$1:Lcn/mhook/activity/xp/XpModuleAiActivity$7;

    iget-object v0, v0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mextractAndShow(Lcn/mhook/activity/xp/XpModuleAiActivity;)V

    return-void
.end method
