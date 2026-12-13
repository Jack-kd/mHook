.class public final Lcn/mhook/npatch/EbpfDumper;
.super Ljava/lang/Object;
.source "EbpfDumper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/npatch/EbpfDumper$Log;,
        Lcn/mhook/npatch/EbpfDumper$Tick;
    }
.end annotation


# static fields
.field private static final REMOTE:Ljava/lang/String; = "/data/local/tmp/eBPFDexDumper"

.field private static final REMOTE_OUT:Ljava/lang/String; = "/data/local/tmp/ebpf_out"

.field private static final SD_OUT:Ljava/lang/String; = "/sdcard/Download/mhook_ebpf"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static copyDex(Ljava/io/File;Ljava/io/File;)I
    .locals 6

    if-nez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    .line 217
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    :goto_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    .line 220
    :cond_1
    array-length v1, p0

    move v2, v0

    :goto_1
    if-ge v0, v1, :cond_4

    aget-object v3, p0, v0

    .line 221
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    const-string v5, ".dex"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_2

    .line 222
    :cond_2
    new-instance v4, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3, v4}, Lcn/mhook/npatch/EbpfDumper;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_3

    add-int/lit8 v2, v2, 0x1

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    return v2
.end method

.method private static copyFile(Ljava/io/File;Ljava/io/File;)Z
    .locals 3

    const/4 v0, 0x0

    .line 205
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 206
    :try_start_1
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 p1, 0x10000

    .line 207
    :try_start_2
    new-array p1, p1, [B

    .line 209
    :goto_0
    invoke-virtual {v1, p1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {p0, p1, v0, v2}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 211
    :cond_0
    :try_start_3
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const/4 p0, 0x1

    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    return p0

    :catchall_0
    move-exception p1

    .line 205
    :try_start_5
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :try_start_6
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    return v0
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    .line 229
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 230
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 231
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcn/mhook/npatch/EbpfDumper;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 233
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void
.end method

.method public static deploy(Landroid/content/Context;Lcn/mhook/npatch/EbpfDumper$Log;)Z
    .locals 7

    .line 95
    invoke-static {p0, p1}, Lcn/mhook/npatch/EbpfDumper;->localBinary(Landroid/content/Context;Lcn/mhook/npatch/EbpfDumper$Log;)Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 97
    :cond_0
    invoke-static {}, Lcn/mhook/npatch/EbpfDumper;->hasRoot()Z

    move-result v1

    if-nez v1, :cond_1

    .line 98
    const-string/jumbo p0, "\u9700\u8981 root \u6743\u9650"

    invoke-static {p1, p0}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    return v0

    .line 101
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cp \""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\" /data/local/tmp/eBPFDexDumper && chmod 755 /data/local/tmp/eBPFDexDumper && chcon u:object_r:shell_exec:s0 /data/local/tmp/eBPFDexDumper 2>/dev/null; true"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 103
    const-string/jumbo v1, "test -x /data/local/tmp/eBPFDexDumper && echo MHOOK_OK || echo MHOOK_NO"

    invoke-static {v1}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 104
    const-string v4, "MHOOK_OK"

    if-eqz v3, :cond_2

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    .line 106
    :cond_2
    const-string/jumbo v5, "\u76f4\u63a5\u90e8\u7f72\u5931\u8d25\uff0c\u5c1d\u8bd5\u7ecf sdcard \u4e2d\u8f6c..."

    invoke-static {p1, v5}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    .line 107
    new-instance v5, Ljava/io/File;

    const-string v6, "/sdcard/Download/.mhook_ebpf_bin"

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 108
    invoke-static {p0, v5}, Lcn/mhook/npatch/EbpfDumper;->copyFile(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 109
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\" /data/local/tmp/eBPFDexDumper && chmod 755 /data/local/tmp/eBPFDexDumper"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 111
    :try_start_0
    invoke-virtual {v5}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    :catchall_0
    invoke-static {v1}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_3
    if-eqz v3, :cond_4

    .line 117
    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    const/4 v0, 0x1

    :cond_4
    if-eqz v0, :cond_5

    .line 118
    const-string p0, "eBPF \u5de5\u5177\u5df2\u5c31\u7eea\uff1a/data/local/tmp/eBPFDexDumper"

    goto :goto_0

    :cond_5
    const-string p0, "eBPF \u5de5\u5177\u90e8\u7f72\u5931\u8d25"

    :goto_0
    invoke-static {p1, p0}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    return v0
.end method

.method public static dump(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;ILcn/mhook/npatch/EbpfDumper$Log;)I
    .locals 6

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    .line 123
    invoke-static/range {v0 .. v5}, Lcn/mhook/npatch/EbpfDumper;->dump(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;ILcn/mhook/npatch/EbpfDumper$Log;Lcn/mhook/npatch/EbpfDumper$Tick;)I

    move-result p0

    return p0
.end method

.method public static dump(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;ILcn/mhook/npatch/EbpfDumper$Log;Lcn/mhook/npatch/EbpfDumper$Tick;)I
    .locals 7

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    .line 132
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 136
    :cond_0
    invoke-static {p0, p4}, Lcn/mhook/npatch/EbpfDumper;->deploy(Landroid/content/Context;Lcn/mhook/npatch/EbpfDumper$Log;)Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    .line 138
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u524d\u53f0\u542f\u52a8\u5e94\u7528\uff1a"

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p4, p0}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    .line 139
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "monkey -p "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " -c android.intent.category.LAUNCHER 1"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    const-wide/16 v1, 0xbb8

    .line 141
    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    :catchall_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "eBPF \u63a2\u9488\u6302\u8f7d\u4e2d\uff0c\u6293\u53d6 "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string/jumbo v1, "s\uff08\u8bf7\u4fdd\u6301\u5e94\u7528\u5728\u524d\u53f0\uff0c\u591a\u5207\u6362\u9875\u9762\uff09..."

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p4, p0}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    .line 146
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    int-to-long v3, p3

    const-wide/16 v5, 0x3e8

    mul-long/2addr v3, v5

    add-long/2addr v1, v3

    .line 147
    new-instance p0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    const/4 v3, 0x1

    if-eqz p5, :cond_2

    .line 150
    new-instance v4, Ljava/lang/Thread;

    new-instance v5, Lcn/mhook/npatch/EbpfDumper$1;

    invoke-direct {v5, p0, v1, v2, p5}, Lcn/mhook/npatch/EbpfDumper$1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;JLcn/mhook/npatch/EbpfDumper$Tick;)V

    invoke-direct {v4, v5}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 166
    invoke-virtual {v4, v3}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 167
    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    .line 169
    :cond_2
    new-instance p5, Ljava/lang/StringBuilder;

    const-string v1, "rm -rf /data/local/tmp/ebpf_out; timeout "

    invoke-direct {p5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p5, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p5, " /data/local/tmp/eBPFDexDumper dump -n "

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p5, " -o /data/local/tmp/ebpf_out --auto-fix"

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 171
    invoke-static {p3}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 172
    invoke-virtual {p0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 173
    const-string/jumbo p0, "\u6293\u53d6\u7ed3\u675f\uff0c\u6b63\u5728\u56de\u586b/\u4fee\u590d dex..."

    invoke-static {p4, p0}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    if-eqz p3, :cond_4

    .line 174
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    .line 175
    const-string p0, "\n"

    invoke-virtual {p3, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 176
    array-length p3, p0

    add-int/lit8 p3, p3, -0xc

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 177
    :goto_0
    array-length p5, p0

    if-ge p3, p5, :cond_4

    .line 178
    aget-object p5, p0, p3

    invoke-virtual {p5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p5

    .line 179
    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p5

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-static {p4, p5}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    :cond_3
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 184
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "rm -rf /sdcard/Download/mhook_ebpf/"

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "; mkdir -p /sdcard/Download/mhook_ebpf/"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "; cp -f /data/local/tmp/ebpf_out/"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "/repair/*.dex /sdcard/Download/mhook_ebpf/"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "/ 2>/dev/null; cp -f /data/local/tmp/ebpf_out/"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "/*.dex /sdcard/Download/mhook_ebpf/"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "/ 2>/dev/null; ls /sdcard/Download/mhook_ebpf/"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, " 2>/dev/null | wc -l"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 188
    invoke-static {p0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 190
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p3

    if-eqz p3, :cond_5

    invoke-static {p2}, Lcn/mhook/npatch/EbpfDumper;->deleteRecursive(Ljava/io/File;)V

    .line 191
    :cond_5
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    .line 192
    new-instance p3, Ljava/io/File;

    const-string p5, "/sdcard/Download/mhook_ebpf"

    invoke-direct {p3, p5, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p3, p2}, Lcn/mhook/npatch/EbpfDumper;->copyDex(Ljava/io/File;Ljava/io/File;)I

    move-result p2

    if-lez p2, :cond_6

    .line 195
    const-string p3, "rm -rf /sdcard/Download/mhook_ebpf /data/local/tmp/ebpf_out 2>/dev/null; true"

    invoke-static {p3}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 198
    :cond_6
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p5, "am force-stop "

    invoke-direct {p3, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " 2>/dev/null; true"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    .line 199
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "eBPF \u8131\u58f3\u7ed3\u675f\uff1a\u62f7\u56de "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " \u4e2a dex"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz p0, :cond_7

    .line 200
    new-instance p3, Ljava/lang/StringBuilder;

    const-string/jumbo p5, "\uff08\u8bbe\u5907\u7aef "

    invoke-direct {p3, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, " \u4e2a\u6587\u4ef6\uff09"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_7
    const-string p0, ""

    :goto_1
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 199
    invoke-static {p4, p0}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    return p2

    .line 133
    :cond_8
    :goto_2
    const-string/jumbo p0, "\u672a\u77e5\u5305\u540d\uff0c\u65e0\u6cd5 eBPF \u8131\u58f3"

    invoke-static {p4, p0}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    return v0
.end method

.method public static hasRoot()Z
    .locals 2

    .line 51
    const-string v0, "id"

    invoke-static {v0}, Lcn/mhook/msu/su;->getOutput(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 52
    const-string/jumbo v1, "uid=0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static isSupported()Z
    .locals 6

    .line 43
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 44
    :cond_0
    sget-object v0, Landroid/os/Build;->SUPPORTED_ABIS:[Ljava/lang/String;

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    .line 45
    const-string v5, "arm64-v8a"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private static localBinary(Landroid/content/Context;Lcn/mhook/npatch/EbpfDumper$Log;)Ljava/io/File;
    .locals 7

    .line 61
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "ebpf"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 62
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    .line 63
    new-instance p0, Ljava/lang/StringBuilder;

    const-string/jumbo v1, "\u65e0\u6cd5\u521b\u5efa\u76ee\u5f55 "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    return-object v2

    .line 66
    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v3, "eBPFDexDumper"

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 67
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x186a0

    cmp-long v3, v3, v5

    if-lez v3, :cond_1

    goto :goto_1

    .line 70
    :cond_1
    new-instance v3, Ljava/io/File;

    const-string v4, "eBPFDexDumper.tmp"

    invoke-direct {v3, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 71
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "ebpf/eBPFDexDumper"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 72
    :try_start_1
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/high16 v4, 0x10000

    .line 73
    :try_start_2
    new-array v4, v4, [B

    .line 75
    :goto_0
    invoke-virtual {p0, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_2

    const/4 v6, 0x0

    invoke-virtual {v0, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 76
    :cond_2
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz p0, :cond_3

    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 84
    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 85
    :cond_4
    invoke-virtual {v3, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_5

    .line 86
    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    .line 87
    const-string/jumbo p0, "\u91cd\u547d\u540d eBPF \u5de5\u5177\u5931\u8d25"

    invoke-static {p1, p0}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    return-object v2

    :cond_5
    :goto_1
    return-object v1

    :catchall_0
    move-exception v1

    .line 71
    :try_start_5
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    if-eqz p0, :cond_6

    :try_start_7
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    :try_start_8
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_3
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception p0

    .line 77
    invoke-static {p0}, Lcn/mhook/npatch/Err;->log(Ljava/lang/Throwable;)V

    const-string/jumbo p0, "\u90e8\u7f72\u5931\u8d25\uff0c\u4efb\u52a1\u5df2\u4e2d\u6b62"

    invoke-static {p1, p0}, Lcn/mhook/npatch/EbpfDumper;->say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V

    .line 79
    :try_start_9
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :catchall_5
    return-object v2
.end method

.method private static say(Lcn/mhook/npatch/EbpfDumper$Log;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 56
    invoke-interface {p0, p1}, Lcn/mhook/npatch/EbpfDumper$Log;->log(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
