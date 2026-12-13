.class public Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;
.super Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;
.source "SmaliPayloadPackedSwitch.java"

# interfaces
.implements Lcom/reandroid/dex/smali/SmaliRegion;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/smali/model/SmaliSwitchPayload<",
        "Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;",
        ">;",
        "Lcom/reandroid/dex/smali/SmaliRegion;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;-><init>()V

    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;-><init>(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V

    return-void
.end method


# virtual methods
.method bridge synthetic createEntry()Lcom/reandroid/dex/smali/model/Smali;
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->createEntry()Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;

    move-result-object v0

    return-object v0
.end method

.method createEntry()Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;
    .locals 1

    .line 62
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliPackedSwitchEntry;-><init>()V

    return-object v0
.end method

.method public getCodeUnits()I
    .locals 1

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->getEntries()Lcom/reandroid/dex/smali/model/SmaliSet;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliSet;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0x4

    add-int/lit8 v0, v0, 0x8

    .line 48
    div-int/lit8 v0, v0, 0x2

    return v0
.end method

.method public getFirstKey()I
    .locals 2

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->getValueAsLong()J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public getOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsPackedSwitchData;",
            ">;"
        }
    .end annotation

    .line 58
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->PACKED_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    return-object v0
.end method

.method public getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;
    .locals 1

    .line 53
    invoke-super {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    return-object v0
.end method

.method public bridge synthetic getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    move-result-object v0

    return-object v0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 1

    .line 67
    sget-object v0, Lcom/reandroid/dex/smali/SmaliDirective;->PACKED_SWITCH:Lcom/reandroid/dex/smali/SmaliDirective;

    return-object v0
.end method

.method public getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsPackedSwitch;",
            ">;"
        }
    .end annotation

    .line 39
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->PACKED_SWITCH:Lcom/reandroid/dex/ins/Opcode;

    return-object v0
.end method

.method public setFirstKey(I)V
    .locals 1

    .line 34
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliPayloadPackedSwitch;->getOperand()Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionOperand$SmaliHexOperand;->setNumber(Ljava/lang/Number;)V

    return-void
.end method
