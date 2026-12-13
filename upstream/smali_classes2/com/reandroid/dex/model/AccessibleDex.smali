.class public interface abstract Lcom/reandroid/dex/model/AccessibleDex;
.super Ljava/lang/Object;
.source "AccessibleDex.java"

# interfaces
.implements Lcom/reandroid/dex/model/AnnotatedDex;
.implements Lcom/reandroid/dex/program/AccessibleProgram;


# virtual methods
.method public getAccessFlagsValue()I
    .locals 1

    .line 26
    invoke-interface {p0}, Lcom/reandroid/dex/model/AccessibleDex;->getProgramElement()Lcom/reandroid/dex/program/AccessibleProgram;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/program/AccessibleProgram;->getAccessFlagsValue()I

    move-result v0

    return v0
.end method

.method public abstract getProgramElement()Lcom/reandroid/dex/program/AccessibleProgram;
.end method

.method public bridge synthetic getProgramElement()Lcom/reandroid/dex/program/ProgramElement;
    .locals 1

    .line 20
    invoke-interface {p0}, Lcom/reandroid/dex/model/AccessibleDex;->getProgramElement()Lcom/reandroid/dex/program/AccessibleProgram;

    move-result-object v0

    return-object v0
.end method

.method public setAccessFlagsValue(I)V
    .locals 1

    .line 30
    invoke-interface {p0}, Lcom/reandroid/dex/model/AccessibleDex;->getProgramElement()Lcom/reandroid/dex/program/AccessibleProgram;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/reandroid/dex/program/AccessibleProgram;->setAccessFlagsValue(I)V

    return-void
.end method
