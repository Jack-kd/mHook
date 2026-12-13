.class public interface abstract Lcom/reandroid/arsc/value/Value;
.super Ljava/lang/Object;
.source "Value.java"


# virtual methods
.method public abstract getData()I
.end method

.method public abstract getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;
.end method

.method public abstract getParentChunk()Lcom/reandroid/arsc/chunk/ParentChunk;
.end method

.method public getValueAsColor()Lcom/reandroid/graphics/AndroidColor;
    .locals 2

    .line 41
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 42
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ValueType;->isColor()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 45
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getData()I

    move-result v1

    invoke-static {v0, v1}, Lcom/reandroid/arsc/coder/ValueCoder;->decode(Lcom/reandroid/arsc/value/ValueType;I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/graphics/AndroidColor;->decode(Ljava/lang/String;)Lcom/reandroid/graphics/AndroidColor;

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getValueAsFloat()Ljava/lang/Float;
    .locals 2

    .line 70
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    .line 71
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->FLOAT:Lcom/reandroid/arsc/value/ValueType;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 74
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getData()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0
.end method

.method public getValueAsInteger()Ljava/lang/Integer;
    .locals 2

    .line 80
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    .line 81
    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    if-eq v0, v1, :cond_1

    sget-object v1, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return-object v0

    .line 82
    :cond_1
    :goto_0
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getData()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getValueAsReference()Lcom/reandroid/arsc/model/ResourceEntry;
    .locals 4

    .line 51
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 52
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ValueType;->isReference()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 55
    :cond_0
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getPackageBlock()Lcom/reandroid/arsc/chunk/PackageBlock;

    move-result-object v0

    if-nez v0, :cond_1

    return-object v1

    .line 59
    :cond_1
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getData()I

    move-result v1

    .line 60
    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/PackageBlock;->getResource(I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v2

    if-nez v2, :cond_2

    .line 62
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/PackageBlock;->getTableBlock()Lcom/reandroid/arsc/chunk/TableBlock;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 64
    invoke-virtual {v3, v0, v1}, Lcom/reandroid/arsc/chunk/TableBlock;->getResource(Lcom/reandroid/arsc/chunk/PackageBlock;I)Lcom/reandroid/arsc/model/ResourceEntry;

    move-result-object v0

    return-object v0

    :cond_2
    return-object v2

    :cond_3
    :goto_0
    return-object v1
.end method

.method public getValueAsResourceId()I
    .locals 1

    .line 93
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getValueType()Lcom/reandroid/arsc/value/ValueType;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 94
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/ValueType;->isReference()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    invoke-interface {p0}, Lcom/reandroid/arsc/value/Value;->getData()I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public abstract getValueAsString()Ljava/lang/String;
.end method

.method public abstract getValueType()Lcom/reandroid/arsc/value/ValueType;
.end method

.method public abstract setData(I)V
.end method

.method public setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V
    .locals 0

    .line 37
    invoke-interface {p0, p2}, Lcom/reandroid/arsc/value/Value;->setData(I)V

    .line 38
    invoke-interface {p0, p1}, Lcom/reandroid/arsc/value/Value;->setValueType(Lcom/reandroid/arsc/value/ValueType;)V

    return-void
.end method

.method public abstract setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V
.end method

.method public setValue(Lcom/reandroid/graphics/AndroidColor;)V
    .locals 0

    .line 48
    invoke-virtual {p1}, Lcom/reandroid/graphics/AndroidColor;->toHexString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/reandroid/arsc/coder/ValueCoder;->encode(Ljava/lang/String;)Lcom/reandroid/arsc/coder/EncodeResult;

    move-result-object p1

    invoke-interface {p0, p1}, Lcom/reandroid/arsc/value/Value;->setValue(Lcom/reandroid/arsc/coder/EncodeResult;)V

    return-void
.end method

.method public setValueAsDecimal(I)V
    .locals 1

    .line 87
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->DEC:Lcom/reandroid/arsc/value/ValueType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/arsc/value/Value;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public setValueAsFloat(F)V
    .locals 1

    .line 77
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->FLOAT:Lcom/reandroid/arsc/value/ValueType;

    invoke-static {p1}, Ljava/lang/Float;->floatToIntBits(F)I

    move-result p1

    invoke-interface {p0, v0, p1}, Lcom/reandroid/arsc/value/Value;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public setValueAsHex(I)V
    .locals 1

    .line 90
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->HEX:Lcom/reandroid/arsc/value/ValueType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/arsc/value/Value;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public setValueAsResourceAttributeId(I)V
    .locals 1

    .line 103
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->ATTRIBUTE:Lcom/reandroid/arsc/value/ValueType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/arsc/value/Value;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public setValueAsResourceId(I)V
    .locals 1

    .line 100
    sget-object v0, Lcom/reandroid/arsc/value/ValueType;->REFERENCE:Lcom/reandroid/arsc/value/ValueType;

    invoke-interface {p0, v0, p1}, Lcom/reandroid/arsc/value/Value;->setTypeAndData(Lcom/reandroid/arsc/value/ValueType;I)V

    return-void
.end method

.method public abstract setValueAsString(Ljava/lang/String;)V
.end method

.method public abstract setValueType(Lcom/reandroid/arsc/value/ValueType;)V
.end method
