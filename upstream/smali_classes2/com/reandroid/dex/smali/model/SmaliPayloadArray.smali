.class public Lcom/reandroid/dex/smali/model/SmaliPayloadArray;
.super Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;
.source "SmaliPayloadArray.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliInstructionPayload<",
        "Lcom/reandroid/dex/smali/model/SmaliValueX;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;-><init>(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V

    return-void
.end method


# virtual methods
.method public addEntry(Lcom/reandroid/dex/key/PrimitiveKey;)V
    .locals 1

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->newEntry()Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliValueX;

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliValueX;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public addEntryKeys(Ljava/util/Iterator;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/key/PrimitiveKey;",
            ">;)V"
        }
    .end annotation

    .line 33
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 34
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/PrimitiveKey;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->addEntry(Lcom/reandroid/dex/key/PrimitiveKey;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method bridge synthetic createEntry()Lcom/reandroid/dex/smali/model/Smali;
    .locals 1

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->createEntry()Lcom/reandroid/dex/smali/model/SmaliValueX;

    move-result-object v0

    return-object v0
.end method

.method createEntry()Lcom/reandroid/dex/smali/model/SmaliValueX;
    .locals 2

    .line 91
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueX;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliValueX;-><init>()V

    .line 92
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/smali/model/SmaliValueX;->setWidth(I)V

    return-object v0
.end method

.method public getCodeUnits()I
    .locals 2

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->getCount()I

    move-result v0

    .line 69
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->getWidth()I

    move-result v1

    mul-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x8

    .line 76
    rem-int/lit8 v0, v1, 0x2

    rsub-int/lit8 v0, v0, 0x2

    rem-int/lit8 v0, v0, 0x2

    add-int/2addr v1, v0

    .line 79
    div-int/lit8 v1, v1, 0x2

    return v1
.end method

.method public getOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsArrayData;",
            ">;"
        }
    .end annotation

    .line 87
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->ARRAY_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    return-object v0
.end method

.method public getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;
    .locals 1

    .line 51
    invoke-super {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;

    return-object v0
.end method

.method public bridge synthetic getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
    .locals 1

    .line 26
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;

    move-result-object v0

    return-object v0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 1

    .line 83
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->ARRAY_DATA:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object v0
.end method

.method public getValuesAsLong()[J
    .locals 6

    .line 41
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object v0

    .line 42
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliSet;->size()I

    move-result v1

    .line 43
    new-array v2, v1, [J

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 45
    invoke-virtual {v0, v3}, Lcom/reandroid/dex/smali/model/SmaliSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v4

    check-cast v4, Lcom/reandroid/dex/smali/model/SmaliValueX;

    invoke-virtual {v4}, Lcom/reandroid/dex/smali/model/SmaliValueX;->getValueAsLong()J

    move-result-wide v4

    aput-wide v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method public getWidth()I
    .locals 1

    .line 55
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;->getNumber()I

    move-result v0

    return v0
.end method

.method parseOperand(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 98
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->skipWhitespacesOrComment()Z

    .line 99
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 100
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;

    move-result-object v1

    .line 101
    invoke-virtual {v1, p1, p2}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;->parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 102
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;->getNumber()I

    move-result p1

    if-ltz p1, :cond_0

    const/16 v1, 0x8

    if-gt p1, v1, :cond_0

    return-void

    .line 105
    :cond_0
    invoke-virtual {p2, v0}, Lcom/reandroid/dex/smali/SmaliReader;->position(I)V

    .line 106
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Array width out of range (0 .. 8) : \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\'"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1, p2}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0
.end method

.method public setWidth(I)V
    .locals 4

    .line 58
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliDecimalOperand;->setNumber(I)V

    .line 59
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadArray;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object v0

    .line 60
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliSet;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 62
    invoke-virtual {v0, v2}, Lcom/reandroid/dex/smali/model/SmaliSet;->get(I)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v3

    check-cast v3, Lcom/reandroid/dex/smali/model/SmaliValueX;

    invoke-virtual {v3, p1}, Lcom/reandroid/dex/smali/model/SmaliValueX;->setWidth(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
