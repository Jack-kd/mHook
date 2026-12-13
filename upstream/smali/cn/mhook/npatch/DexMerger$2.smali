.class Lcn/mhook/npatch/DexMerger$2;
.super Ljava/lang/Object;
.source "DexMerger.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/npatch/DexMerger;->merge(Ljava/io/File;Lcn/mhook/npatch/DexMerger$Log;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$done:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$fs:Ljava/util/List;

.field final synthetic val$log:Lcn/mhook/npatch/DexMerger$Log;

.field final synthetic val$phase:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic val$scanned:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic val$t0:J

.field final synthetic val$volCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic val$writtenClasses:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;JLjava/util/concurrent/atomic/AtomicInteger;Lcn/mhook/npatch/DexMerger$Log;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/List;Ljava/util/concurrent/atomic/AtomicInteger;Ljava/util/concurrent/atomic/AtomicInteger;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lcn/mhook/npatch/DexMerger$2;->val$done:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-wide p2, p0, Lcn/mhook/npatch/DexMerger$2;->val$t0:J

    iput-object p4, p0, Lcn/mhook/npatch/DexMerger$2;->val$phase:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p5, p0, Lcn/mhook/npatch/DexMerger$2;->val$log:Lcn/mhook/npatch/DexMerger$Log;

    iput-object p6, p0, Lcn/mhook/npatch/DexMerger$2;->val$scanned:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p7, p0, Lcn/mhook/npatch/DexMerger$2;->val$fs:Ljava/util/List;

    iput-object p8, p0, Lcn/mhook/npatch/DexMerger$2;->val$writtenClasses:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p9, p0, Lcn/mhook/npatch/DexMerger$2;->val$volCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 70
    :goto_0
    iget-object v0, p0, Lcn/mhook/npatch/DexMerger$2;->val$done:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_2

    const-wide/16 v0, 0x1388

    .line 72
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    iget-object v0, p0, Lcn/mhook/npatch/DexMerger$2;->val$done:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 77
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcn/mhook/npatch/DexMerger$2;->val$t0:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    .line 78
    iget-object v2, p0, Lcn/mhook/npatch/DexMerger$2;->val$phase:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    const-string v3, " \u5377\uff09"

    const-string/jumbo v4, "\u5408\u5e76\u8fdb\u884c\u4e2d\uff1a\u5df2 "

    if-nez v2, :cond_1

    .line 79
    iget-object v2, p0, Lcn/mhook/npatch/DexMerger$2;->val$log:Lcn/mhook/npatch/DexMerger$Log;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "s\uff08\u626b\u63cf dex "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/npatch/DexMerger$2;->val$scanned:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/npatch/DexMerger$2;->val$fs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "\uff0c\u5df2\u5199\u5165 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/npatch/DexMerger$2;->val$writtenClasses:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 80
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u4e2a\u7c7b\uff0c\u5df2\u5206 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/npatch/DexMerger$2;->val$volCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 79
    invoke-static {v2, v0}, Lcn/mhook/npatch/DexMerger;->-$$Nest$smsay(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 82
    :cond_1
    iget-object v2, p0, Lcn/mhook/npatch/DexMerger$2;->val$log:Lcn/mhook/npatch/DexMerger$Log;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "s\uff08\u6b63\u5728\u66ff\u6362\u5e76\u843d\u76d8 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcn/mhook/npatch/DexMerger$2;->val$volCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcn/mhook/npatch/DexMerger;->-$$Nest$smsay(Lcn/mhook/npatch/DexMerger$Log;Ljava/lang/String;)V

    goto/16 :goto_0

    :catchall_0
    :cond_2
    :goto_1
    return-void
.end method
