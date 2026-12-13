.class public Leu/darken/rxshell/cmd/Cmd;
.super Ljava/lang/Object;
.source "Cmd.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Leu/darken/rxshell/cmd/Cmd$Builder;,
        Leu/darken/rxshell/cmd/Cmd$Result;,
        Leu/darken/rxshell/cmd/Cmd$ExitCode;
    }
.end annotation


# instance fields
.field private final commands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final errorProcessor:Lio/reactivex/processors/FlowableProcessor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/processors/FlowableProcessor<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final marker:Ljava/lang/String;

.field private final outputProcessor:Lio/reactivex/processors/FlowableProcessor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/processors/FlowableProcessor<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final timeout:J

.field private final useErrorBuffer:Z

.field private final useOutputBuffer:Z


# direct methods
.method private constructor <init>()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/InstantiationException;
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/cmd/Cmd;->marker:Ljava/lang/String;

    .line 34
    new-instance v0, Ljava/lang/InstantiationException;

    const-string v1, "Use the builder()!"

    invoke-direct {v0, v1}, Ljava/lang/InstantiationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method constructor <init>(Leu/darken/rxshell/cmd/Cmd$Builder;)V
    .locals 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/cmd/Cmd;->marker:Ljava/lang/String;

    .line 38
    iget-object v0, p1, Leu/darken/rxshell/cmd/Cmd$Builder;->commands:Ljava/util/List;

    iput-object v0, p0, Leu/darken/rxshell/cmd/Cmd;->commands:Ljava/util/List;

    .line 39
    iget-wide v0, p1, Leu/darken/rxshell/cmd/Cmd$Builder;->timeout:J

    iput-wide v0, p0, Leu/darken/rxshell/cmd/Cmd;->timeout:J

    .line 40
    iget-boolean v0, p1, Leu/darken/rxshell/cmd/Cmd$Builder;->outputBuffer:Z

    iput-boolean v0, p0, Leu/darken/rxshell/cmd/Cmd;->useOutputBuffer:Z

    .line 41
    iget-boolean v0, p1, Leu/darken/rxshell/cmd/Cmd$Builder;->errorBuffer:Z

    iput-boolean v0, p0, Leu/darken/rxshell/cmd/Cmd;->useErrorBuffer:Z

    .line 42
    iget-object v0, p1, Leu/darken/rxshell/cmd/Cmd$Builder;->outputProcessor:Lio/reactivex/processors/FlowableProcessor;

    iput-object v0, p0, Leu/darken/rxshell/cmd/Cmd;->outputProcessor:Lio/reactivex/processors/FlowableProcessor;

    .line 43
    iget-object p1, p1, Leu/darken/rxshell/cmd/Cmd$Builder;->errorProcessor:Lio/reactivex/processors/FlowableProcessor;

    iput-object p1, p0, Leu/darken/rxshell/cmd/Cmd;->errorProcessor:Lio/reactivex/processors/FlowableProcessor;

    return-void
.end method

.method static synthetic access$000(Leu/darken/rxshell/cmd/Cmd;)Z
    .locals 0

    .line 16
    iget-boolean p0, p0, Leu/darken/rxshell/cmd/Cmd;->useOutputBuffer:Z

    return p0
.end method

.method static synthetic access$100(Leu/darken/rxshell/cmd/Cmd;)Z
    .locals 0

    .line 16
    iget-boolean p0, p0, Leu/darken/rxshell/cmd/Cmd;->useErrorBuffer:Z

    return p0
.end method

.method static synthetic access$200(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/processors/FlowableProcessor;
    .locals 0

    .line 16
    iget-object p0, p0, Leu/darken/rxshell/cmd/Cmd;->outputProcessor:Lio/reactivex/processors/FlowableProcessor;

    return-object p0
.end method

.method static synthetic access$300(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/processors/FlowableProcessor;
    .locals 0

    .line 16
    iget-object p0, p0, Leu/darken/rxshell/cmd/Cmd;->errorProcessor:Lio/reactivex/processors/FlowableProcessor;

    return-object p0
.end method

.method public static builder(Ljava/util/Collection;)Leu/darken/rxshell/cmd/Cmd$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Ljava/lang/String;",
            ">;)",
            "Leu/darken/rxshell/cmd/Cmd$Builder;"
        }
    .end annotation

    .line 159
    new-instance v0, Leu/darken/rxshell/cmd/Cmd$Builder;

    invoke-direct {v0}, Leu/darken/rxshell/cmd/Cmd$Builder;-><init>()V

    invoke-virtual {v0, p0}, Leu/darken/rxshell/cmd/Cmd$Builder;->input(Ljava/util/Collection;)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static varargs builder([Ljava/lang/String;)Leu/darken/rxshell/cmd/Cmd$Builder;
    .locals 1

    .line 155
    new-instance v0, Leu/darken/rxshell/cmd/Cmd$Builder;

    invoke-direct {v0}, Leu/darken/rxshell/cmd/Cmd$Builder;-><init>()V

    invoke-virtual {v0, p0}, Leu/darken/rxshell/cmd/Cmd$Builder;->input([Ljava/lang/String;)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static from(Leu/darken/rxshell/cmd/Cmd;)Leu/darken/rxshell/cmd/Cmd$Builder;
    .locals 1

    .line 163
    new-instance v0, Leu/darken/rxshell/cmd/Cmd$Builder;

    invoke-direct {v0, p0}, Leu/darken/rxshell/cmd/Cmd$Builder;-><init>(Leu/darken/rxshell/cmd/Cmd;)V

    return-object v0
.end method


# virtual methods
.method public getCommands()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 55
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd;->commands:Ljava/util/List;

    return-object v0
.end method

.method public getErrorProcessor()Lio/reactivex/processors/FlowableProcessor;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/processors/FlowableProcessor<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd;->errorProcessor:Lio/reactivex/processors/FlowableProcessor;

    return-object v0
.end method

.method public getMarker()Ljava/lang/String;
    .locals 1

    .line 59
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd;->marker:Ljava/lang/String;

    return-object v0
.end method

.method public getOutputProcessor()Lio/reactivex/processors/FlowableProcessor;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/processors/FlowableProcessor<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 47
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd;->outputProcessor:Lio/reactivex/processors/FlowableProcessor;

    return-object v0
.end method

.method public getTimeout()J
    .locals 2

    .line 63
    iget-wide v0, p0, Leu/darken/rxshell/cmd/Cmd;->timeout:J

    return-wide v0
.end method

.method public isErrorBufferEnabled()Z
    .locals 1

    .line 71
    iget-boolean v0, p0, Leu/darken/rxshell/cmd/Cmd;->useErrorBuffer:Z

    return v0
.end method

.method public isOutputBufferEnabled()Z
    .locals 1

    .line 67
    iget-boolean v0, p0, Leu/darken/rxshell/cmd/Cmd;->useOutputBuffer:Z

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 76
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Cmd(timeout="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Leu/darken/rxshell/cmd/Cmd;->timeout:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", commands="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Leu/darken/rxshell/cmd/Cmd;->commands:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
