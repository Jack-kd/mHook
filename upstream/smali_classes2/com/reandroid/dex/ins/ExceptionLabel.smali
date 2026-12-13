.class public interface abstract Lcom/reandroid/dex/ins/ExceptionLabel;
.super Ljava/lang/Object;
.source "ExceptionLabel.java"

# interfaces
.implements Lcom/reandroid/dex/program/InstructionLabel;


# virtual methods
.method public abstract getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;
.end method

.method public isRemoved()Z
    .locals 1

    .line 25
    invoke-interface {p0}, Lcom/reandroid/dex/ins/ExceptionLabel;->getHandler()Lcom/reandroid/dex/ins/ExceptionHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/ExceptionHandler;->isRemoved()Z

    move-result v0

    return v0
.end method
