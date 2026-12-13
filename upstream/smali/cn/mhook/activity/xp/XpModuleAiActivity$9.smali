.class Lcn/mhook/activity/xp/XpModuleAiActivity$9;
.super Ljava/lang/Object;
.source "XpModuleAiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/xp/XpModuleAiActivity;->extractAndRunAi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/xp/XpModuleAiActivity;)V
    .locals 0

    .line 269
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$9;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 274
    :try_start_0
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$9;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgetapkFile(Lcn/mhook/activity/xp/XpModuleAiActivity;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcn/mhook/analyze/XpExtract;->extract(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 287
    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$9;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/xp/XpModuleAiActivity$9$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity$9$2;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity$9;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    move-exception v0

    .line 276
    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$9;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/xp/XpModuleAiActivity$9$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity$9$1;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity$9;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
