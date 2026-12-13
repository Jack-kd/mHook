.class public final Lcn/mhook/sodump/core/ProcessMemory;
.super Ljava/lang/Object;
.source "ProcessMemory.java"

# interfaces
.implements Lcn/mhook/sodump/core/ElfImage$MemoryReader;


# static fields
.field private static final MAX_READ:I = 0x400000

.field private static final PAGE:I = 0x1000


# instance fields
.field private final pid:I

.field private sequence:I

.field private final shell:Lcn/mhook/sodump/core/RootShell;

.field private final tempDir:Ljava/io/File;


# direct methods
.method public constructor <init>(ILjava/io/File;Lcn/mhook/sodump/core/RootShell;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcn/mhook/sodump/core/ProcessMemory;->pid:I

    .line 23
    iput-object p2, p0, Lcn/mhook/sodump/core/ProcessMemory;->tempDir:Ljava/io/File;

    if-nez p3, :cond_0

    .line 24
    new-instance p3, Lcn/mhook/sodump/core/RootShell$Su;

    invoke-direct {p3}, Lcn/mhook/sodump/core/RootShell$Su;-><init>()V

    :cond_0
    iput-object p3, p0, Lcn/mhook/sodump/core/ProcessMemory;->shell:Lcn/mhook/sodump/core/RootShell;

    return-void
.end method

.method private static quote(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 74
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "\'\\\'\'"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public read(J[BII)I
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p3

    move/from16 v2, p5

    const-string v3, "dd if=/proc/"

    const-wide/16 v4, 0x0

    cmp-long v6, p1, v4

    const/4 v7, 0x0

    if-ltz v6, :cond_8

    if-ltz p4, :cond_8

    if-lez v2, :cond_8

    add-int v6, p4, v2

    .line 29
    array-length v8, v0

    if-gt v6, v8, :cond_8

    int-to-long v8, v2

    const-wide v10, 0x7fffffffffffffffL

    sub-long/2addr v10, v8

    cmp-long v6, p1, v10

    if-gtz v6, :cond_8

    const/high16 v6, 0x400000

    if-le v2, v6, :cond_0

    goto/16 :goto_5

    :cond_0
    const-wide/16 v10, -0x1000

    and-long v12, p1, v10

    add-long v8, p1, v8

    const-wide/16 v14, 0xfff

    add-long/2addr v8, v14

    and-long/2addr v8, v10

    sub-long/2addr v8, v12

    const-wide/16 v10, 0x1000

    .line 37
    div-long/2addr v8, v10

    cmp-long v6, v8, v4

    if-lez v6, :cond_8

    const-wide/16 v14, 0x402

    cmp-long v6, v8, v14

    if-lez v6, :cond_1

    goto/16 :goto_5

    .line 40
    :cond_1
    new-instance v6, Ljava/io/File;

    iget-object v14, v1, Lcn/mhook/sodump/core/ProcessMemory;->tempDir:Ljava/io/File;

    new-instance v15, Ljava/lang/StringBuilder;

    move-wide/from16 v16, v4

    const-string v4, "read_"

    invoke-direct {v15, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v1, Lcn/mhook/sodump/core/ProcessMemory;->pid:I

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v1, Lcn/mhook/sodump/core/ProcessMemory;->sequence:I

    add-int/lit8 v15, v5, 0x1

    iput v15, v1, Lcn/mhook/sodump/core/ProcessMemory;->sequence:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ".bin"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v6, v14, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 42
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v1, Lcn/mhook/sodump/core/ProcessMemory;->pid:I

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/mem of="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcn/mhook/sodump/core/ProcessMemory;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " bs=4096 skip="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    div-long v4, v12, v10

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " count="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " 2>/dev/null"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 44
    iget-object v4, v1, Lcn/mhook/sodump/core/ProcessMemory;->shell:Lcn/mhook/sodump/core/RootShell;

    const-wide/16 v8, 0x7530

    invoke-interface {v4, v3, v8, v9}, Lcn/mhook/sodump/core/RootShell;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;

    .line 45
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v3, :cond_2

    .line 69
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    return v7

    :cond_2
    sub-long v3, p1, v12

    .line 48
    :try_start_1
    new-instance v5, Ljava/io/FileInputStream;

    invoke-direct {v5, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-wide/from16 v8, v16

    :goto_0
    cmp-long v10, v8, v3

    if-gez v10, :cond_4

    sub-long v11, v3, v8

    .line 52
    :try_start_2
    invoke-virtual {v5, v11, v12}, Ljava/io/FileInputStream;->skip(J)J

    move-result-wide v11
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    cmp-long v13, v11, v16

    if-gtz v13, :cond_3

    goto :goto_1

    :cond_3
    add-long/2addr v8, v11

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_4
    :goto_1
    if-eqz v10, :cond_5

    .line 66
    :try_start_3
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 69
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    return v7

    :cond_5
    :goto_2
    if-ge v7, v2, :cond_7

    add-int v3, p4, v7

    sub-int v4, v2, v7

    .line 60
    :try_start_4
    invoke-virtual {v5, v0, v3, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-gez v3, :cond_6

    goto :goto_4

    :cond_6
    add-int/2addr v7, v3

    goto :goto_2

    .line 66
    :goto_3
    :try_start_5
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V

    .line 67
    throw v0

    .line 66
    :cond_7
    :goto_4
    invoke-virtual {v5}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 69
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    return v7

    :catchall_1
    move-exception v0

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 70
    throw v0

    :cond_8
    :goto_5
    return v7
.end method
