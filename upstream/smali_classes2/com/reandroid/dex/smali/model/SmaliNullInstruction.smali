.class public Lcom/reandroid/dex/smali/model/SmaliNullInstruction;
.super Lcom/reandroid/dex/smali/model/SmaliInstruction;
.source "SmaliNullInstruction.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;-><init>()V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method

.method public getCodeUnits()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation

    .line 37
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->NOP:Lcom/reandroid/dex/ins/Opcode;

    return-object v0
.end method

.method public getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
    .locals 1

    .line 45
    sget-object v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->NO_OPERAND:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    return-object v0
.end method

.method public getRegisterSet()Lcom/reandroid/dex/smali/model/SmaliRegisterSet;
    .locals 1

    .line 41
    sget-object v0, Lcom/reandroid/dex/smali/model/SmaliRegisterSet;->NO_REGISTER_SET:Lcom/reandroid/dex/smali/model/SmaliRegisterSet;

    return-object v0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    return-void
.end method
