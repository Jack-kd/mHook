.class public interface abstract Leu/darken/rxshell/extra/RXSDebug$ProcessCallback;
.super Ljava/lang/Object;
.source "RXSDebug.java"

# interfaces
.implements Leu/darken/rxshell/extra/RXSDebug$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Leu/darken/rxshell/extra/RXSDebug;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ProcessCallback"
.end annotation


# virtual methods
.method public abstract onProcessEnd(Ljava/lang/Process;)V
.end method

.method public abstract onProcessStart(Ljava/lang/Process;)V
.end method
