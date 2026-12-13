.class public Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;
.super Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;
.source "SmaliPayloadSparseSwitch.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliSwitchPayload<",
        "Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 26
    sget-object v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;->NO_OPERAND:Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;-><init>(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V

    return-void
.end method


# virtual methods
.method bridge synthetic createEntry()Lcom/reandroid/dex/smali/model/Smali;
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;->createEntry()Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;

    move-result-object v0

    return-object v0
.end method

.method createEntry()Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;
    .locals 1

    .line 53
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliSparseSwitchEntry;-><init>()V

    return-object v0
.end method

.method public getCodeUnits()I
    .locals 1

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadSparseSwitch;->getCount()I

    move-result v0

    mul-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0x4

    .line 40
    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsSparseSwitchData;",
            ">;"
        }
    .end annotation

    .line 49
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    return-object v0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 1

    .line 45
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->SPARSE_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object v0
.end method

.method public getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsSparseSwitch;",
            ">;"
        }
    .end annotation

    .line 31
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH:Lcom/reandroid/dex/ins/Opcode;

    return-object v0
.end method
