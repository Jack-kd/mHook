.class public Leu/darken/rxshell/cmd/Cmd$ExitCode;
.super Leu/darken/rxshell/process/RxProcess$ExitCode;
.source "Cmd.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/cmd/Cmd;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExitCode"
.end annotation


# static fields
.field public static final EXCEPTION:I = -0x1

.field public static final INITIAL:I = -0x63

.field public static final SHELL_DIED:I = -0x3

.field public static final TIMEOUT:I = -0x2


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Leu/darken/rxshell/process/RxProcess$ExitCode;-><init>()V

    return-void
.end method
