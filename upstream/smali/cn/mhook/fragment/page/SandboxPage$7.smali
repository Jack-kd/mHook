.class Lcn/mhook/fragment/page/SandboxPage$7;
.super Ljava/lang/Object;
.source "SandboxPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SandboxPage;->startDump(Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SandboxPage;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SandboxPage;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 353
    iput-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/SandboxPage$7;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    const-string v0, "selected_"

    .line 356
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fputapkFile(Lcn/mhook/fragment/page/SandboxPage;Ljava/io/File;)V

    .line 359
    :try_start_0
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    new-instance v2, Ljava/io/File;

    iget-object v3, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SandboxPage;)Landroid/app/Activity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ".apk"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fputapkFile(Lcn/mhook/fragment/page/SandboxPage;Ljava/io/File;)V

    .line 360
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SandboxPage;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->val$uri:Landroid/net/Uri;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    .line 361
    new-instance v1, Ljava/io/FileOutputStream;

    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_d

    const/16 v2, 0x2000

    .line 363
    :try_start_1
    new-array v2, v2, [B

    .line 365
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    const/4 v5, 0x0

    if-eq v3, v4, :cond_0

    invoke-virtual {v1, v2, v5, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_a

    goto :goto_0

    .line 367
    :cond_0
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 368
    :catchall_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 370
    :catchall_1
    :try_start_4
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SandboxPage;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/mhook/xposed/dump/PackerDetector;->detect(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 373
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/analyze/StaticPackerRouter;->supported(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 374
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SandboxPage$7$1;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/SandboxPage$7$1;-><init>(Lcn/mhook/fragment/page/SandboxPage$7;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 382
    const-string v1, ""
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_d

    .line 384
    :try_start_5
    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SandboxPage;)Landroid/app/Activity;

    move-result-object v2

    .line 385
    invoke-virtual {v2}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v5}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 386
    iget-object v3, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v1, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 389
    :catchall_2
    :cond_1
    :try_start_6
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v1, "app"

    .line 391
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_d

    .line 394
    :try_start_7
    iget-object v3, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v3}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SandboxPage;)Landroid/app/Activity;

    move-result-object v3

    iget-object v6, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v6}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v6

    .line 395
    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    .line 394
    invoke-static {v3, v6, v1, v2}, Lcn/mhook/analyze/StaticPackerRouter;->buildSandboxZip(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/StringBuilder;)Ljava/io/File;

    move-result-object v1

    .line 396
    new-instance v3, Ljava/io/File;

    sget-object v6, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v6}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    const-string v7, "mhook_dump"

    invoke-direct {v3, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 398
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 399
    :cond_3
    new-instance v6, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 400
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 401
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_9

    const/high16 v8, 0x10000

    .line 403
    :try_start_8
    new-array v8, v8, [B

    .line 405
    :goto_1
    invoke-virtual {v3, v8}, Ljava/io/InputStream;->read([B)I

    move-result v9

    if-eq v9, v4, :cond_4

    invoke-virtual {v7, v8, v5, v9}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_1

    .line 407
    :cond_4
    :try_start_9
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 408
    :catchall_3
    :try_start_a
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 410
    :catchall_4
    :try_start_b
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 411
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_9

    const/4 v3, 0x1

    .line 413
    :try_start_c
    iget-object v4, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v4}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v4

    new-instance v6, Lcn/mhook/fragment/page/SandboxPage$7$2;

    invoke-direct {v6, p0, v2, v1}, Lcn/mhook/fragment/page/SandboxPage$7$2;-><init>(Lcn/mhook/fragment/page/SandboxPage$7;Ljava/lang/StringBuilder;Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    goto :goto_5

    :catchall_5
    move-exception v1

    goto :goto_2

    :catchall_6
    move-exception v1

    .line 407
    :try_start_d
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 408
    :catchall_7
    :try_start_e
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    .line 409
    :catchall_8
    :try_start_f
    throw v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    :catchall_9
    move-exception v1

    move v3, v5

    .line 425
    :goto_2
    :try_start_10
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    .line 426
    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_5
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    .line 427
    :goto_3
    iget-object v4, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v4}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v4

    new-instance v6, Lcn/mhook/fragment/page/SandboxPage$7$3;

    invoke-direct {v6, p0, v2}, Lcn/mhook/fragment/page/SandboxPage$7$3;-><init>(Lcn/mhook/fragment/page/SandboxPage$7;Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 434
    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v2, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$maskSandboxRetry(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/Throwable;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 435
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/SandboxPage$7$4;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/SandboxPage$7$4;-><init>(Lcn/mhook/fragment/page/SandboxPage$7;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_d

    .line 528
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 530
    :try_start_11
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    :goto_4
    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_e

    goto/16 :goto_7

    .line 444
    :cond_6
    :try_start_12
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SandboxPage$7$5;

    invoke-direct {v2, p0}, Lcn/mhook/fragment/page/SandboxPage$7$5;-><init>(Lcn/mhook/fragment/page/SandboxPage$7;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_d

    :goto_5
    if-eqz v3, :cond_7

    .line 528
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 530
    :try_start_13
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_e

    goto :goto_4

    .line 454
    :cond_7
    :try_start_14
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SandboxPage$7$6;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/SandboxPage$7$6;-><init>(Lcn/mhook/fragment/page/SandboxPage$7;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 467
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->get()Ltop/niunaijun/blackbox/BlackBoxCore;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1, v5}, Ltop/niunaijun/blackbox/BlackBoxCore;->installPackageAsUser(Ljava/io/File;I)Ltop/niunaijun/blackbox/entity/pm/InstallResult;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 468
    iget-boolean v1, v0, Ltop/niunaijun/blackbox/entity/pm/InstallResult;->success:Z

    if-eqz v1, :cond_a

    iget-object v1, v0, Ltop/niunaijun/blackbox/entity/pm/InstallResult;->packageName:Ljava/lang/String;

    if-nez v1, :cond_8

    goto :goto_6

    .line 483
    :cond_8
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v0, v0, Ltop/niunaijun/blackbox/entity/pm/InstallResult;->packageName:Ljava/lang/String;

    invoke-static {v1, v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fputcurrentPkg(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 484
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/SandboxPage$7$8;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/SandboxPage$7$8;-><init>(Lcn/mhook/fragment/page/SandboxPage$7;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 493
    invoke-static {}, Ltop/niunaijun/blackbox/BlackBoxCore;->getBActivityManager()Ltop/niunaijun/blackbox/fake/frameworks/BActivityManager;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetcurrentPkg(Lcn/mhook/fragment/page/SandboxPage;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetcurrentPkg(Lcn/mhook/fragment/page/SandboxPage;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2, v5}, Ltop/niunaijun/blackbox/fake/frameworks/BActivityManager;->initProcess(Ljava/lang/String;Ljava/lang/String;I)Ltop/niunaijun/blackbox/entity/AppConfig;

    move-result-object v0

    if-nez v0, :cond_9

    .line 495
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetcurrentPkg(Lcn/mhook/fragment/page/SandboxPage;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$muninstallSandboxApp(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 496
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/SandboxPage$7$9;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/SandboxPage$7$9;-><init>(Lcn/mhook/fragment/page/SandboxPage$7;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_d

    .line 528
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 530
    :try_start_15
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_e

    goto/16 :goto_4

    .line 507
    :cond_9
    :try_start_16
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/SandboxPage$7$10;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/SandboxPage$7$10;-><init>(Lcn/mhook/fragment/page/SandboxPage$7;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 514
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetcurrentPkg(Lcn/mhook/fragment/page/SandboxPage;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mpollDump(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_d

    .line 528
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 530
    :try_start_17
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_e

    goto/16 :goto_4

    .line 469
    :cond_a
    :goto_6
    const-string/jumbo v1, "\u5b89\u88c5\u5931\u8d25"

    if-eqz v0, :cond_b

    :try_start_18
    iget-object v2, v0, Ltop/niunaijun/blackbox/entity/pm/InstallResult;->msg:Ljava/lang/String;

    if-eqz v2, :cond_b

    iget-object v1, v0, Ltop/niunaijun/blackbox/entity/pm/InstallResult;->msg:Ljava/lang/String;

    :cond_b
    if-eqz v0, :cond_c

    .line 470
    iget-object v2, v0, Ltop/niunaijun/blackbox/entity/pm/InstallResult;->packageName:Ljava/lang/String;

    if-eqz v2, :cond_c

    .line 471
    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v0, v0, Ltop/niunaijun/blackbox/entity/pm/InstallResult;->packageName:Ljava/lang/String;

    invoke-static {v2, v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$muninstallSandboxApp(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 473
    :cond_c
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcn/mhook/fragment/page/SandboxPage$7$7;

    invoke-direct {v2, p0, v1}, Lcn/mhook/fragment/page/SandboxPage$7$7;-><init>(Lcn/mhook/fragment/page/SandboxPage$7;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_d

    .line 528
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 530
    :try_start_19
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_e

    goto/16 :goto_4

    :catchall_a
    move-exception v2

    .line 367
    :try_start_1a
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_b

    .line 368
    :catchall_b
    :try_start_1b
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_c

    .line 369
    :catchall_c
    :try_start_1c
    throw v2
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_d

    :catchall_d
    move-exception v0

    .line 516
    :try_start_1d
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetcurrentPkg(Lcn/mhook/fragment/page/SandboxPage;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_d

    .line 517
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetcurrentPkg(Lcn/mhook/fragment/page/SandboxPage;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$muninstallSandboxApp(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V

    .line 519
    :cond_d
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SandboxPage$7$11;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/SandboxPage$7$11;-><init>(Lcn/mhook/fragment/page/SandboxPage$7;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_f

    .line 528
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 530
    :try_start_1e
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_e

    goto/16 :goto_4

    :catchall_e
    :cond_e
    :goto_7
    return-void

    :catchall_f
    move-exception v0

    .line 528
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 530
    :try_start_1f
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$7;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgetapkFile(Lcn/mhook/fragment/page/SandboxPage;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_10

    .line 534
    :catchall_10
    :cond_f
    throw v0
.end method
