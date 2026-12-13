.class public interface abstract Lcom/reandroid/dex/program/MethodProgram;
.super Ljava/lang/Object;
.source "MethodProgram.java"

# interfaces
.implements Lcom/reandroid/dex/program/MemberProgram;


# virtual methods
.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 1

    .line 33
    sget-object v0, Ljava/lang/annotation/ElementType;->METHOD:Ljava/lang/annotation/ElementType;

    return-object v0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/MemberKey;
    .locals 1

    .line 25
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    return-object v0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/MethodKey;
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 1

    .line 25
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    return-object v0
.end method

.method public getLocalRegistersCount()I
    .locals 2

    .line 53
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getRegistersCount()I

    move-result v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getParameterRegistersCount()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method public abstract getParameter(I)Lcom/reandroid/dex/program/MethodParameter;
.end method

.method public abstract getParameterRegistersCount()I
.end method

.method public abstract getParameters()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/MethodParameter;",
            ">;"
        }
    .end annotation
.end method

.method public getParametersCount()I
    .locals 1

    .line 36
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getProtoKey()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 38
    invoke-virtual {v0}, Lcom/reandroid/dex/key/ProtoKey;->getParametersCount()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public getProtoKey()Lcom/reandroid/dex/key/ProtoKey;
    .locals 1

    .line 43
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getKey()Lcom/reandroid/dex/key/MethodKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 45
    invoke-virtual {v0}, Lcom/reandroid/dex/key/MethodKey;->getType()Lcom/reandroid/dex/key/ProtoKey;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract getRegistersCount()I
.end method

.method public isBridge()Z
    .locals 2

    .line 60
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->BRIDGE:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getAccessFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result v0

    return v0
.end method

.method public isConstructor()Z
    .locals 2

    .line 57
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->CONSTRUCTOR:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getAccessFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result v0

    return v0
.end method

.method public isDirect()Z
    .locals 1

    .line 63
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->isConstructor()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->isStatic()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->isPrivate()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public isVarArgs()Z
    .locals 2

    .line 69
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->VARARGS:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->getAccessFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result v0

    return v0
.end method

.method public isVirtual()Z
    .locals 1

    .line 66
    invoke-interface {p0}, Lcom/reandroid/dex/program/MethodProgram;->isDirect()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
