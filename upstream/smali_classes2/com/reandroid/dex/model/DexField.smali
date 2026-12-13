.class public Lcom/reandroid/dex/model/DexField;
.super Lcom/reandroid/dex/model/DexDeclaration;
.source "DexField.java"

# interfaces
.implements Lcom/reandroid/dex/program/FieldProgram;


# instance fields
.field private final dexClass:Lcom/reandroid/dex/model/DexClass;

.field private final fieldDef:Lcom/reandroid/dex/data/FieldDef;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/model/DexClass;Lcom/reandroid/dex/data/FieldDef;)V
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexDeclaration;-><init>()V

    .line 35
    iput-object p1, p0, Lcom/reandroid/dex/model/DexField;->dexClass:Lcom/reandroid/dex/model/DexClass;

    .line 36
    iput-object p2, p0, Lcom/reandroid/dex/model/DexField;->fieldDef:Lcom/reandroid/dex/data/FieldDef;

    return-void
.end method

.method private resolveValueFromStaticConstructor()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 5

    .line 99
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getDexClass()Lcom/reandroid/dex/model/DexClass;

    move-result-object v0

    .line 100
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexClass;->getStaticConstructor()Lcom/reandroid/dex/model/DexMethod;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 104
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexMethod;->getInstructions()Ljava/util/Iterator;

    move-result-object v0

    .line 105
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v2

    .line 106
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 107
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/model/DexInstruction;

    .line 108
    invoke-virtual {v3}, Lcom/reandroid/dex/model/DexInstruction;->getKeyAsField()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/reandroid/dex/key/FieldKey;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_0

    .line 111
    :cond_1
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->SPUT:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v3, v0}, Lcom/reandroid/dex/model/DexInstruction;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v0

    if-nez v0, :cond_2

    return-object v1

    .line 114
    :cond_2
    invoke-virtual {v3}, Lcom/reandroid/dex/model/DexInstruction;->getRegister()I

    move-result v0

    invoke-virtual {v3, v0}, Lcom/reandroid/dex/model/DexInstruction;->getPreviousSetter(I)Lcom/reandroid/dex/model/DexInstruction;

    move-result-object v0

    if-nez v0, :cond_3

    return-object v1

    .line 118
    :cond_3
    invoke-virtual {v0}, Lcom/reandroid/dex/model/DexInstruction;->getAsIntegerReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    return-object v0

    :cond_4
    return-object v1
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 147
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getDefinition()Lcom/reandroid/dex/data/FieldDef;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/FieldDef;->append(Lcom/reandroid/dex/smali/SmaliWriter;)V

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    if-eqz p1, :cond_2

    .line 155
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 158
    :cond_1
    check-cast p1, Lcom/reandroid/dex/model/DexField;

    .line 159
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getId()Lcom/reandroid/dex/id/FieldId;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/model/DexField;->getId()Lcom/reandroid/dex/id/FieldId;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/reandroid/dex/id/FieldId;->equals(Lcom/reandroid/dex/id/FieldId;Lcom/reandroid/dex/id/FieldId;)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic getDefinition()Lcom/reandroid/dex/common/IdDefinition;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getDefinition()Lcom/reandroid/dex/data/FieldDef;

    move-result-object v0

    return-object v0
.end method

.method public getDefinition()Lcom/reandroid/dex/data/FieldDef;
    .locals 1

    .line 137
    iget-object v0, p0, Lcom/reandroid/dex/model/DexField;->fieldDef:Lcom/reandroid/dex/data/FieldDef;

    return-object v0
.end method

.method public getDexClass()Lcom/reandroid/dex/model/DexClass;
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/reandroid/dex/model/DexField;->dexClass:Lcom/reandroid/dex/model/DexClass;

    return-object v0
.end method

.method public getHiddenApiFlagsValue()I
    .locals 1

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getDefinition()Lcom/reandroid/dex/data/FieldDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/FieldDef;->getHiddenApiFlagsValue()I

    move-result v0

    return v0
.end method

.method public getId()Lcom/reandroid/dex/id/FieldId;
    .locals 1

    .line 129
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getDefinition()Lcom/reandroid/dex/data/FieldDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/FieldDef;->getId()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/FieldId;

    return-object v0
.end method

.method public bridge synthetic getId()Lcom/reandroid/dex/id/IdItem;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getId()Lcom/reandroid/dex/id/FieldId;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Lcom/reandroid/dex/key/FieldKey;
    .locals 1

    .line 125
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getId()Lcom/reandroid/dex/id/FieldId;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/id/FieldId;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/MemberKey;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getId()Lcom/reandroid/dex/id/FieldId;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/id/FieldId;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getStaticIntegerValue()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 1

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->isStatic()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 90
    invoke-direct {p0}, Lcom/reandroid/dex/model/DexField;->resolveValueFromStaticConstructor()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    if-nez v0, :cond_0

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getStaticValueIntegerReference()Lcom/reandroid/arsc/item/IntegerReference;

    move-result-object v0

    :cond_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStaticValue()Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getDefinition()Lcom/reandroid/dex/data/FieldDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/FieldDef;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    return-object v0
.end method

.method public getStaticValueIntegerReference()Lcom/reandroid/arsc/item/IntegerReference;
    .locals 1

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getStaticValue()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    instance-of v0, v0, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 69
    :cond_0
    new-instance v0, Lcom/reandroid/dex/model/DexField$1;

    invoke-direct {v0, p0, p0}, Lcom/reandroid/dex/model/DexField$1;-><init>(Lcom/reandroid/dex/model/DexField;Lcom/reandroid/dex/model/DexField;)V

    return-object v0
.end method

.method public removeSelf()V
    .locals 1

    .line 142
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getDefinition()Lcom/reandroid/dex/data/FieldDef;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/data/FieldDef;->removeSelf()V

    return-void
.end method

.method public setHiddenApiFlagsValue(I)V
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getDefinition()Lcom/reandroid/dex/data/FieldDef;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/FieldDef;->setHiddenApiFlagsValue(I)V

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 1

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getId()Lcom/reandroid/dex/id/FieldId;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/id/FieldId;->setName(Ljava/lang/String;)V

    return-void
.end method

.method public setStaticValue(Lcom/reandroid/dex/key/Key;)V
    .locals 1

    .line 61
    invoke-virtual {p0}, Lcom/reandroid/dex/model/DexField;->getDefinition()Lcom/reandroid/dex/data/FieldDef;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/data/FieldDef;->setStaticValue(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method
