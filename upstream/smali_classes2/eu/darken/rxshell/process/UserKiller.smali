.class public Leu/darken/rxshell/process/UserKiller;
.super Ljava/lang/Object;
.source "UserKiller.java"

# interfaces
.implements Leu/darken/rxshell/process/ProcessKiller;


# static fields
.field private static final TAG:Ljava/lang/String; = "RXS:UserKiller"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public kill(Ljava/lang/Process;)Z
    .locals 4

    .line 16
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result v0

    const-string v1, "RXS:UserKiller"

    if-eqz v0, :cond_0

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object v0

    const-string v2, "kill(%s)"

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 17
    :cond_0
    invoke-static {p1}, Leu/darken/rxshell/process/ProcessHelper;->isAlive(Ljava/lang/Process;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_2

    .line 18
    invoke-static {}, Leu/darken/rxshell/extra/RXSDebug;->isDebug()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {v1}, Ltimber/log/Timber;->tag(Ljava/lang/String;)Ltimber/log/Timber$Tree;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "Process is no longer alive, skipping kill."

    invoke-virtual {p1, v1, v0}, Ltimber/log/Timber$Tree;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    return v2

    .line 22
    :cond_2
    invoke-static {}, Leu/darken/rxshell/extra/ApiWrap;->hasOreo()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    goto :goto_0

    .line 23
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Process;->destroy()V

    :goto_0
    return v2
.end method
