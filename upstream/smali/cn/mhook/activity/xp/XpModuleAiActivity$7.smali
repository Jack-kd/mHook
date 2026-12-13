.class Lcn/mhook/activity/xp/XpModuleAiActivity$7;
.super Ljava/lang/Object;
.source "XpModuleAiActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/xp/XpModuleAiActivity;->copyApk(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcn/mhook/activity/xp/XpModuleAiActivity;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 141
    iput-object p1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    iput-object p2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 145
    const-string v0, ".apk"

    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-virtual {v2}, Lcn/mhook/activity/xp/XpModuleAiActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string/jumbo v3, "xp_ai"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 146
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 147
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    const-string/jumbo v1, "\u65e0\u6cd5\u521b\u5efa\u7f13\u5b58\u76ee\u5f55"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 149
    :cond_1
    :goto_0
    iget-object v2, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    iget-object v3, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->val$uri:Landroid/net/Uri;

    invoke-static {v2, v3}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mqueryName(Lcn/mhook/activity/xp/XpModuleAiActivity;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    .line 150
    new-instance v3, Ljava/io/File;

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_1

    :cond_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-direct {v3, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 151
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->val$uri:Landroid/net/Uri;

    invoke-static {v0, v1, v3}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$mcopyUri(Lcn/mhook/activity/xp/XpModuleAiActivity;Landroid/net/Uri;Ljava/io/File;)V

    .line 152
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v0, v3}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fputapkFile(Lcn/mhook/activity/xp/XpModuleAiActivity;Ljava/io/File;)V

    .line 153
    iget-object v0, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v0}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/activity/xp/XpModuleAiActivity$7$1;

    invoke-direct {v1, p0}, Lcn/mhook/activity/xp/XpModuleAiActivity$7$1;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity$7;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 162
    iget-object v1, p0, Lcn/mhook/activity/xp/XpModuleAiActivity$7;->this$0:Lcn/mhook/activity/xp/XpModuleAiActivity;

    invoke-static {v1}, Lcn/mhook/activity/xp/XpModuleAiActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/xp/XpModuleAiActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/xp/XpModuleAiActivity$7$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/xp/XpModuleAiActivity$7$2;-><init>(Lcn/mhook/activity/xp/XpModuleAiActivity$7;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
