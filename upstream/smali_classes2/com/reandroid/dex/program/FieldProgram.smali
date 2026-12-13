.class public interface abstract Lcom/reandroid/dex/program/FieldProgram;
.super Ljava/lang/Object;
.source "FieldProgram.java"

# interfaces
.implements Lcom/reandroid/dex/program/MemberProgram;


# virtual methods
.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 1

    .line 35
    sget-object v0, Ljava/lang/annotation/ElementType;->FIELD:Ljava/lang/annotation/ElementType;

    return-object v0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/FieldKey;
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/MemberKey;
    .locals 1

    .line 24
    invoke-interface {p0}, Lcom/reandroid/dex/program/FieldProgram;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 1

    .line 24
    invoke-interface {p0}, Lcom/reandroid/dex/program/FieldProgram;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    return-object v0
.end method

.method public abstract getStaticValue()Lcom/reandroid/dex/key/Key;
.end method

.method public isEnum()Z
    .locals 2

    .line 31
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->ENUM:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/FieldProgram;->getAccessFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result v0

    return v0
.end method

.method public isInstance()Z
    .locals 1

    .line 38
    invoke-interface {p0}, Lcom/reandroid/dex/program/FieldProgram;->isStatic()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
