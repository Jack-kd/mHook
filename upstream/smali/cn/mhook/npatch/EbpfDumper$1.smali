.class Lcn/mhook/npatch/EbpfDumper$1;
.super Ljava/lang/Object;
.source "EbpfDumper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcn/mhook/npatch/EbpfDumper;->dump(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;ILcn/mhook/npatch/EbpfDumper$Log;Lcn/mhook/npatch/EbpfDumper$Tick;)I
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$endAt:J

.field final synthetic val$stop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$tick:Lcn/mhook/npatch/EbpfDumper$Tick;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;JLcn/mhook/npatch/EbpfDumper$Tick;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 150
    iput-object p1, p0, Lcn/mhook/npatch/EbpfDumper$1;->val$stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-wide p2, p0, Lcn/mhook/npatch/EbpfDumper$1;->val$endAt:J

    iput-object p4, p0, Lcn/mhook/npatch/EbpfDumper$1;->val$tick:Lcn/mhook/npatch/EbpfDumper$Tick;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 153
    :catchall_0
    :goto_0
    iget-object v0, p0, Lcn/mhook/npatch/EbpfDumper$1;->val$stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 154
    iget-wide v0, p0, Lcn/mhook/npatch/EbpfDumper$1;->val$endAt:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    const-wide/16 v4, 0x0

    invoke-static {v4, v5, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 156
    :try_start_0
    iget-object v1, p0, Lcn/mhook/npatch/EbpfDumper$1;->val$tick:Lcn/mhook/npatch/EbpfDumper$Tick;

    invoke-interface {v1, v0}, Lcn/mhook/npatch/EbpfDumper$Tick;->onTick(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 160
    :catchall_1
    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :cond_0
    return-void
.end method
