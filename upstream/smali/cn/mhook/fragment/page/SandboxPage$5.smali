.class Lcn/mhook/fragment/page/SandboxPage$5;
.super Ljava/lang/Object;
.source "SandboxPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/fragment/page/SandboxPage;->runEbpfDump(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcn/mhook/fragment/page/SandboxPage;

.field final synthetic val$pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 175
    iput-object p1, p0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iput-object p2, p0, Lcn/mhook/fragment/page/SandboxPage$5;->val$pkg:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "ebpf_dump"

    .line 179
    :try_start_0
    new-instance v3, Ljava/io/File;

    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SandboxPage;)Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getFilesDir()Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$5;->val$pkg:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 180
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0, v3}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mdeleteDumpDir(Lcn/mhook/fragment/page/SandboxPage;Ljava/io/File;)V

    .line 181
    :cond_0
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 182
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0, v3}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fputebpfDirOverride(Lcn/mhook/fragment/page/SandboxPage;Ljava/io/File;)V

    .line 183
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethost(Lcn/mhook/fragment/page/SandboxPage;)Landroid/app/Activity;

    move-result-object v1

    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$5;->val$pkg:Ljava/lang/String;

    new-instance v5, Lcn/mhook/fragment/page/SandboxPage$5$1;

    invoke-direct {v5, p0}, Lcn/mhook/fragment/page/SandboxPage$5$1;-><init>(Lcn/mhook/fragment/page/SandboxPage$5;)V

    new-instance v6, Lcn/mhook/fragment/page/SandboxPage$5$2;

    invoke-direct {v6, p0}, Lcn/mhook/fragment/page/SandboxPage$5$2;-><init>(Lcn/mhook/fragment/page/SandboxPage$5;)V

    const/16 v4, 0x5a

    invoke-static/range {v1 .. v6}, Lcn/mhook/npatch/EbpfDumper;->dump(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;ILcn/mhook/npatch/EbpfDumper$Log;Lcn/mhook/npatch/EbpfDumper$Tick;)I

    move-result v0

    if-lez v0, :cond_3

    .line 227
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SandboxPage$5$3;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/SandboxPage$5$3;-><init>(Lcn/mhook/fragment/page/SandboxPage$5;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 237
    new-instance v0, Lcn/mhook/fragment/page/SandboxPage$5$4;

    invoke-direct {v0, p0}, Lcn/mhook/fragment/page/SandboxPage$5$4;-><init>(Lcn/mhook/fragment/page/SandboxPage$5;)V

    invoke-static {v3, v0}, Lcn/mhook/npatch/DexMerger;->merge(Ljava/io/File;Lcn/mhook/npatch/DexMerger$Log;)I

    move-result v0

    if-lez v0, :cond_1

    .line 250
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$5;->val$pkg:Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mexportZip(Lcn/mhook/fragment/page/SandboxPage;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    .line 252
    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v2, v3}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$mdeleteDumpDir(Lcn/mhook/fragment/page/SandboxPage;Ljava/io/File;)V

    .line 254
    :cond_2
    iget-object v2, p0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v2}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v2

    new-instance v3, Lcn/mhook/fragment/page/SandboxPage$5$5;

    invoke-direct {v3, p0, v0, v1}, Lcn/mhook/fragment/page/SandboxPage$5$5;-><init>(Lcn/mhook/fragment/page/SandboxPage$5;ILjava/lang/String;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 272
    :cond_3
    iget-object v0, p0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v0}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcn/mhook/fragment/page/SandboxPage$5$6;

    invoke-direct {v1, p0}, Lcn/mhook/fragment/page/SandboxPage$5$6;-><init>(Lcn/mhook/fragment/page/SandboxPage$5;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 281
    iget-object v1, p0, Lcn/mhook/fragment/page/SandboxPage$5;->this$0:Lcn/mhook/fragment/page/SandboxPage;

    invoke-static {v1}, Lcn/mhook/fragment/page/SandboxPage;->-$$Nest$fgethandler(Lcn/mhook/fragment/page/SandboxPage;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcn/mhook/fragment/page/SandboxPage$5$7;

    invoke-direct {v2, p0, v0}, Lcn/mhook/fragment/page/SandboxPage$5$7;-><init>(Lcn/mhook/fragment/page/SandboxPage$5;Ljava/lang/Throwable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
