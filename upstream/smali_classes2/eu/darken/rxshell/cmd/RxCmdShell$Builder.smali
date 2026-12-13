.class public Leu/darken/rxshell/cmd/RxCmdShell$Builder;
.super Ljava/lang/Object;
.source "RxCmdShell.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/RxCmdShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private final envVarSources:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Leu/darken/rxshell/extra/HasEnvironmentVariables;",
            ">;"
        }
    .end annotation
.end field

.field private final environment:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final processorFactory:Leu/darken/rxshell/cmd/CmdProcessor$Factory;

.field private useRoot:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->envVarSources:Ljava/util/List;

    .line 215
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->environment:Ljava/util/Map;

    .line 216
    new-instance v0, Leu/darken/rxshell/cmd/CmdProcessor$Factory;

    new-instance v1, Leu/darken/rxshell/cmd/Harvester$Factory;

    invoke-direct {v1}, Leu/darken/rxshell/cmd/Harvester$Factory;-><init>()V

    invoke-direct {v0, v1}, Leu/darken/rxshell/cmd/CmdProcessor$Factory;-><init>(Leu/darken/rxshell/cmd/Harvester$Factory;)V

    iput-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->processorFactory:Leu/darken/rxshell/cmd/CmdProcessor$Factory;

    const/4 v0, 0x0

    .line 217
    iput-boolean v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->useRoot:Z

    return-void
.end method


# virtual methods
.method public build()Leu/darken/rxshell/cmd/RxCmdShell;
    .locals 7

    .line 277
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->envVarSources:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Leu/darken/rxshell/extra/HasEnvironmentVariables;

    .line 278
    iget-boolean v2, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->useRoot:Z

    invoke-interface {v1, v2}, Leu/darken/rxshell/extra/HasEnvironmentVariables;->getEnvironmentVariables(Z)Ljava/util/Collection;

    move-result-object v1

    invoke-virtual {p0, v1}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->shellEnvironment(Ljava/util/Collection;)Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    goto :goto_0

    .line 281
    :cond_0
    new-instance v0, Leu/darken/rxshell/process/DefaultProcessFactory;

    invoke-direct {v0}, Leu/darken/rxshell/process/DefaultProcessFactory;-><init>()V

    .line 282
    iget-boolean v1, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->useRoot:Z

    if-eqz v1, :cond_1

    new-instance v1, Leu/darken/rxshell/process/RootKiller;

    invoke-direct {v1, v0}, Leu/darken/rxshell/process/RootKiller;-><init>(Leu/darken/rxshell/process/ProcessFactory;)V

    goto :goto_1

    :cond_1
    new-instance v1, Leu/darken/rxshell/process/UserKiller;

    invoke-direct {v1}, Leu/darken/rxshell/process/UserKiller;-><init>()V

    .line 283
    :goto_1
    iget-boolean v2, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->useRoot:Z

    if-eqz v2, :cond_2

    const-string v2, "su"

    goto :goto_2

    :cond_2
    const-string v2, "sh"

    .line 284
    :goto_2
    new-instance v3, Leu/darken/rxshell/shell/RxShell;

    new-instance v4, Leu/darken/rxshell/process/RxProcess;

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v2, v5, v6

    invoke-direct {v4, v0, v1, v5}, Leu/darken/rxshell/process/RxProcess;-><init>(Leu/darken/rxshell/process/ProcessFactory;Leu/darken/rxshell/process/ProcessKiller;[Ljava/lang/String;)V

    invoke-direct {v3, v4}, Leu/darken/rxshell/shell/RxShell;-><init>(Leu/darken/rxshell/process/RxProcess;)V

    .line 286
    new-instance v0, Leu/darken/rxshell/cmd/RxCmdShell;

    invoke-direct {v0, p0, v3}, Leu/darken/rxshell/cmd/RxCmdShell;-><init>(Leu/darken/rxshell/cmd/RxCmdShell$Builder;Leu/darken/rxshell/shell/RxShell;)V

    return-object v0
.end method

.method getEnvironment()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 258
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->environment:Ljava/util/Map;

    return-object v0
.end method

.method getProcessorFactory()Leu/darken/rxshell/cmd/CmdProcessor$Factory;
    .locals 1

    .line 220
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->processorFactory:Leu/darken/rxshell/cmd/CmdProcessor$Factory;

    return-object v0
.end method

.method public open()Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/cmd/RxCmdShell$Session;",
            ">;"
        }
    .end annotation

    .line 295
    invoke-virtual {p0}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->build()Leu/darken/rxshell/cmd/RxCmdShell;

    move-result-object v0

    invoke-virtual {v0}, Leu/darken/rxshell/cmd/RxCmdShell;->open()Lio/reactivex/Single;

    move-result-object v0

    return-object v0
.end method

.method public root(Z)Leu/darken/rxshell/cmd/RxCmdShell$Builder;
    .locals 0

    .line 267
    iput-boolean p1, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->useRoot:Z

    return-object p0
.end method

.method public shellEnvironment(Leu/darken/rxshell/extra/HasEnvironmentVariables;)Leu/darken/rxshell/cmd/RxCmdShell$Builder;
    .locals 1

    .line 253
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->envVarSources:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public shellEnvironment(Ljava/lang/String;Ljava/lang/String;)Leu/darken/rxshell/cmd/RxCmdShell$Builder;
    .locals 1

    .line 234
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->environment:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public shellEnvironment(Ljava/util/Collection;)Leu/darken/rxshell/cmd/RxCmdShell$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Leu/darken/rxshell/extra/EnvVar<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)",
            "Leu/darken/rxshell/cmd/RxCmdShell$Builder;"
        }
    .end annotation

    .line 242
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Leu/darken/rxshell/extra/EnvVar;

    .line 243
    iget-object v1, v0, Leu/darken/rxshell/extra/EnvVar;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    iget-object v0, v0, Leu/darken/rxshell/extra/EnvVar;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v1, v0}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->shellEnvironment(Ljava/lang/String;Ljava/lang/String;)Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    goto :goto_0

    :cond_0
    return-object p0
.end method
