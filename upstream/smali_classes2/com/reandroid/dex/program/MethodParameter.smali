.class public interface abstract Lcom/reandroid/dex/program/MethodParameter;
.super Ljava/lang/Object;
.source "MethodParameter.java"

# interfaces
.implements Lcom/reandroid/dex/program/ProgramElement;


# virtual methods
.method public abstract getDebugName()Ljava/lang/String;
.end method

.method public abstract getDefinitionIndex()I
.end method

.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 1

    .line 34
    sget-object v0, Ljava/lang/annotation/ElementType;->PARAMETER:Ljava/lang/annotation/ElementType;

    return-object v0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 1

    .line 22
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodParameter;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    return-object v0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/TypeKey;
.end method

.method public abstract getRegister()I
.end method

.method public abstract setDebugName(Ljava/lang/String;)V
.end method
