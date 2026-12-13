.class Lcn/mhook/activity/SandboxDumpActivity$9;
.super Ljava/lang/Object;
.source "SandboxDumpActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/activity/SandboxDumpActivity;->pollDump(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/activity/SandboxDumpActivity;

.field final synthetic val$outDir:Ljava/io/File;

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$start:J


# direct methods
.method constructor <init>(Lcn/mhook/activity/SandboxDumpActivity;JLjava/io/File;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 543
    iput-object p1, p0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iput-wide p2, p0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$start:J

    iput-object p4, p0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$outDir:Ljava/io/File;

    iput-object p5, p0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    move-object/from16 v0, p0

    .line 547
    iget-wide v1, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$start:J

    const/4 v3, -0x1

    move v5, v3

    move-wide v3, v1

    :catchall_0
    :goto_0
    const-wide/16 v6, 0x3e8

    .line 551
    :try_start_0
    iget-object v8, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v9, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$outDir:Ljava/io/File;

    invoke-static {v8, v9}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mcountDex(Lcn/mhook/activity/SandboxDumpActivity;Ljava/io/File;)I

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    const-wide/32 v9, 0x15f90

    if-eq v8, v5, :cond_0

    .line 554
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 556
    iget-object v5, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v5}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/os/Handler;

    move-result-object v5

    new-instance v11, Lcn/mhook/activity/SandboxDumpActivity$9$1;

    invoke-direct {v11, v0, v8}, Lcn/mhook/activity/SandboxDumpActivity$9$1;-><init>(Lcn/mhook/activity/SandboxDumpActivity$9;I)V

    invoke-virtual {v5, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v5, v8

    goto :goto_1

    :catchall_1
    move v5, v8

    goto/16 :goto_4

    .line 564
    :cond_0
    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    sub-long v13, v11, v1

    const-wide/16 v15, 0x2710

    cmp-long v8, v13, v15

    if-ltz v8, :cond_1

    .line 569
    :try_start_3
    iget-wide v1, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$start:J

    sub-long v1, v11, v1

    sub-long v1, v9, v1

    div-long/2addr v1, v6

    long-to-int v1, v1

    .line 570
    iget-object v2, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v2}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/os/Handler;

    move-result-object v2

    new-instance v8, Lcn/mhook/activity/SandboxDumpActivity$9$2;

    invoke-direct {v8, v0, v5, v1}, Lcn/mhook/activity/SandboxDumpActivity$9$2;-><init>(Lcn/mhook/activity/SandboxDumpActivity$9;II)V

    invoke-virtual {v2, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-wide v1, v11

    goto :goto_1

    :catchall_2
    move-wide v1, v11

    goto/16 :goto_4

    .line 584
    :cond_1
    :goto_1
    :try_start_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    const/4 v8, 0x0

    if-lez v5, :cond_4

    .line 586
    iget-wide v13, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$start:J

    sub-long v13, v11, v13

    const-wide/16 v15, 0x61a8

    cmp-long v13, v13, v15

    if-lez v13, :cond_4

    sub-long v13, v11, v3

    const-wide/16 v15, 0x3a98

    cmp-long v13, v13, v15

    if-lez v13, :cond_4

    .line 588
    iget-object v9, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v9}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/os/Handler;

    move-result-object v9

    new-instance v10, Lcn/mhook/activity/SandboxDumpActivity$9$3;

    invoke-direct {v10, v0, v5}, Lcn/mhook/activity/SandboxDumpActivity$9$3;-><init>(Lcn/mhook/activity/SandboxDumpActivity$9;I)V

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 596
    iget-object v9, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v10, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$pkg:Ljava/lang/String;

    iget-object v11, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$outDir:Ljava/io/File;

    invoke-static {v9, v10, v11}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mexportZip(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_2

    .line 598
    iget-object v10, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v11, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$outDir:Ljava/io/File;

    invoke-static {v10, v11}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mdeleteDumpDir(Lcn/mhook/activity/SandboxDumpActivity;Ljava/io/File;)V

    .line 600
    :cond_2
    iget-object v10, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v10}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgetebpfMode(Lcn/mhook/activity/SandboxDumpActivity;)Z

    move-result v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    if-nez v10, :cond_3

    .line 602
    :try_start_5
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v10

    iget-object v11, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$pkg:Ljava/lang/String;

    invoke-virtual {v10, v11, v8}, Ltop/niunaijun/blackbox/BlackBoxCore;->stopPackage(Ljava/lang/String;I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 606
    :catchall_3
    :try_start_6
    iget-object v8, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v10, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$pkg:Ljava/lang/String;

    invoke-static {v8, v10}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$muninstallSandboxApp(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 608
    :cond_3
    iget-object v8, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v8}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/os/Handler;

    move-result-object v8

    new-instance v10, Lcn/mhook/activity/SandboxDumpActivity$9$4;

    invoke-direct {v10, v0, v9, v5}, Lcn/mhook/activity/SandboxDumpActivity$9$4;-><init>(Lcn/mhook/activity/SandboxDumpActivity$9;Ljava/lang/String;I)V

    invoke-virtual {v8, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3

    .line 631
    :cond_4
    iget-wide v13, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$start:J

    sub-long/2addr v11, v13

    cmp-long v9, v11, v9

    if-lez v9, :cond_7

    .line 633
    iget-object v9, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v9}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/os/Handler;

    move-result-object v9

    new-instance v10, Lcn/mhook/activity/SandboxDumpActivity$9$5;

    invoke-direct {v10, v0, v5}, Lcn/mhook/activity/SandboxDumpActivity$9$5;-><init>(Lcn/mhook/activity/SandboxDumpActivity$9;I)V

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    if-lez v5, :cond_5

    .line 640
    iget-object v9, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v10, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$pkg:Ljava/lang/String;

    iget-object v11, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$outDir:Ljava/io/File;

    invoke-static {v9, v10, v11}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mexportZip(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_5
    const/4 v9, 0x0

    :goto_2
    if-eqz v9, :cond_6

    .line 642
    iget-object v10, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v11, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$outDir:Ljava/io/File;

    invoke-static {v10, v11}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$mdeleteDumpDir(Lcn/mhook/activity/SandboxDumpActivity;Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 645
    :cond_6
    :try_start_7
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v10

    iget-object v11, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$pkg:Ljava/lang/String;

    invoke-virtual {v10, v11, v8}, Ltop/niunaijun/blackbox/BlackBoxCore;->stopPackage(Ljava/lang/String;I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 649
    :catchall_4
    :try_start_8
    iget-object v8, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    iget-object v10, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->val$pkg:Ljava/lang/String;

    invoke-static {v8, v10}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$muninstallSandboxApp(Lcn/mhook/activity/SandboxDumpActivity;Ljava/lang/String;)V

    .line 650
    iget-object v8, v0, Lcn/mhook/activity/SandboxDumpActivity$9;->this$0:Lcn/mhook/activity/SandboxDumpActivity;

    invoke-static {v8}, Lcn/mhook/activity/SandboxDumpActivity;->-$$Nest$fgethandler(Lcn/mhook/activity/SandboxDumpActivity;)Landroid/os/Handler;

    move-result-object v8

    new-instance v10, Lcn/mhook/activity/SandboxDumpActivity$9$6;

    invoke-direct {v10, v0, v9, v5}, Lcn/mhook/activity/SandboxDumpActivity$9$6;-><init>(Lcn/mhook/activity/SandboxDumpActivity$9;Ljava/lang/String;I)V

    invoke-virtual {v8, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :goto_3
    return-void

    .line 670
    :catchall_5
    :cond_7
    :goto_4
    :try_start_9
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto/16 :goto_0
.end method
