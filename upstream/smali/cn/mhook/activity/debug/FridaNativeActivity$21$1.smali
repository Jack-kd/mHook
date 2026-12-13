.class Lcn/mhook/activity/debug/FridaNativeActivity$21$1;
.super Ljava/lang/Object;
.source "FridaNativeActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/debug/FridaNativeActivity$21;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;


# direct methods
.method constructor <init>(Lcn/mhook/activity/debug/FridaNativeActivity$21;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, "am start -n "

    .line 261
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/debug/GadgetManager;->cleanDexDump(Ljava/lang/String;)V

    .line 262
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/debug/NativeScriptBuilder;->dumpDex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 263
    iget-object v2, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v2, v2, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    iget-object v3, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v3, v3, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v3}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaNativeActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcn/mhook/debug/GadgetManager;->deploy(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 264
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    const-string/jumbo v1, "\u90e8\u7f72\u5931\u8d25\uff0c\u5df2\u4e2d\u6b62"

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    return-void

    .line 267
    :cond_0
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v2, v2, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v2}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v3, v3, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v3}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaNativeActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcn/mhook/debug/GadgetManager;->inject(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 268
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    const-string/jumbo v1, "\u6ce8\u5165\u5931\u8d25\uff0c\u5df2\u4e2d\u6b62"

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    return-void

    .line 271
    :cond_1
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    const-string/jumbo v2, "\u91cd\u542f\u76ee\u6807 App \u89e6\u53d1\u52a8\u6001\u5206\u6790 ..."

    invoke-static {v1, v2}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    .line 272
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/debug/GadgetManager;->restartApp(Ljava/lang/String;)Z

    .line 275
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-virtual {v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/cn.mhook.activity.debug.FridaNativeActivity --es pkg "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " --es name "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 276
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetappName(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_2

    const-string v1, ""

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetappName(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 275
    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 279
    :catchall_0
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    const-string/jumbo v1, "\u7b49\u5f85\u52a8\u6001\u5206\u6790\u5b8c\u6210\uff08App \u4f1a\u81ea\u52a8\u542f\u52a8\uff0c\u8f6e\u8be2 dexdump\uff09..."

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, -0x1

    move v4, v0

    move v3, v1

    :goto_1
    const/16 v5, 0x3c

    if-gt v3, v5, :cond_9

    const-wide/16 v5, 0x7d0

    .line 283
    :try_start_1
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 286
    :catch_0
    iget-object v5, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v5, v5, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v5}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcn/mhook/debug/GadgetManager;->countDexDump(Ljava/lang/String;)I

    move-result v5

    if-nez v5, :cond_4

    .line 287
    rem-int/lit8 v6, v3, 0x3

    if-nez v6, :cond_4

    .line 288
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "ls /data/data/"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v7, v7, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v7}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "/files/dexdump 2>&1"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 289
    iget-object v7, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v7, v7, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "  diag: ["

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez v6, :cond_3

    const-string v6, "null"

    goto :goto_2

    :cond_3
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    :goto_2
    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, "]"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    :cond_4
    if-lez v5, :cond_5

    if-ne v5, v2, :cond_5

    add-int/2addr v4, v1

    const/4 v2, 0x2

    if-lt v4, v2, :cond_6

    .line 294
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  dexdump \u7a33\u5b9a\u5728 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u4e2a dex"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    move v4, v0

    .line 301
    :cond_6
    rem-int/lit8 v2, v3, 0x3

    if-eqz v2, :cond_7

    if-lez v5, :cond_8

    .line 302
    :cond_7
    iget-object v2, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v2, v2, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "  "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    mul-int/lit8 v7, v3, 0x2

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "s: dexdump="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    :cond_8
    add-int/lit8 v3, v3, 0x1

    move v2, v5

    goto/16 :goto_1

    .line 305
    :cond_9
    :goto_3
    iget-object v0, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v0, v0, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v1}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$fgetpkg(Lcn/mhook/activity/debug/FridaNativeActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v2, v2, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    invoke-static {v2}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mlogger(Lcn/mhook/activity/debug/FridaNativeActivity;)Lcn/mhook/debug/FridaServerManager$Progress;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcn/mhook/debug/GadgetManager;->packageDexDump(Landroid/content/Context;Ljava/lang/String;Lcn/mhook/debug/FridaServerManager$Progress;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 307
    iget-object v1, p0, Lcn/mhook/activity/debug/FridaNativeActivity$21$1;->this$1:Lcn/mhook/activity/debug/FridaNativeActivity$21;

    iget-object v1, v1, Lcn/mhook/activity/debug/FridaNativeActivity$21;->this$0:Lcn/mhook/activity/debug/FridaNativeActivity;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string/jumbo v3, "\u5b8c\u6210\uff1a"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcn/mhook/activity/debug/FridaNativeActivity;->-$$Nest$mappendLog(Lcn/mhook/activity/debug/FridaNativeActivity;Ljava/lang/String;)V

    :cond_a
    return-void
.end method
