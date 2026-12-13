.class public Leu/darken/rxshell/process/RootKiller;
.super Ljava/lang/Object;
.source "RootKiller.java"

# interfaces
.implements Leu/darken/rxshell/process/ProcessKiller;


# static fields
.field private static final PID_PATTERN:Ljava/util/regex/Pattern;

.field private static final SPACES_PATTERN:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String; = "RXS:RootKiller"


# instance fields
.field private final processFactory:Leu/darken/rxshell/process/ProcessFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 25
    const-string v0, "^.+?pid=(\\d+).+?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Leu/darken/rxshell/process/RootKiller;->PID_PATTERN:Ljava/util/regex/Pattern;

    .line 26
    const-string v0, "\\s+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Leu/darken/rxshell/process/RootKiller;->SPACES_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Leu/darken/rxshell/process/ProcessFactory;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, Leu/darken/rxshell/process/RootKiller;->processFactory:Leu/darken/rxshell/process/ProcessFactory;

    return-void
.end method

.method private destroyPids(Ljava/util/List;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)Z"
        }
    .end annotation

    .line 137
    const-string v0, "RXS:RootKiller"

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 139
    :try_start_0
    iget-object v3, p0, Leu/darken/rxshell/process/RootKiller;->processFactory:Leu/darken/rxshell/process/ProcessFactory;

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/String;

    const-string v6, "su"

    aput-object v6, v5, v1

    invoke-interface {v3, v5}, Leu/darken/rxshell/process/ProcessFactory;->start([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v2

    .line 141
    new-instance v3, Ljava/io/OutputStreamWriter;

    invoke-virtual {v2}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 143
    invoke-virtual {v2}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v5}, Leu/darken/rxshell/process/RootKiller;->makeMiniHarvester(Ljava/io/InputStream;)Lio/reactivex/Single;

    move-result-object v5

    invoke-virtual {v5}, Lio/reactivex/Single;->subscribe()Lio/reactivex/disposables/Disposable;

    .line 144
    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v5}, Leu/darken/rxshell/process/RootKiller;->makeMiniHarvester(Ljava/io/InputStream;)Lio/reactivex/Single;

    move-result-object v5

    invoke-virtual {v5}, Lio/reactivex/Single;->subscribe()Lio/reactivex/disposables/Disposable;

    .line 146
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "kill "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Leu/darken/rxshell/shell/LineReader;->getLineSeparator()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    goto :goto_0

    .line 148
    :cond_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "exit"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Leu/darken/rxshell/shell/LineReader;->getLineSeparator()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 149
    invoke-virtual {v3}, Ljava/io/OutputStreamWriter;->flush()V

    .line 150
    invoke-virtual {v3}, Ljava/io/OutputStreamWriter;->close()V

    .line 152
    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I

    move-result v3

    .line 154
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v5

    const-string v6, "destroyPids(pids=%s) exitcode: %d"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {p1, v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v5, v6, v7}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    if-nez v3, :cond_2

    move v1, v4

    :cond_2
    if-eqz v2, :cond_3

    .line 163
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    :cond_3
    return v1

    :catchall_0
    move-exception p1

    goto :goto_1

    .line 160
    :catch_0
    :try_start_1
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v3, "destroyPids(pids=%s) IOException, command failed? not found?"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v3, p1}, Ltimber/log/Timber$Tree;->w(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_4

    .line 163
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    :cond_4
    return v1

    .line 157
    :catch_1
    :try_start_2
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v3, "destroyPids(pids=%s) Interrupted!"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v3, p1}, Ltimber/log/Timber$Tree;->w(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_5

    .line 163
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    :cond_5
    return v1

    :goto_1
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V

    .line 164
    :cond_6
    throw p1
.end method

.method private getAllPids(I)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 85
    const-string v0, "RXS:RootKiller"

    .line 0
    const-string v1, "exit"

    const-string v2, "ps"

    .line 85
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 86
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 89
    :try_start_0
    iget-object v6, p0, Leu/darken/rxshell/process/RootKiller;->processFactory:Leu/darken/rxshell/process/ProcessFactory;

    const/4 v7, 0x1

    new-array v8, v7, [Ljava/lang/String;

    const-string v9, "su"

    aput-object v9, v8, v4

    invoke-interface {v6, v8}, Leu/darken/rxshell/process/ProcessFactory;->start([Ljava/lang/String;)Ljava/lang/Process;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 90
    :try_start_1
    new-instance v8, Ljava/io/OutputStreamWriter;

    invoke-virtual {v6}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 92
    invoke-virtual {v6}, Ljava/lang/Process;->getErrorStream()Ljava/io/InputStream;

    move-result-object v9

    invoke-static {v9}, Leu/darken/rxshell/process/RootKiller;->makeMiniHarvester(Ljava/io/InputStream;)Lio/reactivex/Single;

    move-result-object v9

    .line 93
    invoke-virtual {v9}, Lio/reactivex/Single;->subscribe()Lio/reactivex/disposables/Disposable;

    .line 95
    invoke-virtual {v6}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v10

    invoke-static {v10}, Leu/darken/rxshell/process/RootKiller;->makeMiniHarvester(Ljava/io/InputStream;)Lio/reactivex/Single;

    move-result-object v10

    .line 96
    invoke-virtual {v10}, Lio/reactivex/Single;->subscribe()Lio/reactivex/disposables/Disposable;

    .line 98
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Leu/darken/rxshell/shell/LineReader;->getLineSeparator()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 99
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Leu/darken/rxshell/shell/LineReader;->getLineSeparator()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/io/OutputStreamWriter;->write(Ljava/lang/String;)V

    .line 100
    invoke-virtual {v8}, Ljava/io/OutputStreamWriter;->flush()V

    .line 101
    invoke-virtual {v8}, Ljava/io/OutputStreamWriter;->close()V

    .line 103
    invoke-virtual {v6}, Ljava/lang/Process;->waitFor()I

    move-result v1

    .line 105
    invoke-virtual {v9}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    .line 106
    invoke-virtual {v10}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 108
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v8

    const-string v9, "getAllPids() exitcode: %d"

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    if-nez v1, :cond_3

    .line 111
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 112
    invoke-interface {v2, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v9

    if-nez v9, :cond_2

    goto :goto_0

    .line 113
    :cond_2
    sget-object v9, Leu/darken/rxshell/process/RootKiller;->SPACES_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v9, v8}, Ljava/util/regex/Pattern;->split(Ljava/lang/CharSequence;)[Ljava/lang/String;

    move-result-object v8

    .line 114
    array-length v9, v8
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/4 v10, 0x3

    if-lt v9, v10, :cond_1

    const/4 v9, 0x2

    .line 116
    :try_start_2
    aget-object v9, v8, v9

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    if-ne p1, v9, :cond_1

    aget-object v9, v8, v7

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catch_0
    move-exception v9

    .line 118
    :try_start_3
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v10

    const-string v11, "getAllPids(parentPid=%d) parse failure: %s"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    filled-new-array {v12, v8}, [Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {v10, v9, v11, v8}, Ltimber/log/Timber$Tree;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :cond_3
    if-eqz v6, :cond_4

    .line 131
    invoke-virtual {v6}, Ljava/lang/Process;->destroy()V

    :cond_4
    return-object v3

    :catch_1
    move-exception p1

    goto :goto_1

    :catch_2
    move-exception p1

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_3

    :catch_3
    move-exception p1

    move-object v6, v5

    .line 128
    :goto_1
    :try_start_4
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "IOException, IOException, pipe broke?"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1, v2}, Ltimber/log/Timber$Tree;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v6, :cond_5

    .line 131
    invoke-virtual {v6}, Ljava/lang/Process;->destroy()V

    :cond_5
    return-object v5

    :catch_4
    move-exception p1

    move-object v6, v5

    .line 125
    :goto_2
    :try_start_5
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "Interrupted!"

    new-array v2, v4, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1, v2}, Ltimber/log/Timber$Tree;->w(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v6, :cond_6

    .line 131
    invoke-virtual {v6}, Ljava/lang/Process;->destroy()V

    :cond_6
    return-object v5

    :catchall_1
    move-exception p1

    move-object v5, v6

    :goto_3
    if-eqz v5, :cond_7

    invoke-virtual {v5}, Ljava/lang/Process;->destroy()V

    .line 132
    :cond_7
    throw p1
.end method

.method static synthetic lambda$makeMiniHarvester$0(Ljava/io/InputStream;Lio/reactivex/ObservableEmitter;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 62
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-direct {v1, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 63
    new-instance p0, Leu/darken/rxshell/shell/LineReader;

    invoke-direct {p0}, Leu/darken/rxshell/shell/LineReader;-><init>()V

    .line 66
    :goto_0
    :try_start_0
    invoke-virtual {p0, v0}, Leu/darken/rxshell/shell/LineReader;->readLine(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Lio/reactivex/ObservableEmitter;->isDisposed()Z

    move-result v2

    if-nez v2, :cond_0

    .line 67
    invoke-interface {p1, v1}, Lio/reactivex/ObservableEmitter;->onNext(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 72
    :cond_0
    invoke-interface {p1}, Lio/reactivex/ObservableEmitter;->onComplete()V

    return-void

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 70
    :try_start_1
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "RXS:RootKiller"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "MiniHarvester read error: %s"

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 72
    :cond_1
    invoke-interface {p1}, Lio/reactivex/ObservableEmitter;->onComplete()V

    return-void

    :goto_1
    invoke-interface {p1}, Lio/reactivex/ObservableEmitter;->onComplete()V

    .line 73
    throw p0
.end method

.method static synthetic lambda$makeMiniHarvester$1(Lio/reactivex/Notification;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 75
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RootKiller"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "miniHarvesters:doOnEach %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static makeMiniHarvester(Ljava/io/InputStream;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/InputStream;",
            ")",
            "Lio/reactivex/Single<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    .line 60
    new-instance v0, Leu/darken/rxshell/process/RootKiller$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Leu/darken/rxshell/process/RootKiller$$ExternalSyntheticLambda0;-><init>(Ljava/io/InputStream;)V

    .line 61
    invoke-static {v0}, Lio/reactivex/Observable;->create(Lio/reactivex/ObservableOnSubscribe;)Lio/reactivex/Observable;

    move-result-object p0

    new-instance v0, Leu/darken/rxshell/process/RootKiller$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Leu/darken/rxshell/process/RootKiller$$ExternalSyntheticLambda1;-><init>()V

    .line 75
    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->doOnEach(Lio/reactivex/functions/Consumer;)Lio/reactivex/Observable;

    move-result-object p0

    .line 76
    invoke-static {}, Lio/reactivex/schedulers/Schedulers;->io()Lio/reactivex/Scheduler;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/reactivex/Observable;->subscribeOn(Lio/reactivex/Scheduler;)Lio/reactivex/Observable;

    move-result-object p0

    .line 77
    invoke-virtual {p0}, Lio/reactivex/Observable;->toList()Lio/reactivex/Single;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 78
    invoke-virtual {p0, v0}, Lio/reactivex/Single;->onErrorReturnItem(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p0

    .line 79
    invoke-virtual {p0}, Lio/reactivex/Single;->cache()Lio/reactivex/Single;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public kill(Ljava/lang/Process;)Z
    .locals 7

    .line 34
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    const-string v1, "RXS:RootKiller"

    if-eqz v0, :cond_0

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v2, "kill(%s)"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 35
    :cond_0
    invoke-static {p1}, Leu/darken/rxshell/process/ProcessHelper;->isAlive(Ljava/lang/Process;)Z

    move-result v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_2

    .line 36
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object p1

    const-string v0, "Process is no longer alive, skipping kill."

    new-array v1, v3, [Ljava/lang/Object;

    invoke-virtual {p1, v0, v1}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return v2

    .line 40
    :cond_2
    sget-object v0, Leu/darken/rxshell/process/RootKiller;->PID_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 41
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v4

    if-nez v4, :cond_4

    .line 42
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "Can\'t find PID for %s"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ltimber/log/Timber$Tree;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    return v3

    .line 45
    :cond_4
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 46
    invoke-direct {p0, v0}, Leu/darken/rxshell/process/RootKiller;->getAllPids(I)Ljava/util/List;

    move-result-object v0

    .line 48
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v4

    const-string v5, "Related pids: %s"

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_5
    if-eqz v0, :cond_6

    .line 50
    invoke-direct {p0, v0}, Leu/darken/rxshell/process/RootKiller;->destroyPids(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_6

    return v2

    .line 53
    :cond_6
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "Couldn\'t destroy process via root shell, trying Process.destroy()"

    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ltimber/log/Timber$Tree;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 54
    :cond_7
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V

    return v3
.end method
