.class Lcn/mhook/activity/debug/FridaDebugActivity$17;
.super Ljava/lang/Object;
.source "FridaDebugActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaDebugActivity;->refreshStatus()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/debug/FridaDebugActivity;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaDebugActivity;)V
    .locals 0

    .line 339
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$17;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 342
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Root \u6743\u9650\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 343
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->hasRoot()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 344
    const-string/jumbo v2, "\u6709"

    goto :goto_0

    :cond_0
    const-string/jumbo v2, "\u65e0\uff08\u672c\u6a21\u5f0f\u9700\u8981 root\uff09"

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\nCPU \u67b6\u6784\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 345
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->abiDisplay()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "\uff08\u5bf9\u5e94 "

    .line 346
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->abiTag()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "\uff09\n\u672c\u5730\u4e8c\u8fdb\u5236\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 347
    iget-object v2, p0, Lcn/mhook/activity/debug/FridaDebugActivity$17;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v2}, Lcn/mhook/debug/FridaServerManager;->localBinary(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    .line 348
    iget-object v3, p0, Lcn/mhook/activity/debug/FridaDebugActivity$17;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v3}, Lcn/mhook/debug/FridaServerManager;->isExtracted(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 350
    new-instance v3, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u5df2\u89e3\u538b "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v4

    const/16 v2, 0x14

    shr-long/2addr v4, v2

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " MB"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    const-string/jumbo v2, "\u672a\u89e3\u538b"

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    .line 351
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 352
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->abiTag()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    .line 354
    iget-object v4, p0, Lcn/mhook/activity/debug/FridaDebugActivity$17;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v4, v2}, Lcn/mhook/debug/FridaAssetDownloader;->serverXzReady(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    .line 355
    iget-object v5, p0, Lcn/mhook/activity/debug/FridaDebugActivity$17;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v5, v2}, Lcn/mhook/debug/FridaAssetDownloader;->gadgetXzReady(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    .line 356
    const-string v5, "frida \u7ec4\u4ef6\uff1a"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-eqz v4, :cond_2

    if-eqz v2, :cond_2

    .line 357
    const-string/jumbo v2, "\u5df2\u4e0b\u8f7d\uff08server + gadget\uff09"

    goto :goto_2

    :cond_2
    if-eqz v4, :cond_3

    .line 358
    const-string/jumbo v2, "\u4ec5 frida-server \u5df2\u4e0b\u8f7d"

    goto :goto_2

    :cond_3
    if-eqz v2, :cond_4

    .line 359
    const-string/jumbo v2, "\u4ec5 frida-gadget \u5df2\u4e0b\u8f7d"

    goto :goto_2

    .line 360
    :cond_4
    const-string/jumbo v2, "\u672a\u4e0b\u8f7d\uff0c\u8bf7\u70b9\u300c\u4e0b\u8f7d frida \u7ec4\u4ef6\u300d"

    .line 357
    :goto_2
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 361
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    if-eqz v1, :cond_8

    .line 364
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->isDeployed()Z

    move-result v1

    .line 365
    const-string/jumbo v2, "\u8fdc\u7aef\u90e8\u7f72\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v1, :cond_6

    const-string v4, "/data/local/tmp/frida-server"

    goto :goto_3

    :cond_6
    const-string/jumbo v4, "\u672a\u90e8\u7f72"

    :goto_3
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "\n\u8fd0\u884c\u72b6\u6001\uff1a"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 366
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 368
    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v4, "\u8fd0\u884c\u4e2d pid="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->pid()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v4, "\uff0c\u76d1\u542c 127.0.0.1:27042"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    .line 370
    :cond_7
    const-string/jumbo v2, "\u672a\u8fd0\u884c"

    .line 367
    :goto_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 370
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_8

    .line 372
    invoke-static {}, Lcn/mhook/debug/FridaServerManager;->remoteVersion()Ljava/lang/String;

    move-result-object v1

    .line 373
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    .line 374
    const-string/jumbo v2, "\u7248\u672c\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 378
    :cond_8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 379
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaDebugActivity$17;->this$0:Lcn/mhook/activity/debug/FridaDebugActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaDebugActivity;->-$$Nest$fgetmain(Lcn/mhook/activity/debug/FridaDebugActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/activity/debug/FridaDebugActivity$17$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/activity/debug/FridaDebugActivity$17$1;-><init>(Lcn/mhook/activity/debug/FridaDebugActivity$17;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
