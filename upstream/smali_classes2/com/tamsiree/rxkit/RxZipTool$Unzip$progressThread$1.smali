.class final Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;
.super Ljava/lang/Object;
.source "RxZipTool.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxkit/RxZipTool;->Unzip(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/os/Handler;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    bv = {
        0x1,
        0x0,
        0x3
    }
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "run"
    }
    k = 0x3
    mv = {
        0x1,
        0x1,
        0x10
    }
.end annotation


# instance fields
.field final synthetic $handler:Landroid/os/Handler;

.field final synthetic $isDeleteZipFile:Z

.field final synthetic $progressMonitor:Lnet/lingala/zip4j/progress/ProgressMonitor;

.field final synthetic $zipFile:Ljava/io/File;


# direct methods
.method constructor <init>(Landroid/os/Handler;ZLjava/io/File;Lnet/lingala/zip4j/progress/ProgressMonitor;)V
    .locals 0

    iput-object p1, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$handler:Landroid/os/Handler;

    iput-boolean p2, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$isDeleteZipFile:Z

    iput-object p3, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$zipFile:Ljava/io/File;

    iput-object p4, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$progressMonitor:Lnet/lingala/zip4j/progress/ProgressMonitor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    const/4 v0, 0x0

    .line 707
    move-object v1, v0

    check-cast v1, Landroid/os/Bundle;

    .line 708
    check-cast v0, Landroid/os/Message;

    .line 713
    :try_start_0
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$handler:Landroid/os/Handler;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 740
    iget-boolean v0, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$isDeleteZipFile:Z

    if-eqz v0, :cond_3

    .line 741
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$zipFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 716
    :try_start_1
    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1
    const-wide/16 v0, 0x3e8

    .line 718
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 719
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$progressMonitor:Lnet/lingala/zip4j/progress/ProgressMonitor;

    const-string v1, "progressMonitor"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkExpressionValueIsNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Lnet/lingala/zip4j/progress/ProgressMonitor;->getPercentDone()I

    move-result v0

    .line 720
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 721
    const-string v2, "PERCENT"

    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 722
    new-instance v2, Landroid/os/Message;

    invoke-direct {v2}, Landroid/os/Message;-><init>()V

    const/4 v3, 0x1

    .line 723
    iput v3, v2, Landroid/os/Message;->what:I

    .line 724
    invoke-virtual {v2, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 725
    iget-object v1, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$handler:Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    const/16 v1, 0x64

    if-lt v0, v1, :cond_1

    .line 730
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$handler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 740
    iget-boolean v0, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$isDeleteZipFile:Z

    if-eqz v0, :cond_3

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 732
    :try_start_2
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 733
    const-string v2, "ERROR"

    invoke-virtual {v0}, Ljava/lang/InterruptedException;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 734
    new-instance v2, Landroid/os/Message;

    invoke-direct {v2}, Landroid/os/Message;-><init>()V

    const/4 v3, 0x3

    .line 735
    iput v3, v2, Landroid/os/Message;->what:I

    .line 736
    invoke-virtual {v2, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 737
    iget-object v1, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$handler:Landroid/os/Handler;

    if-nez v1, :cond_2

    invoke-static {}, Lkotlin/jvm/internal/Intrinsics;->throwNpe()V

    :cond_2
    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 738
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 740
    iget-boolean v0, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$isDeleteZipFile:Z

    if-eqz v0, :cond_3

    .line 741
    iget-object v0, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$zipFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V

    :cond_3
    return-void

    .line 740
    :goto_1
    iget-boolean v1, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$isDeleteZipFile:Z

    if-eqz v1, :cond_4

    .line 741
    iget-object v1, p0, Lcom/tamsiree/rxkit/RxZipTool$Unzip$progressThread$1;->$zipFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->deleteOnExit()V

    :cond_4
    throw v0
.end method
