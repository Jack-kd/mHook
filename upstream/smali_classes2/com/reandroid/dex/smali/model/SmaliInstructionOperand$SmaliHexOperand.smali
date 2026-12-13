.class public Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;
.super Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
.source "SmaliInstructionOperand.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SmaliHexOperand"
.end annotation


# instance fields
.field private valueNumber:Lcom/reandroid/dex/smali/model/SmaliValueNumber;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 96
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;-><init>()V

    .line 97
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliValueInteger;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliValueInteger;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->valueNumber:Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    return-void
.end method

.method private validate(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;I)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;",
            "Lcom/reandroid/dex/smali/SmaliReader;",
            "I)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_d

    .line 143
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE:Lcom/reandroid/dex/ins/Opcode;

    if-ne p1, v0, :cond_0

    goto/16 :goto_1

    .line 146
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueAsLong()J

    move-result-wide v0

    const-wide/16 v2, -0x8

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1

    const-wide/16 v2, 0x7

    cmp-long v2, v0, v2

    if-gtz v2, :cond_1

    goto/16 :goto_1

    .line 150
    :cond_1
    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_4:Lcom/reandroid/dex/ins/Opcode;

    const-string v3, " Invalid literal value: "

    if-eq p1, v2, :cond_c

    .line 152
    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_16:Lcom/reandroid/dex/ins/Opcode;

    const-string v4, " "

    const-wide/16 v5, 0x0

    if-eq p1, v2, :cond_a

    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_16:Lcom/reandroid/dex/ins/Opcode;

    if-ne p1, v2, :cond_2

    goto/16 :goto_0

    .line 158
    :cond_2
    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_HIGH16:Lcom/reandroid/dex/ins/Opcode;

    const-wide/32 v7, 0x7fffffff

    const-string v9, " cannot fit into an int"

    const-wide/32 v10, -0x80000000

    if-ne p1, v2, :cond_5

    const-wide/32 v2, 0xffff

    and-long/2addr v2, v0

    cmp-long p1, v2, v5

    if-nez p1, :cond_4

    cmp-long p1, v0, v10

    if-ltz p1, :cond_3

    cmp-long p1, v0, v7

    if-gtz p1, :cond_3

    goto/16 :goto_1

    .line 164
    :cond_3
    new-instance p1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 160
    :cond_4
    new-instance p1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "Invalid literal value: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ". Low 16 bits must be zeroed out"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 166
    :cond_5
    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_HIGH16:Lcom/reandroid/dex/ins/Opcode;

    if-ne p1, v2, :cond_7

    const-wide v7, 0xffffffffffffL

    and-long/2addr v7, v0

    cmp-long p1, v7, v5

    if-nez p1, :cond_6

    goto/16 :goto_1

    .line 168
    :cond_6
    new-instance p1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ". Low 48 bits must be zeroed out"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 171
    :cond_7
    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST:Lcom/reandroid/dex/ins/Opcode;

    if-eq p1, v2, :cond_8

    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_WIDE_32:Lcom/reandroid/dex/ins/Opcode;

    if-ne p1, v2, :cond_d

    :cond_8
    cmp-long p1, v0, v10

    if-ltz p1, :cond_9

    cmp-long p1, v0, v7

    if-gtz p1, :cond_9

    goto/16 :goto_1

    .line 173
    :cond_9
    new-instance p1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a
    :goto_0
    const-wide/32 v2, -0x10000

    and-long/2addr v2, v0

    cmp-long p1, v2, v5

    if-eqz p1, :cond_d

    const-wide/16 v2, -0x8000

    cmp-long p1, v0, v2

    if-ltz p1, :cond_b

    const-wide/16 v2, 0x7fff

    cmp-long p1, v0, v2

    if-gtz p1, :cond_b

    goto :goto_1

    .line 155
    :cond_b
    new-instance p1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " cannot fit into a short"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 151
    :cond_c
    new-instance p1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Lcom/reandroid/dex/smali/SmaliReader;->getOrigin(I)Lcom/reandroid/common/Origin;

    move-result-object p2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, ". Must be between -8 and 7, inclusive."

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_d
    :goto_1
    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendOptional(Lcom/reandroid/dex/smali/SmaliFormat;)Z

    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    if-ne p0, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    if-eqz p1, :cond_2

    .line 182
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 185
    :cond_1
    check-cast p1, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    .line 186
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object v0

    invoke-virtual {p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/reandroid/utils/ObjectsUtil;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getOperandType()Lcom/reandroid/dex/common/OperandType;
    .locals 1

    .line 121
    sget-object v0, Lcom/reandroid/dex/common/OperandType;->HEX:Lcom/reandroid/dex/common/OperandType;

    return-object v0
.end method

.method public getValueAsLong()J
    .locals 2

    .line 116
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->getValueAsLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
            "*>;"
        }
    .end annotation

    .line 105
    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->valueNumber:Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    .line 190
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueNumber()Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->hash(Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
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

    .line 135
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    .line 136
    invoke-virtual {p2}, Lcom/reandroid/dex/smali/SmaliReader;->position()I

    move-result v0

    .line 137
    invoke-static {p2}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->createNumber(Lcom/reandroid/dex/smali/SmaliReader;)Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object v1

    .line 138
    invoke-virtual {p0, v1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->setNumberValue(Lcom/reandroid/dex/smali/model/SmaliValueNumber;)V

    .line 139
    invoke-virtual {v1, p2}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->parse(Lcom/reandroid/dex/smali/SmaliReader;)V

    .line 140
    invoke-direct {p0, p1, p2, v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->validate(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;I)V

    return-void
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 131
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->parse(Lcom/reandroid/dex/ins/Opcode;Lcom/reandroid/dex/smali/SmaliReader;)V

    return-void
.end method

.method public setNumber(Ljava/lang/Number;)V
    .locals 0

    .line 101
    invoke-static {p1}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->createFor(Ljava/lang/Number;)Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->setNumberValue(Lcom/reandroid/dex/smali/model/SmaliValueNumber;)V

    return-void
.end method

.method public setNumberValue(Lcom/reandroid/dex/smali/model/SmaliValueNumber;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/reandroid/dex/smali/model/SmaliValueNumber<",
            "*>;)V"
        }
    .end annotation

    .line 108
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->valueNumber:Lcom/reandroid/dex/smali/model/SmaliValueNumber;

    if-eqz p1, :cond_0

    .line 110
    invoke-virtual {p1, p0}, Lcom/reandroid/dex/smali/model/SmaliValueNumber;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    :cond_0
    return-void
.end method
