.class Lcn/mhook/fragment/page/SandboxPage$8;
.super Ljava/lang/Object;
.source "SandboxPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SandboxPage;->pollDump(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SandboxPage;

.field final synthetic val$outDir:Ljava/io/File;

.field final synthetic val$pkg:Ljava/lang/String;

.field final synthetic val$start:J


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SandboxPage;JLjava/io/File;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 554
    iput-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iput-wide p2, p0, Lcn/mhook/fragment/page/SandboxPage$8;->val$start:J

    iput-object p4, p0, Lcn/mhook/fragment/page/SandboxPage$8;->val$outDir:Ljava/io/File;

    iput-object p5, p0, Lcn/mhook/fragment/page/SandboxPage$8;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    move-object/from16 v0, p0

    .line 558
    iget-wide v1, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$start:J

    const/4 v3, -0x1

    move v5, v3

    move-wide v3, v1

    :catchall_0
    :goto_0
    const-wide/16 v6, 0x3e8

    .line 562
    :try_start_0
    iget-object v8, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v9, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$outDir:Ljava/io/File;

    invoke-static {v8, v9}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mcountDex(Lcn/mhook/fragment/page/SandboxPage;Ljava/io/File;)I

    move-result v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    const-wide/32 v9, 0x15f90

    if-eq v8, v5, :cond_0

    .line 565
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 567
    iget-object v5, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v5}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v5

    new-instance v11, Lcn/mhook/fragment/page/SandboxPage$8$1;

    invoke-direct {v11, v0, v8}, Lcn/mhook/fragment/page/SandboxPage$8$1;-><init>(Lcn/mhook/fragment/page/SandboxPage$8;I)V

    invoke-virtual {v5, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v5, v8

    goto :goto_1

    :catchall_1
    move v5, v8

    goto/16 :goto_4

    .line 575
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

    .line 580
    :try_start_3
    iget-wide v1, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$start:J

    sub-long v1, v11, v1

    sub-long v1, v9, v1

    div-long/2addr v1, v6

    long-to-int v1, v1

    .line 581
    iget-object v2, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v2

    new-instance v8, Lcn/mhook/fragment/page/SandboxPage$8$2;

    invoke-direct {v8, v0, v5, v1}, Lcn/mhook/fragment/page/SandboxPage$8$2;-><init>(Lcn/mhook/fragment/page/SandboxPage$8;II)V

    invoke-virtual {v2, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-wide v1, v11

    goto :goto_1

    :catchall_2
    move-wide v1, v11

    goto/16 :goto_4

    .line 595
    :cond_1
    :goto_1
    :try_start_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    const/4 v8, 0x0

    if-lez v5, :cond_4

    .line 597
    iget-wide v13, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$start:J

    sub-long v13, v11, v13

    const-wide/16 v15, 0x61a8

    cmp-long v13, v13, v15

    if-lez v13, :cond_4

    sub-long v13, v11, v3

    const-wide/16 v15, 0x3a98

    cmp-long v13, v13, v15

    if-lez v13, :cond_4

    .line 599
    iget-object v9, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v9}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v9

    new-instance v10, Lcn/mhook/fragment/page/SandboxPage$8$3;

    invoke-direct {v10, v0, v5}, Lcn/mhook/fragment/page/SandboxPage$8$3;-><init>(Lcn/mhook/fragment/page/SandboxPage$8;I)V

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 607
    iget-object v9, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v10, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$pkg:Ljava/lang/String;

    iget-object v11, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$outDir:Ljava/io/File;

    invoke-static {v9, v10, v11}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mexportZip(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_2

    .line 609
    iget-object v10, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v11, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$outDir:Ljava/io/File;

    invoke-static {v10, v11}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mdeleteDumpDir(Lcn/mhook/fragment/page/SandboxPage;Ljava/io/File;)V

    .line 611
    :cond_2
    iget-object v10, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v10}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetebpfMode(Lcn/mhook/fragment/page/SandboxPage;)Z

    move-result v10
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    if-nez v10, :cond_3

    .line 613
    :try_start_5
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v10

    iget-object v11, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$pkg:Ljava/lang/String;

    invoke-virtual {v10, v11, v8}, Ltop/niunaijun/blackbox/BlackBoxCore;->stopPackage(Ljava/lang/String;I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 617
    :catchall_3
    :try_start_6
    iget-object v8, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v10, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$pkg:Ljava/lang/String;

    invoke-static {v8, v10}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$muninstallSandboxApp(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 619
    :cond_3
    iget-object v8, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v8}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v8

    new-instance v10, Lcn/mhook/fragment/page/SandboxPage$8$4;

    invoke-direct {v10, v0, v9, v5}, Lcn/mhook/fragment/page/SandboxPage$8$4;-><init>(Lcn/mhook/fragment/page/SandboxPage$8;Ljava/lang/String;I)V

    invoke-virtual {v8, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3

    .line 642
    :cond_4
    iget-wide v13, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$start:J

    sub-long/2addr v11, v13

    cmp-long v9, v11, v9

    if-lez v9, :cond_7

    .line 644
    iget-object v9, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v9}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v9

    new-instance v10, Lcn/mhook/fragment/page/SandboxPage$8$5;

    invoke-direct {v10, v0, v5}, Lcn/mhook/fragment/page/SandboxPage$8$5;-><init>(Lcn/mhook/fragment/page/SandboxPage$8;I)V

    invoke-virtual {v9, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    if-lez v5, :cond_5

    .line 651
    iget-object v9, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v10, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$pkg:Ljava/lang/String;

    iget-object v11, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$outDir:Ljava/io/File;

    invoke-static {v9, v10, v11}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mexportZip(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_5
    const/4 v9, 0x0

    :goto_2
    if-eqz v9, :cond_6

    .line 653
    iget-object v10, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v11, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$outDir:Ljava/io/File;

    invoke-static {v10, v11}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mdeleteDumpDir(Lcn/mhook/fragment/page/SandboxPage;Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 656
    :cond_6
    :try_start_7
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v10

    iget-object v11, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$pkg:Ljava/lang/String;

    invoke-virtual {v10, v11, v8}, Ltop/niunaijun/blackbox/BlackBoxCore;->stopPackage(Ljava/lang/String;I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 660
    :catchall_4
    :try_start_8
    iget-object v8, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v10, v0, Lcn/mhook/fragment/page/SandboxPage$8;->val$pkg:Ljava/lang/String;

    invoke-static {v8, v10}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$muninstallSandboxApp(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 661
    iget-object v8, v0, Lcn/mhook/fragment/page/SandboxPage$8;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v8}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v8

    new-instance v10, Lcn/mhook/fragment/page/SandboxPage$8$6;

    invoke-direct {v10, v0, v9, v5}, Lcn/mhook/fragment/page/SandboxPage$8$6;-><init>(Lcn/mhook/fragment/page/SandboxPage$8;Ljava/lang/String;I)V

    invoke-virtual {v8, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    :goto_3
    return-void

    .line 681
    :catchall_5
    :cond_7
    :goto_4
    :try_start_9
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto/16 :goto_0
.end method
