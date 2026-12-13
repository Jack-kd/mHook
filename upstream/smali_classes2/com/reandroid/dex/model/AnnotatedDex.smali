.class public interface abstract Lcom/reandroid/dex/model/AnnotatedDex;
.super Ljava/lang/Object;
.source "AnnotatedDex.java"

# interfaces
.implements Lcom/reandroid/dex/program/ProgramElement;


# virtual methods
.method public clearAnnotations()V
    .locals 1

    .line 55
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/program/ProgramElement;->clearAnnotations()V

    return-void
.end method

.method public getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;
    .locals 1

    .line 43
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/reandroid/dex/program/ProgramElement;->getAnnotation(Lcom/reandroid/dex/key/TypeKey;)Lcom/reandroid/dex/key/AnnotationItemKey;

    move-result-object p1

    return-object p1
.end method

.method public getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;
    .locals 1

    .line 35
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/program/ProgramElement;->getAnnotation()Lcom/reandroid/dex/key/AnnotationSetKey;

    move-result-object v0

    return-object v0
.end method

.method public getAnnotationValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 47
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/reandroid/dex/program/ProgramElement;->getAnnotationValue(Lcom/reandroid/dex/key/TypeKey;Ljava/lang/String;)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    return-object p1
.end method

.method public getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 1

    .line 31
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/program/ProgramElement;->getKey()Lcom/reandroid/dex/key/ProgramKey;

    move-result-object v0

    return-object v0
.end method

.method public abstract getProgramElement()Lcom/reandroid/dex/program/ProgramElement;
.end method

.method public hasAnnotations()Z
    .locals 1

    .line 51
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object v0

    invoke-interface {v0}, Lcom/reandroid/dex/program/ProgramElement;->hasAnnotations()Z

    move-result v0

    return v0
.end method

.method public setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V
    .locals 1

    .line 39
    invoke-interface {p0}, Lcom/reandroid/dex/model/AnnotatedDex;->getProgramElement()Lcom/reandroid/dex/program/ProgramElement;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/reandroid/dex/program/ProgramElement;->setAnnotation(Lcom/reandroid/dex/key/AnnotationSetKey;)V

    return-void
.end method
