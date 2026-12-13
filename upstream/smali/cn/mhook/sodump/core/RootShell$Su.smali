.class public final Lcn/mhook/sodump/core/RootShell$Su;
.super Ljava/lang/Object;
.source "RootShell.java"

# interfaces
.implements Lcn/mhook/sodump/core/RootShell;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcn/mhook/sodump/core/RootShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Su"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public exec(Ljava/lang/String;J)Lcn/mhook/sodump/core/RootShell$Result;
    .locals 16

    move-wide/from16 v0, p2

    const/4 v2, -0x1

    const/4 v3, 0x0

    .line 37
    :try_start_0
    new-instance v4, Ljava/lang/ProcessBuilder;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/String;

    const-string/jumbo v6, "su"

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const-string v6, "-c"

    const/4 v8, 0x1

    aput-object v6, v5, v8

    const/4 v6, 0x2

    aput-object p1, v5, v6

    invoke-direct {v4, v5}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v3

    .line 38
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 39
    invoke-virtual {v3}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    const/16 v6, 0x2000

    .line 40
    new-array v6, v6, [B

    .line 41
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    const-wide/16 v10, 0x3e8

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    add-long/2addr v8, v12

    .line 43
    :cond_0
    invoke-virtual {v5, v6}, Ljava/io/InputStream;->read([B)I

    move-result v12
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v13, "UTF-8"

    if-ltz v12, :cond_2

    .line 44
    :try_start_1
    invoke-virtual {v4, v6, v7, v12}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 45
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    cmp-long v12, v14, v8

    if-lez v12, :cond_0

    .line 46
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    .line 47
    new-instance v0, Lcn/mhook/sodump/core/RootShell$Result;

    invoke-virtual {v4, v13}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcn/mhook/sodump/core/RootShell$Result;-><init>(ILjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    .line 59
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    :cond_1
    return-object v0

    .line 50
    :cond_2
    :try_start_2
    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v0, v1, v5}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 52
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    .line 53
    new-instance v0, Lcn/mhook/sodump/core/RootShell$Result;

    invoke-virtual {v4, v13}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcn/mhook/sodump/core/RootShell$Result;-><init>(ILjava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v3, :cond_3

    .line 59
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    :cond_3
    return-object v0

    .line 55
    :cond_4
    :try_start_3
    new-instance v0, Lcn/mhook/sodump/core/RootShell$Result;

    invoke-virtual {v3}, Ljava/lang/Process;->exitValue()I

    move-result v1

    invoke-virtual {v4, v13}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Lcn/mhook/sodump/core/RootShell$Result;-><init>(ILjava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v3, :cond_5

    .line 59
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    :cond_5
    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 57
    :catch_0
    :try_start_4
    new-instance v0, Lcn/mhook/sodump/core/RootShell$Result;

    const-string v1, ""

    invoke-direct {v0, v2, v1}, Lcn/mhook/sodump/core/RootShell$Result;-><init>(ILjava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v3, :cond_6

    .line 59
    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    :cond_6
    return-object v0

    :goto_0
    if-eqz v3, :cond_7

    invoke-virtual {v3}, Ljava/lang/Process;->destroy()V

    .line 60
    :cond_7
    throw v0
.end method
