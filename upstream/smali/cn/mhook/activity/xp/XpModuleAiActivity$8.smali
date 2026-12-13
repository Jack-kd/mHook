.class Lcn/mhook/activity/xp/XpModuleAiActivity$8;
.super Ljava/lang/Object;
.source "XpModuleAiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/xp/XpModuleAiActivity;->extractAndShow()V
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

    .line 229
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 232
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 235
    :try_start_0
    iget-object v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v2}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgetapkFile(Lcn/mhook/activity/xp/XpModuleAiActivity;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Lcn/mhook/analyze/XpExtract;->extract(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 248
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    .line 249
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;

    invoke-direct {v1, p0, v2, v3, v4}, Lcn/mhook/activity/xp/XpModuleAiActivity$8$2;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity$8;Ljava/lang/String;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    move-exception v0

    .line 237
    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$8;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity$8$1;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity$8;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
