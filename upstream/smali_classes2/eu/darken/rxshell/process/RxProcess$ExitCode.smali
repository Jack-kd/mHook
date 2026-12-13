.class public Leu/darken/rxshell/process/RxProcess$ExitCode;
.super Ljava/lang/Object;
.source "RxProcess.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/process/RxProcess;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ExitCode"
.end annotation


# static fields
.field public static final OK:I = 0x0

.field public static final OUTOFRANGE:I = 0xff

.field public static final PROBLEM:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
