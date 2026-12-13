.class public interface abstract Lcom/reandroid/dex/program/ClassProgram;
.super Ljava/lang/Object;
.source "ClassProgram.java"

# interfaces
.implements Lcom/reandroid/dex/program/AccessibleProgram;


# virtual methods
.method public declaredFields()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/FieldProgram;",
            ">;"
        }
    .end annotation

    .line 39
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getInstanceFields()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public declaredMethods()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/MethodProgram;",
            ">;"
        }
    .end annotation

    .line 69
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getDirectMethods()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public getDeclaredFields()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/FieldProgram;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 44
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->declaredFields()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public getDeclaredFieldsCount()I
    .locals 2

    .line 53
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getStaticFieldsCount()I

    move-result v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getInstanceFieldsCount()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getDeclaredMethods()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/MethodProgram;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 74
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->declaredMethods()Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public getDeclaredMethodsCount()I
    .locals 2

    .line 83
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getDirectMethodsCount()I

    move-result v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getVirtualMethodsCount()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public abstract getDirectMethods()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/MethodProgram;",
            ">;"
        }
    .end annotation
.end method

.method public getDirectMethodsCount()I
    .locals 1

    .line 77
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getDirectMethods()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result v0

    return v0
.end method

.method public getElementType()Ljava/lang/annotation/ElementType;
    .locals 1

    .line 97
    sget-object v0, Ljava/lang/annotation/ElementType;->TYPE:Ljava/lang/annotation/ElementType;

    return-object v0
.end method

.method public abstract getInstanceFields()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/FieldProgram;",
            ">;"
        }
    .end annotation
.end method

.method public getInstanceFieldsCount()I
    .locals 1

    .line 50
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getInstanceFields()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result v0

    return v0
.end method

.method public abstract getInterfacesKey()Lcom/reandroid/dex/key/TypeListKey;
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 1

    .line 27
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    return-object v0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/TypeKey;
.end method

.method public abstract getSourceFileName()Ljava/lang/String;
.end method

.method public abstract getStaticFields()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/FieldProgram;",
            ">;"
        }
    .end annotation
.end method

.method public getStaticFieldsCount()I
    .locals 1

    .line 47
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result v0

    return v0
.end method

.method public abstract getSuperClassKey()Lcom/reandroid/dex/key/TypeKey;
.end method

.method public abstract getVirtualMethods()Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/program/MethodProgram;",
            ">;"
        }
    .end annotation
.end method

.method public getVirtualMethodsCount()I
    .locals 1

    .line 80
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/collection/CollectionUtil;->count(Ljava/util/Iterator;)I

    move-result v0

    return v0
.end method

.method public hasDeclaredFields()Z
    .locals 1

    .line 62
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->hasStaticFields()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->hasInstanceFields()Z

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

.method public hasDeclaredMethods()Z
    .locals 1

    .line 92
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->hasDirectMethods()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->hasVirtualMethods()Z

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

.method public hasDirectMethods()Z
    .locals 1

    .line 86
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getDirectMethods()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public hasInstanceFields()Z
    .locals 1

    .line 59
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getInstanceFields()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public hasStaticFields()Z
    .locals 1

    .line 56
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getStaticFields()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public hasVirtualMethods()Z
    .locals 1

    .line 89
    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getVirtualMethods()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    return v0
.end method

.method public isAnnotation()Z
    .locals 2

    .line 107
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->ANNOTATION:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getAccessFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result v0

    return v0
.end method

.method public isEnum()Z
    .locals 2

    .line 104
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->ENUM:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getAccessFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result v0

    return v0
.end method

.method public isInterface()Z
    .locals 2

    .line 101
    sget-object v0, Lcom/reandroid/dex/common/AccessFlag;->INTERFACE:Lcom/reandroid/dex/common/AccessFlag;

    invoke-interface {p0}, Lcom/reandroid/dex/program/ClassProgram;->getAccessFlagsValue()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/common/AccessFlag;->isSet(I)Z

    move-result v0

    return v0
.end method
