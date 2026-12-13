.class public Leu/darken/rxshell/root/SELinux$Builder;
.super Ljava/lang/Object;
.source "SELinux.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/root/SELinux;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field private static final SELINUX_GETENFORCE_DISABLED:Ljava/lang/String; = "Disabled"

.field private static final SELINUX_GETENFORCE_ENFORCING:Ljava/lang/String; = "Enforcing"

.field private static final SELINUX_GETENFORCE_PERMISSIVE:Ljava/lang/String; = "Permissive"

.field static final TAG:Ljava/lang/String; = "RXS:Root:SELinux"


# instance fields
.field private session:Leu/darken/rxshell/cmd/RxCmdShell$Session;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private trySession(Leu/darken/rxshell/cmd/Cmd$Builder;)Leu/darken/rxshell/cmd/Cmd$Result;
    .locals 1

    .line 73
    iget-object v0, p0, Leu/darken/rxshell/root/SELinux$Builder;->session:Leu/darken/rxshell/cmd/RxCmdShell$Session;

    if-eqz v0, :cond_0

    invoke-virtual {p1, v0}, Leu/darken/rxshell/cmd/Cmd$Builder;->execute(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object p1

    return-object p1

    .line 74
    :cond_0
    invoke-static {}, Leu/darken/rxshell/cmd/RxCmdShell;->builder()Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    move-result-object v0

    invoke-virtual {v0}, Leu/darken/rxshell/cmd/RxCmdShell$Builder;->build()Leu/darken/rxshell/cmd/RxCmdShell;

    move-result-object v0

    invoke-virtual {p1, v0}, Leu/darken/rxshell/cmd/Cmd$Builder;->execute(Leu/darken/rxshell/cmd/RxCmdShell;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public build()Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/root/SELinux;",
            ">;"
        }
    .end annotation

    .line 78
    new-instance v0, Leu/darken/rxshell/root/SELinux$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Leu/darken/rxshell/root/SELinux$Builder$$ExternalSyntheticLambda0;-><init>(Leu/darken/rxshell/root/SELinux$Builder;)V

    invoke-static {v0}, Lio/reactivex/Single;->create(Lio/reactivex/SingleOnSubscribe;)Lio/reactivex/Single;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$build$0$eu-darken-rxshell-root-SELinux$Builder(Lio/reactivex/SingleEmitter;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    invoke-static {}, Leu/darken/rxshell/extra/ApiWrap;->hasJellyBeanMR1()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 85
    new-instance v0, Ljava/io/File;

    const-string v2, "/sys/fs/selinux/enforce"

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 86
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    .line 88
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, v2}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 90
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->read()I

    move-result v2

    const/16 v4, 0x31

    if-ne v2, v4, :cond_0

    sget-object v1, Leu/darken/rxshell/root/SELinux$State;->ENFORCING:Leu/darken/rxshell/root/SELinux$State;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 91
    :cond_0
    :try_start_2
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    goto :goto_0

    :catchall_0
    move-exception v2

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    throw v2
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    .line 95
    invoke-static {v0}, Ltimber/log/Timber;->w(Ljava/lang/Throwable;)V

    goto :goto_0

    :catch_1
    move-exception v0

    .line 93
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-array v2, v3, [Ljava/lang/Object;

    invoke-static {v0, v2}, Ltimber/log/Timber;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    :goto_0
    if-nez v1, :cond_6

    const/4 v0, 0x1

    .line 101
    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "getenforce"

    aput-object v2, v0, v3

    invoke-static {v0}, Leu/darken/rxshell/cmd/Cmd;->builder([Ljava/lang/String;)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v0

    const-wide/16 v2, 0x1388

    invoke-virtual {v0, v2, v3}, Leu/darken/rxshell/cmd/Cmd$Builder;->timeout(J)Leu/darken/rxshell/cmd/Cmd$Builder;

    move-result-object v0

    invoke-direct {p0, v0}, Leu/darken/rxshell/root/SELinux$Builder;->trySession(Leu/darken/rxshell/cmd/Cmd$Builder;)Leu/darken/rxshell/cmd/Cmd$Result;

    move-result-object v0

    .line 103
    invoke-virtual {v0}, Leu/darken/rxshell/cmd/Cmd$Result;->getExitCode()I

    move-result v2

    if-nez v2, :cond_6

    .line 105
    invoke-virtual {v0}, Leu/darken/rxshell/cmd/Cmd$Result;->getOutput()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 106
    const-string v3, "Disabled"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    sget-object v1, Leu/darken/rxshell/root/SELinux$State;->DISABLED:Leu/darken/rxshell/root/SELinux$State;

    goto :goto_1

    .line 107
    :cond_3
    const-string v3, "Permissive"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_4

    sget-object v1, Leu/darken/rxshell/root/SELinux$State;->PERMISSIVE:Leu/darken/rxshell/root/SELinux$State;

    goto :goto_1

    .line 108
    :cond_4
    const-string v3, "Enforcing"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_5

    sget-object v1, Leu/darken/rxshell/root/SELinux$State;->ENFORCING:Leu/darken/rxshell/root/SELinux$State;

    :cond_5
    :goto_1
    if-eqz v1, :cond_2

    :cond_6
    if-nez v1, :cond_8

    .line 116
    invoke-static {}, Leu/darken/rxshell/extra/ApiWrap;->hasKitKat()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 118
    sget-object v1, Leu/darken/rxshell/root/SELinux$State;->ENFORCING:Leu/darken/rxshell/root/SELinux$State;

    goto :goto_2

    .line 121
    :cond_7
    sget-object v1, Leu/darken/rxshell/root/SELinux$State;->PERMISSIVE:Leu/darken/rxshell/root/SELinux$State;

    :cond_8
    :goto_2
    if-nez v1, :cond_9

    .line 125
    sget-object v1, Leu/darken/rxshell/root/SELinux$State;->DISABLED:Leu/darken/rxshell/root/SELinux$State;

    .line 126
    :cond_9
    new-instance v0, Leu/darken/rxshell/root/SELinux;

    invoke-direct {v0, v1}, Leu/darken/rxshell/root/SELinux;-><init>(Leu/darken/rxshell/root/SELinux$State;)V

    invoke-interface {p1, v0}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V

    return-void
.end method

.method public session(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Leu/darken/rxshell/root/SELinux$Builder;
    .locals 0

    .line 68
    iput-object p1, p0, Leu/darken/rxshell/root/SELinux$Builder;->session:Leu/darken/rxshell/cmd/RxCmdShell$Session;

    return-object p0
.end method
