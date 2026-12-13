.class public Leu/darken/rxshell/cmd/RxCmdShell$Session;
.super Ljava/lang/Object;
.source "RxCmdShell.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/RxCmdShell;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Session"
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "RXS:RxCmdShell:Session"


# instance fields
.field private final cancel:Lio/reactivex/Completable;

.field private final close:Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Single<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final cmdProcessor:Leu/darken/rxshell/cmd/CmdProcessor;

.field private final session:Leu/darken/rxshell/shell/RxShell$Session;

.field private final waitFor:Lio/reactivex/Single;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/Single<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Leu/darken/rxshell/shell/RxShell$Session;Leu/darken/rxshell/cmd/CmdProcessor;)V
    .locals 2

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    iput-object p1, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session;->session:Leu/darken/rxshell/shell/RxShell$Session;

    .line 147
    iput-object p2, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session;->cmdProcessor:Leu/darken/rxshell/cmd/CmdProcessor;

    .line 148
    invoke-virtual {p1}, Leu/darken/rxshell/shell/RxShell$Session;->waitFor()Lio/reactivex/Single;

    move-result-object v0

    invoke-virtual {v0}, Lio/reactivex/Single;->cache()Lio/reactivex/Single;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session;->waitFor:Lio/reactivex/Single;

    .line 149
    invoke-virtual {p1}, Leu/darken/rxshell/shell/RxShell$Session;->cancel()Lio/reactivex/Completable;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda0;-><init>()V

    .line 150
    invoke-virtual {v0, v1}, Lio/reactivex/Completable;->doOnComplete(Lio/reactivex/functions/Action;)Lio/reactivex/Completable;

    move-result-object v0

    new-instance v1, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda1;-><init>()V

    .line 151
    invoke-virtual {v0, v1}, Lio/reactivex/Completable;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Completable;

    move-result-object v0

    .line 152
    invoke-virtual {v0}, Lio/reactivex/Completable;->cache()Lio/reactivex/Completable;

    move-result-object v0

    iput-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session;->cancel:Lio/reactivex/Completable;

    .line 153
    invoke-virtual {p2}, Leu/darken/rxshell/cmd/CmdProcessor;->isIdle()Lio/reactivex/Observable;

    move-result-object p2

    new-instance v0, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda2;-><init>()V

    .line 154
    invoke-virtual {p2, v0}, Lio/reactivex/Observable;->filter(Lio/reactivex/functions/Predicate;)Lio/reactivex/Observable;

    move-result-object p2

    const/4 v0, 0x1

    .line 155
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p2, v0}, Lio/reactivex/Observable;->first(Ljava/lang/Object;)Lio/reactivex/Single;

    move-result-object p2

    new-instance v0, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda3;-><init>(Leu/darken/rxshell/shell/RxShell$Session;)V

    .line 156
    invoke-virtual {p2, v0}, Lio/reactivex/Single;->flatMap(Lio/reactivex/functions/Function;)Lio/reactivex/Single;

    move-result-object p1

    new-instance p2, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda4;

    invoke-direct {p2}, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda4;-><init>()V

    .line 157
    invoke-virtual {p1, p2}, Lio/reactivex/Single;->doOnSuccess(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    new-instance p2, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda5;

    invoke-direct {p2}, Leu/darken/rxshell/cmd/RxCmdShell$Session$$ExternalSyntheticLambda5;-><init>()V

    .line 158
    invoke-virtual {p1, p2}, Lio/reactivex/Single;->doOnError(Lio/reactivex/functions/Consumer;)Lio/reactivex/Single;

    move-result-object p1

    .line 159
    invoke-virtual {p1}, Lio/reactivex/Single;->cache()Lio/reactivex/Single;

    move-result-object p1

    iput-object p1, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session;->close:Lio/reactivex/Single;

    return-void
.end method

.method static synthetic lambda$new$0()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 150
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "cancel():doOnComplete"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$1(Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 151
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "cancel():doOnError"

    invoke-virtual {v0, p0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$2(Ljava/lang/Boolean;)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 154
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$new$3(Leu/darken/rxshell/shell/RxShell$Session;Ljava/lang/Boolean;)Lio/reactivex/SingleSource;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 156
    invoke-virtual {p0}, Leu/darken/rxshell/shell/RxShell$Session;->close()Lio/reactivex/Single;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$new$4(Ljava/lang/Integer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 157
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v1, "close():doOnSuccess %s"

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v1, p0}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$new$5(Ljava/lang/Throwable;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 158
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "close():doOnError"

    invoke-virtual {v0, p0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public cancel()Lio/reactivex/Completable;
    .locals 3

    .line 193
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "cancel()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 194
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session;->cancel:Lio/reactivex/Completable;

    return-object v0
.end method

.method public close()Lio/reactivex/Single;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 203
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "close()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 204
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session;->close:Lio/reactivex/Single;

    return-object v0
.end method

.method public isAlive()Lio/reactivex/Single;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 174
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "isAlive()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 175
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session;->session:Leu/darken/rxshell/shell/RxShell$Session;

    invoke-virtual {v0}, Leu/darken/rxshell/shell/RxShell$Session;->isAlive()Lio/reactivex/Single;

    move-result-object v0

    return-object v0
.end method

.method public submit(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Leu/darken/rxshell/cmd/Cmd;",
            ")",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/cmd/Cmd$Result;",
            ">;"
        }
    .end annotation

    .line 167
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session;->cmdProcessor:Leu/darken/rxshell/cmd/CmdProcessor;

    invoke-virtual {v0, p1}, Leu/darken/rxshell/cmd/CmdProcessor;->submit(Leu/darken/rxshell/cmd/Cmd;)Lio/reactivex/Single;

    move-result-object p1

    return-object p1
.end method

.method public waitFor()Lio/reactivex/Single;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 184
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "RXS:RxCmdShell:Session"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    const-string v2, "waitFor()"

    invoke-virtual {v0, v2, v1}, Ltimber/log/Timber$Tree;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 185
    :cond_0
    iget-object v0, p0, Leu/darken/rxshell/cmd/RxCmdShell$Session;->waitFor:Lio/reactivex/Single;

    return-object v0
.end method
