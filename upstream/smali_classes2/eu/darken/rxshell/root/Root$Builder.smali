.class public Leu/darken/rxshell/root/Root$Builder;
.super Ljava/lang/Object;
.source "Root.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/root/Root;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "RXS:Root:Root"


# instance fields
.field private shellBuilder:Leu/darken/rxshell/cmd/RxCmdShell$Builder;

.field private suBinary:Leu/darken/rxshell/root/SuBinary;

.field private timeout:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x4e20

    .line 67
    iput-wide v0, p0, Leu/darken/rxshell/root/Root$Builder;->timeout:J

    return-void
.end method


# virtual methods
.method public build()Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/root/Root;",
            ">;"
        }
    .end annotation

    .line 102
    new-instance v0, Leu/darken/rxshell/root/Root$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Leu/darken/rxshell/root/Root$Builder$$ExternalSyntheticLambda0;-><init>(Leu/darken/rxshell/root/Root$Builder;)V

    invoke-static {v0}, Lio/reactivex/Single;->create(Lio/reactivex/SingleOnSubscribe;)Lio/reactivex/Single;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$build$0$eu-darken-rxshell-root-Root$Builder(Lio/reactivex/SingleEmitter;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 103
    const-string v0, "RXS:Root:Root"

    iget-object v1, p0, Leu/darken/rxshell/root/Root$Builder;->shellBuilder:Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    if-nez v1, :cond_0

    .line 104
    new-instance v1, Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    invoke-direct {v1}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;-><init>()V

    :cond_0
    const/4 v2, 0x1

    .line 105
    invoke-virtual {v1, v2}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->root(Z)Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 111
    :try_start_0
    invoke-virtual {v1}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->build()Leu/darken/rxshell/cmd/RxCmdShell;

    move-result-object v5

    invoke-virtual {v5}, Leu/darken/rxshell/cmd/RxCmdShell;->open()Lio/reactivex/Single;

    move-result-object v5

    iget-wide v6, p0, Leu/darken/rxshell/root/Root$Builder;->timeout:J

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v5, v6, v7, v8}, Lio/reactivex/Single;->timeout(JLjava/util/concurrent/TimeUnit;)Lio/reactivex/Single;

    move-result-object v5

    invoke-virtual {v5}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Leu/darken/rxshell/cmd/RxCmdShell$Session;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 121
    :try_start_1
    new-array v4, v2, [Ljava/lang/String;

    const-string v6, "id"

    aput-object v6, v4, v3

    invoke-static {v4}, Leu/darken/rxshell/cmd/Cmd;->builder([Ljava/lang/String;)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v4

    iget-wide v6, p0, Leu/darken/rxshell/root/Root$Builder;->timeout:J

    invoke-virtual {v4, v6, v7}, Leu/darken/rxshell/cmd/Cmd$Builder;->timeout(J)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v4

    invoke-virtual {v4, v5}, Leu/darken/rxshell/cmd/Cmd$Builder;->execute(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 123
    invoke-static {v5}, Leu/darken/rxshell/extra/RxCmdShellHelper;->blockingClose(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Ljava/lang/Integer;

    .line 126
    iget-object v5, p0, Leu/darken/rxshell/root/Root$Builder;->suBinary:Leu/darken/rxshell/root/SuBinary;

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Leu/darken/rxshell/root/SuBinary;->getType()Leu/darken/rxshell/root/SuBinary$Type;

    move-result-object v5

    sget-object v6, Leu/darken/rxshell/root/SuBinary$Type;->KINGOUSER:Leu/darken/rxshell/root/SuBinary$Type;

    if-ne v5, v6, :cond_1

    invoke-virtual {v4}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v5

    const/16 v6, 0xff

    if-ne v5, v6, :cond_1

    move v5, v2

    goto :goto_0

    :cond_1
    move v5, v3

    :goto_0
    if-eqz v5, :cond_2

    .line 128
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v6

    const-string v7, "KingoRoot workaround! Ignoring exitcode 255."

    new-array v8, v3, [Ljava/lang/Object;

    invoke-virtual {v6, v7, v8}, Ltimber/log/Timber$Tree;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 130
    :cond_2
    sget-object v6, Leu/darken/rxshell/root/Root$State;->UNAVAILABLE:Leu/darken/rxshell/root/Root$State;

    .line 131
    invoke-virtual {v4}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v7

    if-eqz v7, :cond_6

    if-eqz v5, :cond_3

    goto :goto_2

    .line 139
    :cond_3
    invoke-virtual {v4}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v5

    if-eq v5, v2, :cond_4

    invoke-virtual {v4}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v5

    const/4 v7, -0x3

    if-eq v5, v7, :cond_4

    invoke-virtual {v4}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v4

    const/4 v5, -0x2

    if-ne v4, v5, :cond_8

    .line 141
    :cond_4
    new-array v2, v2, [Ljava/lang/String;

    const-string v4, "echo test > /cache/root_test.tmp"

    aput-object v4, v2, v3

    invoke-static {v2}, Leu/darken/rxshell/cmd/Cmd;->builder([Ljava/lang/String;)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v2

    iget-wide v4, p0, Leu/darken/rxshell/root/Root$Builder;->timeout:J

    invoke-virtual {v2, v4, v5}, Leu/darken/rxshell/cmd/Cmd$Builder;->timeout(J)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v2

    invoke-virtual {v1}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->build()Leu/darken/rxshell/cmd/RxCmdShell;

    move-result-object v1

    invoke-virtual {v2, v1}, Leu/darken/rxshell/cmd/Cmd$Builder;->execute(Leu/darken/rxshell/cmd/RxCmdShell;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object v1

    .line 142
    invoke-virtual {v1}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v1

    if-nez v1, :cond_5

    sget-object v1, Leu/darken/rxshell/root/Root$State;->ROOTED:Leu/darken/rxshell/root/Root$State;

    goto :goto_1

    :cond_5
    sget-object v1, Leu/darken/rxshell/root/Root$State;->DENIED:Leu/darken/rxshell/root/Root$State;

    :goto_1
    move-object v6, v1

    .line 143
    sget-object v1, Leu/darken/rxshell/root/Root$State;->ROOTED:Leu/darken/rxshell/root/Root$State;

    if-ne v6, v1, :cond_8

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "We got ROOT on second try :o ?"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_4

    .line 132
    :cond_6
    :goto_2
    invoke-virtual {v4}, Leu/darken/rxshell/cmd/Cmd$Result;->merge()Ljava/util/Collection;

    move-result-object v1

    .line 133
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 134
    const-string v4, "uid=0"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 135
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v2

    const-string v4, "We got ROOT on first try :D !"

    new-array v5, v3, [Ljava/lang/Object;

    invoke-virtual {v2, v4, v5}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 136
    sget-object v2, Leu/darken/rxshell/root/Root$State;->ROOTED:Leu/darken/rxshell/root/Root$State;

    move-object v6, v2

    goto :goto_3

    .line 146
    :cond_8
    :goto_4
    new-instance v0, Leu/darken/rxshell/root/Root;

    invoke-direct {v0, v6}, Leu/darken/rxshell/root/Root;-><init>(Leu/darken/rxshell/root/Root$State;)V

    invoke-interface {p1, v0}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V

    return-void

    :catchall_0
    move-exception p1

    move-object v4, v5

    goto :goto_6

    :catchall_1
    move-exception p1

    goto :goto_6

    :catch_0
    move-exception v1

    .line 113
    :try_start_2
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    instance-of v2, v2, Ljava/util/concurrent/TimeoutException;

    if-eqz v2, :cond_9

    .line 114
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "Waiting for su shell to open timed out after %dms"

    iget-wide v2, p0, Leu/darken/rxshell/root/Root$Builder;->timeout:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_5

    .line 115
    :cond_9
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    instance-of v1, v1, Ljava/io/IOException;

    if-eqz v1, :cond_a

    .line 116
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "IOException when launching shell, likely no su binary!"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 118
    :cond_a
    :goto_5
    new-instance v0, Leu/darken/rxshell/root/Root;

    sget-object v1, Leu/darken/rxshell/root/Root$State;->UNAVAILABLE:Leu/darken/rxshell/root/Root$State;

    invoke-direct {v0, v1}, Leu/darken/rxshell/root/Root;-><init>(Leu/darken/rxshell/root/Root$State;)V

    invoke-interface {p1, v0}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 123
    invoke-static {v4}, Leu/darken/rxshell/extra/RxCmdShellHelper;->blockingClose(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Ljava/lang/Integer;

    return-void

    :goto_6
    invoke-static {v4}, Leu/darken/rxshell/extra/RxCmdShellHelper;->blockingClose(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Ljava/lang/Integer;

    .line 124
    throw p1
.end method

.method public shellBuilder(Leu/darken/rxshell/cmd/RxCmdShell$Builder;)Leu/darken/rxshell/root/Root$Builder;
    .locals 0

    .line 77
    iput-object p1, p0, Leu/darken/rxshell/root/Root$Builder;->shellBuilder:Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    return-object p0
.end method

.method public suBinary(Leu/darken/rxshell/root/SuBinary;)Leu/darken/rxshell/root/Root$Builder;
    .locals 0

    .line 86
    iput-object p1, p0, Leu/darken/rxshell/root/Root$Builder;->suBinary:Leu/darken/rxshell/root/SuBinary;

    return-object p0
.end method

.method public timeout(J)Leu/darken/rxshell/root/Root$Builder;
    .locals 0

    .line 97
    iput-wide p1, p0, Leu/darken/rxshell/root/Root$Builder;->timeout:J

    return-object p0
.end method
