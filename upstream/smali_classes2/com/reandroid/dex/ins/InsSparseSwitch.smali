.class public Lcom/reandroid/dex/ins/InsSparseSwitch;
.super Lcom/reandroid/dex/ins/InsSwitch;
.source "InsSparseSwitch.java"


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/InsSwitch;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method


# virtual methods
.method getLabelPrefix()Ljava/lang/String;
    .locals 1

    .line 45
    const-string v0, ":sswitch_data_"

    return-object v0
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 1

    .line 41
    sget-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->S_SWITCH_DATA:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object v0
.end method

.method public getPayload()Lcom/reandroid/dex/ins/InsSparseSwitchData;
    .locals 1

    .line 28
    invoke-super {p0}, Lcom/reandroid/dex/ins/InsSwitch;->getPayload()Lcom/reandroid/dex/ins/InsSwitchPayload;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/InsSparseSwitchData;

    return-object v0
.end method

.method public bridge synthetic getPayload()Lcom/reandroid/dex/ins/InsSwitchPayload;
    .locals 1

    .line 20
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitch;->getPayload()Lcom/reandroid/dex/ins/InsSparseSwitchData;

    move-result-object v0

    return-object v0
.end method

.method public getPayloadOpcode()Lcom/reandroid/dex/ins/Opcode;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "Lcom/reandroid/dex/ins/InsSparseSwitchData;",
            ">;"
        }
    .end annotation

    .line 32
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->SPARSE_SWITCH_PAYLOAD:Lcom/reandroid/dex/ins/Opcode;

    return-object v0
.end method

.method public setTargetAddress(I)V
    .locals 1

    .line 37
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsSparseSwitch;->getAddress()I

    move-result v0

    sub-int/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/ins/InsSparseSwitch;->setData(I)V

    return-void
.end method
