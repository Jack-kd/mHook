.class public Leu/darken/rxshell/process/ProcessHelper;
.super Ljava/lang/Object;
.source "ProcessHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isAlive(Ljava/lang/Process;)Z
    .locals 1

    .line 11
    invoke-static {}, Leu/darken/rxshell/extra/ApiWrap;->hasOreo()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 12
    invoke-virtual {p0}, Ljava/lang/Process;->isAlive()Z

    move-result p0

    return p0

    .line 15
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Process;->exitValue()I
    :try_end_0
    .catch Ljava/lang/IllegalThreadStateException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x0

    return p0

    :catch_0
    const/4 p0, 0x1

    return p0
.end method
