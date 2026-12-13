.class Lcn/mhook/rpgmv/RpgmvActivity$5;
.super Ljava/lang/Object;
.source "RpgmvActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/rpgmv/RpgmvActivity;->startInject()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/rpgmv/RpgmvActivity;


# direct methods
.method constructor <init>(Lcn/mhook/rpgmv/RpgmvActivity;)V
    .locals 0

    .line 240
    iput-object p1, p0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    const-string v0, "mv_mz_"

    .line 244
    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-virtual {v2}, Lcn/mhook/rpgmv/RpgmvActivity;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "rpgmv_out"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 245
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".apk"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 246
    iget-object v0, p0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetlocalApk(Lcn/mhook/rpgmv/RpgmvActivity;)Ljava/io/File;

    move-result-object v1

    iget-object v3, p0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v3}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$fgetdetectResult(Lcn/mhook/rpgmv/RpgmvActivity;)Lcn/mhook/rpgmv/RpgmvDetector$Result;

    move-result-object v3

    new-instance v4, Lcn/mhook/rpgmv/RpgmvActivity$5$1;

    invoke-direct {v4, p0}, Lcn/mhook/rpgmv/RpgmvActivity$5$1;-><init>(Lcn/mhook/rpgmv/RpgmvActivity$5;)V

    invoke-static {v0, v1, v2, v3, v4}, Lcn/mhook/rpgmv/RpgmvPayload;->inject(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcn/mhook/rpgmv/RpgmvDetector$Result;Lcn/mhook/rpgmv/RpgmvPayload$Progress;)Ljava/io/File;

    move-result-object v0

    .line 253
    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    invoke-static {v1, v0}, Lcn/mhook/rpgmv/RpgmvActivity;->-$$Nest$mexportToMhookDump(Lcn/mhook/rpgmv/RpgmvActivity;Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 254
    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v2, Lcn/mhook/rpgmv/RpgmvActivity$5$2;

    invoke-direct {v2, p0, v0}, Lcn/mhook/rpgmv/RpgmvActivity$5$2;-><init>(Lcn/mhook/rpgmv/RpgmvActivity$5;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcn/mhook/rpgmv/RpgmvActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 270
    iget-object v1, p0, Lcn/mhook/rpgmv/RpgmvActivity$5;->this$0:Lcn/mhook/rpgmv/RpgmvActivity;

    new-instance v2, Lcn/mhook/rpgmv/RpgmvActivity$5$3;

    invoke-direct {v2, p0, v0}, Lcn/mhook/rpgmv/RpgmvActivity$5$3;-><init>(Lcn/mhook/rpgmv/RpgmvActivity$5;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Lcn/mhook/rpgmv/RpgmvActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
