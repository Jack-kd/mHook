.class public Leu/darken/rxshell/cmd/Cmd$Builder;
.super Ljava/lang/Object;
.source "Cmd.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/Cmd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field final commands:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field errorBuffer:Z

.field errorProcessor:Lio/reactivex/processors/FlowableProcessor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/processors/FlowableProcessor<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field outputBuffer:Z

.field outputProcessor:Lio/reactivex/processors/FlowableProcessor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/processors/FlowableProcessor<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field timeout:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->commands:Ljava/util/List;

    const-wide/16 v0, 0x0

    .line 170
    iput-wide v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->timeout:J

    const/4 v0, 0x1

    .line 171
    iput-boolean v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->outputBuffer:Z

    .line 172
    iput-boolean v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->errorBuffer:Z

    return-void
.end method

.method public constructor <init>(Leu/darken/rxshell/cmd/Cmd;)V
    .locals 2

    .line 177
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->commands:Ljava/util/List;

    const-wide/16 v0, 0x0

    .line 170
    iput-wide v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->timeout:J

    const/4 v0, 0x1

    .line 171
    iput-boolean v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->outputBuffer:Z

    .line 172
    iput-boolean v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->errorBuffer:Z

    .line 178
    invoke-virtual {p1}, Leu/darken/rxshell/cmd/Cmd;->getCommands()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Leu/darken/rxshell/cmd/Cmd$Builder;->input(Ljava/util/Collection;)Leu/darken/rxshell/cmd/Cmd$Builder;

    .line 179
    invoke-virtual {p1}, Leu/darken/rxshell/cmd/Cmd;->isOutputBufferEnabled()Z

    move-result v0

    invoke-virtual {p0, v0}, Leu/darken/rxshell/cmd/Cmd$Builder;->outputBuffer(Z)Leu/darken/rxshell/cmd/Cmd$Builder;

    .line 180
    invoke-virtual {p1}, Leu/darken/rxshell/cmd/Cmd;->isErrorBufferEnabled()Z

    move-result v0

    invoke-virtual {p0, v0}, Leu/darken/rxshell/cmd/Cmd$Builder;->errorBuffer(Z)Leu/darken/rxshell/cmd/Cmd$Builder;

    .line 181
    invoke-virtual {p1}, Leu/darken/rxshell/cmd/Cmd;->getOutputProcessor()Lio/reactivex/processors/FlowableProcessor;

    move-result-object v0

    invoke-virtual {p0, v0}, Leu/darken/rxshell/cmd/Cmd$Builder;->outputProcessor(Lio/reactivex/processors/FlowableProcessor;)Leu/darken/rxshell/cmd/Cmd$Builder;

    .line 182
    invoke-virtual {p1}, Leu/darken/rxshell/cmd/Cmd;->getErrorProcessor()Lio/reactivex/processors/FlowableProcessor;

    move-result-object v0

    invoke-virtual {p0, v0}, Leu/darken/rxshell/cmd/Cmd$Builder;->errorProcessor(Lio/reactivex/processors/FlowableProcessor;)Leu/darken/rxshell/cmd/Cmd$Builder;

    .line 183
    invoke-virtual {p1}, Leu/darken/rxshell/cmd/Cmd;->getTimeout()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Leu/darken/rxshell/cmd/Cmd$Builder;->timeout(J)Leu/darken/rxshell/cmd/Cmd$Builder;

    return-void
.end method

.method static synthetic lambda$null$0(Leu/darken/rxshell/cmd/Cmd$Result;Ljava/lang/Integer;)Leu/darken/rxshell/cmd/Cmd$Result;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-object p0
.end method

.method static synthetic lambda$null$1(Ljava/lang/Boolean;Leu/darken/rxshell/cmd/RxCmdShell$Session;Leu/darken/rxshell/cmd/Cmd$Result;)Lio/reactivex/SingleSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 297
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {p1}, Leu/darken/rxshell/cmd/RxCmdShell$Session;->close()Lio/reactivex/Single;

    move-result-object p0

    new-instance p1, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda4;

    invoke-direct {p1, p2}, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda4;-><init>(Leu/darken/rxshell/cmd/Cmd$Result;)V

    invoke-virtual {p0, p1}, Lio/reactivex/Single;->map(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object p0

    return-object p0

    .line 298
    :cond_0
    invoke-static {p2}, Lio/reactivex/Single;->just(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$null$2(Leu/darken/rxshell/cmd/Cmd;Ljava/lang/Boolean;Leu/darken/rxshell/cmd/RxCmdShell$Session;)Lio/reactivex/SingleSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 296
    invoke-virtual {p2, p0}, Leu/darken/rxshell/cmd/RxCmdShell$Session;->submit(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/Single;

    move-result-object p0

    new-instance v0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1, p2}, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Boolean;Leu/darken/rxshell/cmd/RxCmdShell$Session;)V

    invoke-virtual {p0, v0}, Lio/reactivex/Single;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$submit$3(Leu/darken/rxshell/cmd/RxCmdShell;Leu/darken/rxshell/cmd/Cmd;Ljava/lang/Boolean;)Lio/reactivex/SingleSource;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 295
    invoke-virtual {p0}, Leu/darken/rxshell/cmd/RxCmdShell;->open()Lio/reactivex/Single;

    move-result-object p0

    new-instance v0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1, p2}, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda3;-><init>(Leu/darken/rxshell/cmd/Cmd;Ljava/lang/Boolean;)V

    invoke-virtual {p0, v0}, Lio/reactivex/Single;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public build()Leu/darken/rxshell/cmd/Cmd;
    .locals 2

    .line 261
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->commands:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 262
    new-instance v0, Leu/darken/rxshell/cmd/Cmd;

    invoke-direct {v0, p0}, Leu/darken/rxshell/cmd/Cmd;-><init>(Leu/darken/rxshell/cmd/Cmd$Builder;)V

    return-object v0

    .line 261
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Trying to create a Command without commands."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public errorBuffer(Z)Leu/darken/rxshell/cmd/Cmd$Builder;
    .locals 0

    .line 219
    iput-boolean p1, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->errorBuffer:Z

    return-object p0
.end method

.method public errorProcessor(Lio/reactivex/processors/FlowableProcessor;)Leu/darken/rxshell/cmd/Cmd$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/processors/FlowableProcessor<",
            "Ljava/lang/String;",
            ">;)",
            "Leu/darken/rxshell/cmd/Cmd$Builder;"
        }
    .end annotation

    .line 242
    iput-object p1, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->errorProcessor:Lio/reactivex/processors/FlowableProcessor;

    return-object p0
.end method

.method public execute(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Leu/darken/rxshell/cmd/Cmd$Result;
    .locals 0

    .line 280
    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/Cmd$Builder;->submit(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Lio/reactivex/Single;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Leu/darken/rxshell/cmd/Cmd$Result;

    return-object p1
.end method

.method public execute(Leu/darken/rxshell/cmd/RxCmdShell;)Leu/darken/rxshell/cmd/Cmd$Result;
    .locals 1

    .line 307
    invoke-virtual {p0, p1}, Leu/darken/rxshell/cmd/Cmd$Builder;->submit(Leu/darken/rxshell/cmd/RxCmdShell;)Lio/reactivex/Single;

    move-result-object p1

    new-instance v0, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda1;-><init>(Leu/darken/rxshell/cmd/Cmd$Builder;)V

    .line 308
    invoke-virtual {p1, v0}, Lio/reactivex/Single;->onErrorReturn(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object p1

    .line 323
    invoke-virtual {p1}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Leu/darken/rxshell/cmd/Cmd$Result;

    return-object p1
.end method

.method public input(Ljava/util/Collection;)Leu/darken/rxshell/cmd/Cmd$Builder;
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

    .line 198
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->commands:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public varargs input([Ljava/lang/String;)Leu/darken/rxshell/cmd/Cmd$Builder;
    .locals 1

    .line 190
    iget-object v0, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->commands:Ljava/util/List;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method synthetic lambda$execute$4$eu-darken-rxshell-cmd-Cmd$Builder(Ljava/lang/Throwable;)Leu/darken/rxshell/cmd/Cmd$Result;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 309
    invoke-virtual {p0}, Leu/darken/rxshell/cmd/Cmd$Builder;->build()Leu/darken/rxshell/cmd/Cmd;

    move-result-object v0

    .line 311
    invoke-static {v0}, Leu/darken/rxshell/cmd/Cmd;->access$000(Leu/darken/rxshell/cmd/Cmd;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    move-object v1, v2

    .line 312
    :goto_0
    invoke-static {v0}, Leu/darken/rxshell/cmd/Cmd;->access$100(Leu/darken/rxshell/cmd/Cmd;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 314
    :cond_1
    invoke-static {v0}, Leu/darken/rxshell/cmd/Cmd;->access$200(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/processors/FlowableProcessor;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 315
    invoke-static {v0}, Leu/darken/rxshell/cmd/Cmd;->access$200(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/processors/FlowableProcessor;

    move-result-object v3

    invoke-virtual {v3}, Lio/reactivex/processors/FlowableProcessor;->onComplete()V

    .line 317
    :cond_2
    invoke-static {v0}, Leu/darken/rxshell/cmd/Cmd;->access$300(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/processors/FlowableProcessor;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 318
    invoke-static {v0}, Leu/darken/rxshell/cmd/Cmd;->access$300(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/processors/FlowableProcessor;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Lio/reactivex/processors/FlowableProcessor;->onNext(Ljava/lang/Object;)V

    .line 319
    invoke-static {v0}, Leu/darken/rxshell/cmd/Cmd;->access$300(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/processors/FlowableProcessor;

    move-result-object p1

    invoke-virtual {p1}, Lio/reactivex/processors/FlowableProcessor;->onComplete()V

    .line 321
    :cond_3
    new-instance p1, Leu/darken/rxshell/cmd/Cmd$Result;

    const/4 v3, -0x1

    invoke-direct {p1, v0, v3, v1, v2}, Leu/darken/rxshell/cmd/Cmd$Result;-><init>(Leu/darken/rxshell/cmd/Cmd;ILjava/util/List;Ljava/util/List;)V

    return-object p1
.end method

.method public outputBuffer(Z)Leu/darken/rxshell/cmd/Cmd$Builder;
    .locals 0

    .line 210
    iput-boolean p1, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->outputBuffer:Z

    return-object p0
.end method

.method public outputProcessor(Lio/reactivex/processors/FlowableProcessor;)Leu/darken/rxshell/cmd/Cmd$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lio/reactivex/processors/FlowableProcessor<",
            "Ljava/lang/String;",
            ">;)",
            "Leu/darken/rxshell/cmd/Cmd$Builder;"
        }
    .end annotation

    .line 234
    iput-object p1, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->outputProcessor:Lio/reactivex/processors/FlowableProcessor;

    return-object p0
.end method

.method public submit(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Leu/darken/rxshell/cmd/RxCmdShell$Session;",
            ")",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/cmd/Cmd$Result;",
            ">;"
        }
    .end annotation

    .line 273
    invoke-virtual {p0}, Leu/darken/rxshell/cmd/Cmd$Builder;->build()Leu/darken/rxshell/cmd/Cmd;

    move-result-object v0

    invoke-virtual {p1, v0}, Leu/darken/rxshell/cmd/RxCmdShell$Session;->submit(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public submit(Leu/darken/rxshell/cmd/RxCmdShell;)Lio/reactivex/Single;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Leu/darken/rxshell/cmd/RxCmdShell;",
            ")",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/cmd/Cmd$Result;",
            ">;"
        }
    .end annotation

    .line 293
    invoke-virtual {p0}, Leu/darken/rxshell/cmd/Cmd$Builder;->build()Leu/darken/rxshell/cmd/Cmd;

    move-result-object v0

    .line 294
    invoke-virtual {p1}, Leu/darken/rxshell/cmd/RxCmdShell;->isAlive()Lio/reactivex/Single;

    move-result-object v1

    new-instance v2, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1, v0}, Leu/darken/rxshell/cmd/Cmd$Builder$$ExternalSyntheticLambda2;-><init>(Leu/darken/rxshell/cmd/RxCmdShell;Leu/darken/rxshell/cmd/Cmd;)V

    invoke-virtual {v1, v2}, Lio/reactivex/Single;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public timeout(J)Leu/darken/rxshell/cmd/Cmd$Builder;
    .locals 0

    .line 253
    iput-wide p1, p0, Leu/darken/rxshell/cmd/Cmd$Builder;->timeout:J

    return-object p0
.end method
