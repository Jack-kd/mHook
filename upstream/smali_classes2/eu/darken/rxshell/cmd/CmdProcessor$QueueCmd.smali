.class Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;
.super Ljava/lang/Object;
.source "CmdProcessor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/CmdProcessor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "QueueCmd"
.end annotation


# instance fields
.field final cmd:Leu/darken/rxshell/cmd/Cmd;

.field errors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field exitCode:I

.field output:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final resultEmitter:Lio/reactivex/SingleEmitter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/SingleEmitter<",
            "Leu/darken/rxshell/cmd/Cmd$Result;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Leu/darken/rxshell/cmd/Cmd;Lio/reactivex/SingleEmitter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Leu/darken/rxshell/cmd/Cmd;",
            "Lio/reactivex/SingleEmitter<",
            "Leu/darken/rxshell/cmd/Cmd$Result;",
            ">;)V"
        }
    .end annotation

    .line 180
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, -0x63

    .line 176
    iput v0, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->exitCode:I

    .line 181
    iput-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    .line 182
    iput-object p2, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->resultEmitter:Lio/reactivex/SingleEmitter;

    return-void
.end method

.method static poisonPill()Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;
    .locals 2

    .line 217
    new-instance v0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;-><init>(Leu/darken/rxshell/cmd/Cmd;Lio/reactivex/SingleEmitter;)V

    return-object v0
.end method


# virtual methods
.method buildResult()Leu/darken/rxshell/cmd/Cmd$Result;
    .locals 5

    .line 201
    new-instance v0, Leu/darken/rxshell/cmd/Cmd$Result;

    iget-object v1, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    iget v2, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->exitCode:I

    iget-object v3, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->output:Ljava/util/List;

    if-nez v3, :cond_0

    .line 203
    invoke-virtual {v1}, Leu/darken/rxshell/cmd/Cmd;->isOutputBufferEnabled()Z

    move-result v3

    if-eqz v3, :cond_0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0

    :cond_0
    iget-object v3, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->output:Ljava/util/List;

    :goto_0
    iget-object v4, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->errors:Ljava/util/List;

    if-nez v4, :cond_1

    iget-object v4, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    .line 204
    invoke-virtual {v4}, Leu/darken/rxshell/cmd/Cmd;->isErrorBufferEnabled()Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    goto :goto_1

    :cond_1
    iget-object v4, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->errors:Ljava/util/List;

    :goto_1
    invoke-direct {v0, v1, v2, v3, v4}, Leu/darken/rxshell/cmd/Cmd$Result;-><init>(Leu/darken/rxshell/cmd/Cmd;ILjava/util/List;Ljava/util/List;)V

    return-object v0
.end method

.method emit()V
    .locals 2

    .line 209
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->resultEmitter:Lio/reactivex/SingleEmitter;

    invoke-virtual {p0}, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->buildResult()Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object v1

    invoke-interface {v0, v1}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method errors(Ljava/util/List;)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;"
        }
    .end annotation

    .line 196
    iput-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->errors:Ljava/util/List;

    return-object p0
.end method

.method exitCode(I)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;
    .locals 0

    .line 186
    iput p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->exitCode:I

    return-object p0
.end method

.method isPoisonPill()Z
    .locals 1

    .line 213
    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    if-nez v0, :cond_0

    iget-object v0, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->resultEmitter:Lio/reactivex/SingleEmitter;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method output(Ljava/util/List;)Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;"
        }
    .end annotation

    .line 191
    iput-object p1, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->output:Ljava/util/List;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "QueueCmd(command="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->cmd:Leu/darken/rxshell/cmd/Cmd;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", exitCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->exitCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", output.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->output:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", errors.size()="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Leu/darken/rxshell/cmd/CmdProcessor$QueueCmd;->errors:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
