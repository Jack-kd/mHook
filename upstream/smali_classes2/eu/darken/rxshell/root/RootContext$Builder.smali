.class public Leu/darken/rxshell/root/RootContext$Builder;
.super Ljava/lang/Object;
.source "RootContext.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/root/RootContext;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# static fields
.field static final TAG:Ljava/lang/String; = "RXS:Root:RootContext"


# instance fields
.field private final context:Landroid/content/Context;

.field private rootBuilder:Leu/darken/rxshell/root/Root$Builder;

.field private seLinuxBuilder:Leu/darken/rxshell/root/SELinux$Builder;

.field private shellBuilder:Leu/darken/rxshell/cmd/RxCmdShell$Builder;

.field private suAppBuilder:Leu/darken/rxshell/root/SuApp$Builder;

.field private suBinaryBuilder:Leu/darken/rxshell/root/SuBinary$Builder;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    iput-object p1, p0, Leu/darken/rxshell/root/RootContext$Builder;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic lambda$null$0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "su --context "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " -c "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1}, Leu/darken/rxshell/extra/CmdHelper;->san(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " < /dev/null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$null$1(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    return-object p1
.end method


# virtual methods
.method public build()Lio/reactivex/Single;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Single<",
            "Leu/darken/rxshell/root/RootContext;",
            ">;"
        }
    .end annotation

    .line 112
    new-instance v0, Leu/darken/rxshell/root/RootContext$Builder$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Leu/darken/rxshell/root/RootContext$Builder$$ExternalSyntheticLambda2;-><init>(Leu/darken/rxshell/root/RootContext$Builder;)V

    invoke-static {v0}, Lio/reactivex/Single;->create(Lio/reactivex/SingleOnSubscribe;)Lio/reactivex/Single;

    move-result-object v0

    return-object v0
.end method

.method synthetic lambda$build$2$eu-darken-rxshell-root-RootContext$Builder(Lio/reactivex/SingleEmitter;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 113
    const-string v0, "RXS:Root:RootContext"

    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "Building RootContext..."

    invoke-virtual {v1, v3, v2}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 116
    :try_start_0
    iget-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->shellBuilder:Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    if-nez v2, :cond_0

    invoke-static {}, Leu/darken/rxshell/cmd/RxCmdShell;->builder()Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    move-result-object v2

    iput-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->shellBuilder:Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    .line 117
    :cond_0
    iget-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->shellBuilder:Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    invoke-static {v2}, Leu/darken/rxshell/extra/RxCmdShellHelper;->blockingOpen(Leu/darken/rxshell/cmd/RxCmdShell$Builder;)Leu/darken/rxshell/cmd/RxCmdShell$Session;

    move-result-object v1

    .line 119
    iget-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->seLinuxBuilder:Leu/darken/rxshell/root/SELinux$Builder;

    if-nez v2, :cond_1

    new-instance v2, Leu/darken/rxshell/root/SELinux$Builder;

    invoke-direct {v2}, Leu/darken/rxshell/root/SELinux$Builder;-><init>()V

    iput-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->seLinuxBuilder:Leu/darken/rxshell/root/SELinux$Builder;

    .line 120
    :cond_1
    iget-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->seLinuxBuilder:Leu/darken/rxshell/root/SELinux$Builder;

    invoke-virtual {v2, v1}, Leu/darken/rxshell/root/SELinux$Builder;->session(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Leu/darken/rxshell/root/SELinux$Builder;

    move-result-object v2

    invoke-virtual {v2}, Leu/darken/rxshell/root/SELinux$Builder;->build()Lio/reactivex/Single;

    move-result-object v2

    invoke-virtual {v2}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Leu/darken/rxshell/root/SELinux;

    .line 121
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v2

    const-string v3, "SeLinux: %s"

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 123
    iget-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->suBinaryBuilder:Leu/darken/rxshell/root/SuBinary$Builder;

    if-nez v2, :cond_2

    new-instance v2, Leu/darken/rxshell/root/SuBinary$Builder;

    invoke-direct {v2}, Leu/darken/rxshell/root/SuBinary$Builder;-><init>()V

    iput-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->suBinaryBuilder:Leu/darken/rxshell/root/SuBinary$Builder;

    .line 124
    :cond_2
    iget-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->suBinaryBuilder:Leu/darken/rxshell/root/SuBinary$Builder;

    invoke-virtual {v2, v1}, Leu/darken/rxshell/root/SuBinary$Builder;->session(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Leu/darken/rxshell/root/SuBinary$Builder;

    move-result-object v2

    invoke-virtual {v2}, Leu/darken/rxshell/root/SuBinary$Builder;->build()Lio/reactivex/Single;

    move-result-object v2

    invoke-virtual {v2}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Leu/darken/rxshell/root/SuBinary;

    .line 125
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v2

    const-string v3, "SuBinary: %s"

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 127
    iget-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->suAppBuilder:Leu/darken/rxshell/root/SuApp$Builder;

    if-nez v2, :cond_3

    new-instance v2, Leu/darken/rxshell/root/SuApp$Builder;

    iget-object v3, p0, Leu/darken/rxshell/root/RootContext$Builder;->context:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-direct {v2, v3}, Leu/darken/rxshell/root/SuApp$Builder;-><init>(Landroid/content/pm/PackageManager;)V

    iput-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->suAppBuilder:Leu/darken/rxshell/root/SuApp$Builder;

    .line 128
    :cond_3
    iget-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->suAppBuilder:Leu/darken/rxshell/root/SuApp$Builder;

    invoke-virtual {v2, v5}, Leu/darken/rxshell/root/SuApp$Builder;->build(Leu/darken/rxshell/root/SuBinary;)Lio/reactivex/Single;

    move-result-object v2

    invoke-virtual {v2}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Leu/darken/rxshell/root/SuApp;

    .line 129
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v2

    const-string v3, "SuApp: %s"

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 131
    iget-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->rootBuilder:Leu/darken/rxshell/root/Root$Builder;

    if-nez v2, :cond_4

    new-instance v2, Leu/darken/rxshell/root/Root$Builder;

    invoke-direct {v2}, Leu/darken/rxshell/root/Root$Builder;-><init>()V

    iput-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->rootBuilder:Leu/darken/rxshell/root/Root$Builder;

    .line 132
    :cond_4
    iget-object v2, p0, Leu/darken/rxshell/root/RootContext$Builder;->rootBuilder:Leu/darken/rxshell/root/Root$Builder;

    invoke-virtual {v2, v5}, Leu/darken/rxshell/root/Root$Builder;->suBinary(Leu/darken/rxshell/root/SuBinary;)Leu/darken/rxshell/root/Root$Builder;

    move-result-object v2

    invoke-virtual {v2}, Leu/darken/rxshell/root/Root$Builder;->build()Lio/reactivex/Single;

    move-result-object v2

    invoke-virtual {v2}, Lio/reactivex/Single;->blockingGet()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Leu/darken/rxshell/root/Root;

    .line 133
    invoke-static {v0}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v2, "Root: %s"

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 136
    invoke-virtual {v5}, Leu/darken/rxshell/root/SuBinary;->getType()Leu/darken/rxshell/root/SuBinary$Type;

    move-result-object v0

    sget-object v2, Leu/darken/rxshell/root/SuBinary$Type;->CHAINFIRE_SUPERSU:Leu/darken/rxshell/root/SuBinary$Type;

    if-ne v0, v2, :cond_5

    .line 137
    new-instance v0, Leu/darken/rxshell/root/RootContext$Builder$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Leu/darken/rxshell/root/RootContext$Builder$$ExternalSyntheticLambda0;-><init>()V

    goto :goto_0

    .line 139
    :cond_5
    new-instance v0, Leu/darken/rxshell/root/RootContext$Builder$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Leu/darken/rxshell/root/RootContext$Builder$$ExternalSyntheticLambda1;-><init>()V

    :goto_0
    move-object v8, v0

    .line 141
    new-instance v3, Leu/darken/rxshell/root/RootContext;

    invoke-direct/range {v3 .. v8}, Leu/darken/rxshell/root/RootContext;-><init>(Leu/darken/rxshell/root/Root;Leu/darken/rxshell/root/SuBinary;Leu/darken/rxshell/root/SuApp;Leu/darken/rxshell/root/SELinux;Leu/darken/rxshell/root/RootContext$ContextSwitch;)V

    invoke-interface {p1, v3}, Lio/reactivex/SingleEmitter;->onSuccess(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 145
    invoke-static {v1}, Leu/darken/rxshell/extra/RxCmdShellHelper;->blockingClose(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Ljava/lang/Integer;

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 143
    :try_start_1
    invoke-interface {p1, v0}, Lio/reactivex/SingleEmitter;->onError(Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 145
    invoke-static {v1}, Leu/darken/rxshell/extra/RxCmdShellHelper;->blockingClose(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Ljava/lang/Integer;

    return-void

    :goto_1
    invoke-static {v1}, Leu/darken/rxshell/extra/RxCmdShellHelper;->blockingClose(Leu/darken/rxshell/cmd/RxCmdShell$Session;)Ljava/lang/Integer;

    .line 146
    throw p1
.end method

.method public rootBuilder(Leu/darken/rxshell/root/Root$Builder;)Leu/darken/rxshell/root/RootContext$Builder;
    .locals 0

    .line 92
    iput-object p1, p0, Leu/darken/rxshell/root/RootContext$Builder;->rootBuilder:Leu/darken/rxshell/root/Root$Builder;

    return-object p0
.end method

.method public seLinuxBuilder(Leu/darken/rxshell/root/SELinux$Builder;)Leu/darken/rxshell/root/RootContext$Builder;
    .locals 0

    .line 107
    iput-object p1, p0, Leu/darken/rxshell/root/RootContext$Builder;->seLinuxBuilder:Leu/darken/rxshell/root/SELinux$Builder;

    return-object p0
.end method

.method public shellBuilder(Leu/darken/rxshell/cmd/RxCmdShell$Builder;)Leu/darken/rxshell/root/RootContext$Builder;
    .locals 0

    .line 87
    iput-object p1, p0, Leu/darken/rxshell/root/RootContext$Builder;->shellBuilder:Leu/darken/rxshell/cmd/RxCmdShell$Builder;

    return-object p0
.end method

.method public suAppBuilder(Leu/darken/rxshell/root/SuApp$Builder;)Leu/darken/rxshell/root/RootContext$Builder;
    .locals 0

    .line 97
    iput-object p1, p0, Leu/darken/rxshell/root/RootContext$Builder;->suAppBuilder:Leu/darken/rxshell/root/SuApp$Builder;

    return-object p0
.end method

.method public suBinaryBuilder(Leu/darken/rxshell/root/SuBinary$Builder;)Leu/darken/rxshell/root/RootContext$Builder;
    .locals 0

    .line 102
    iput-object p1, p0, Leu/darken/rxshell/root/RootContext$Builder;->suBinaryBuilder:Leu/darken/rxshell/root/SuBinary$Builder;

    return-object p0
.end method
