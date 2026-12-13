.class public final Lcn/mhook/sodump/core/PersistentSu;
.super Ljava/lang/Object;
.source "PersistentSu.java"

# interfaces
.implements Lcn/mhook/sodump/core/RootShell;


# instance fields
.field private volatile dead:Z

.field private process:Ljava/lang/Process;

.field private seq:I

.field private stdin:Ljava/io/OutputStream;

.field private stdout:Ljava/io/InputStream;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private destroy()V
    .locals 1

    .line 118
    :try_start_0
    iget-object v0, p0, Lcn/mhook/sodump/core/PersistentSu;->stdin:Ljava/io/OutputStream;

    if-eqz v0, :cond_0

    .line 119
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    :catchall_0
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcn/mhook/sodump/core/PersistentSu;->process:Ljava/lang/Process;

    if-eqz v0, :cond_1

    .line 125
    invoke-virtual {v0}, Ljava/lang/Process;->destroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_1
    const/4 v0, 0x0

    .line 129
    iput-object v0, p0, Lcn/mhook/sodump/core/PersistentSu;->process:Ljava/lang/Process;

    .line 130
    iput-object v0, p0, Lcn/mhook/sodump/core/PersistentSu;->stdin:Ljava/io/OutputStream;

    .line 131
    iput-object v0, p0, Lcn/mhook/sodump/core/PersistentSu;->stdout:Ljava/io/InputStream;

    return-void
.end method

.method private ensureStarted()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lcn/mhook/sodump/core/PersistentSu;->process:Ljava/lang/Process;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 106
    :cond_0
    new-instance v0, Ljava/lang/ProcessBuilder;

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string/jumbo v4, "su"

    aput-object v4, v2, v3

    invoke-direct {v0, v2}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/sodump/core/PersistentSu;->process:Ljava/lang/Process;

    .line 107
    invoke-virtual {v0}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/sodump/core/PersistentSu;->stdin:Ljava/io/OutputStream;

    .line 108
    iget-object v0, p0, Lcn/mhook/sodump/core/PersistentSu;->process:Ljava/lang/Process;

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    iput-object v0, p0, Lcn/mhook/sodump/core/PersistentSu;->stdout:Ljava/io/InputStream;

    return-void
.end method

.method private static lastText(Ljava/io/ByteArrayOutputStream;I)Ljava/lang/String;
    .locals 1

    .line 81
    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toString()Ljava/lang/String;

    move-result-object p0

    .line 82
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, p1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static parseCode(Ljava/lang/String;)I
    .locals 4

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 87
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 88
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_0

    const/16 v3, 0x39

    if-gt v2, v3, :cond_0

    .line 90
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 91
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_1

    goto :goto_2

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    const/4 p0, -0x1

    .line 96
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_3

    return p0

    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return p0
.end method


# virtual methods
.method public available()Z
    .locals 3

    .line 28
    const-string v0, "id"

    const-wide/16 v1, 0x1388

    invoke-virtual {p0, v0, v1, v2}, Lcn/mhook/sodump/core/PersistentSu;->exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;

    move-result-object v0

    .line 29
    invoke-virtual {v0}, Lcn/mhook/sodump/core/RootShell$Result;->ok()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, v0, Lcn/mhook/sodump/core/RootShell$Result;->out:Ljava/lang/String;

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

.method public declared-synchronized close()V
    .locals 1

    monitor-enter p0

    .line 112
    :try_start_0
    invoke-direct {p0}, Lcn/mhook/sodump/core/PersistentSu;->destroy()V

    const/4 v0, 0x1

    .line 113
    iput-boolean v0, p0, Lcn/mhook/sodump/core/PersistentSu;->dead:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;
    .locals 9

    const-string v0, "echo "

    const-string v1, "("

    const-string v2, "__SODUMP_"

    monitor-enter p0

    .line 34
    :try_start_0
    iget-boolean v3, p0, Lcn/mhook/sodump/core/PersistentSu;->dead:Z

    const/4 v4, -0x1

    if-eqz v3, :cond_0

    .line 35
    new-instance p1, Lcn/mhook/sodump/core/RootShell$Result;

    const-string p2, ""

    invoke-direct {p1, v4, p2}, Lcn/mhook/sodump/core/RootShell$Result;-><init>(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit p0

    return-object p1

    .line 38
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcn/mhook/sodump/core/PersistentSu;->ensureStarted()V

    .line 39
    iget-object v3, p0, Lcn/mhook/sodump/core/PersistentSu;->process:Ljava/lang/Process;

    if-nez v3, :cond_1

    .line 40
    new-instance p1, Lcn/mhook/sodump/core/RootShell$Result;

    const-string p2, ""

    invoke-direct {p1, v4, p2}, Lcn/mhook/sodump/core/RootShell$Result;-><init>(ILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 42
    :cond_1
    :try_start_2
    iget v3, p0, Lcn/mhook/sodump/core/PersistentSu;->seq:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcn/mhook/sodump/core/PersistentSu;->seq:I

    .line 43
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "__"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 44
    iget-object v3, p0, Lcn/mhook/sodump/core/PersistentSu;->stdin:Ljava/io/OutputStream;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ") 2>&1\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/io/OutputStream;->write([B)V

    .line 45
    iget-object p1, p0, Lcn/mhook/sodump/core/PersistentSu;->stdin:Ljava/io/OutputStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "$?\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 46
    iget-object p1, p0, Lcn/mhook/sodump/core/PersistentSu;->stdin:Ljava/io/OutputStream;

    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 48
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v0, 0x2000

    .line 49
    new-array v0, v0, [B

    .line 50
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/16 v7, 0x7d0

    invoke-static {v7, v8, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    add-long/2addr v5, p2

    .line 53
    :cond_2
    iget-object p2, p0, Lcn/mhook/sodump/core/PersistentSu;->stdout:Ljava/io/InputStream;

    invoke-virtual {p2, v0}, Ljava/io/InputStream;->read([B)I

    move-result p2

    if-gtz p2, :cond_3

    .line 72
    invoke-direct {p0}, Lcn/mhook/sodump/core/PersistentSu;->destroy()V

    .line 73
    new-instance p2, Lcn/mhook/sodump/core/RootShell$Result;

    const-string p3, "UTF-8"

    invoke-virtual {p1, p3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, v4, p1}, Lcn/mhook/sodump/core/RootShell$Result;-><init>(ILjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object p2

    :cond_3
    const/4 p3, 0x0

    .line 57
    :try_start_3
    invoke-virtual {p1, v0, p3, p2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    const/16 p2, 0x40

    .line 58
    invoke-static {p1, p2}, Lcn/mhook/sodump/core/PersistentSu;->lastText(Ljava/io/ByteArrayOutputStream;I)Ljava/lang/String;

    move-result-object p2

    .line 59
    invoke-virtual {p2, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    if-ltz p2, :cond_5

    .line 61
    const-string p2, "UTF-8"

    invoke-virtual {p1, p2}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 62
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    if-lez p2, :cond_4

    .line 63
    invoke-virtual {p1, p3, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_4
    const-string p3, ""

    .line 64
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcn/mhook/sodump/core/PersistentSu;->parseCode(Ljava/lang/String;)I

    move-result p1

    .line 65
    new-instance p2, Lcn/mhook/sodump/core/RootShell$Result;

    invoke-direct {p2, p1, p3}, Lcn/mhook/sodump/core/RootShell$Result;-><init>(ILjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-object p2

    .line 67
    :cond_5
    :try_start_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    cmp-long p2, p2, v5

    if-lez p2, :cond_2

    .line 68
    invoke-direct {p0}, Lcn/mhook/sodump/core/PersistentSu;->destroy()V

    .line 69
    new-instance p2, Lcn/mhook/sodump/core/RootShell$Result;

    const-string p3, "UTF-8"

    invoke-virtual {p1, p3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, v4, p1}, Lcn/mhook/sodump/core/RootShell$Result;-><init>(ILjava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-object p2

    .line 75
    :catchall_0
    :try_start_5
    invoke-direct {p0}, Lcn/mhook/sodump/core/PersistentSu;->destroy()V

    .line 76
    new-instance p1, Lcn/mhook/sodump/core/RootShell$Result;

    const-string p2, ""

    invoke-direct {p1, v4, p2}, Lcn/mhook/sodump/core/RootShell$Result;-><init>(ILjava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    monitor-exit p0

    return-object p1

    :catchall_1
    move-exception p1

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw p1
.end method
