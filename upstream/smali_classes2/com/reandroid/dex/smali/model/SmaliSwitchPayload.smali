.class public abstract Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;
.super Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;
.source "SmaliSwitchPayload.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;",
        ">",
        "Lcom/reandroid/dex/smali/model/SmaliInstructionPayload<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private switchInstruction:Lcom/reandroid/dex/smali/model/SmaliInstruction;


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/reandroid/dex/smali/model/SmaliInstructionPayload;-><init>(Lcom/reandroid/dex/smali/model/SmaliInstructionOperand;)V

    return-void
.end method

.method private findSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 8

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v0

    .line 45
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->getCodeSet()Lcom/reandroid/dex/smali/model/SmaliCodeSet;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 47
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->getAddress()I

    move-result v3

    .line 48
    invoke-virtual {v1, p0}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->indexOf(Lcom/reandroid/dex/smali/model/Smali;)I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    .line 49
    invoke-virtual {v1, v4}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->reversedIterator(I)Ljava/util/Iterator;

    move-result-object v4

    .line 50
    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 51
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/reandroid/dex/smali/model/SmaliCode;

    .line 52
    instance-of v6, v5, Lcom/reandroid/dex/smali/model/SmaliLabel;

    if-nez v6, :cond_1

    return-object v2

    .line 55
    :cond_1
    check-cast v5, Lcom/reandroid/dex/smali/model/SmaliLabel;

    .line 56
    invoke-virtual {v5}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getAddress()I

    move-result v6

    if-ne v3, v6, :cond_0

    .line 57
    invoke-virtual {v1, v5}, Lcom/reandroid/dex/smali/model/SmaliCodeSet;->getInstructions(Lcom/reandroid/dex/smali/model/SmaliLabel;)Ljava/util/Iterator;

    move-result-object v5

    .line 58
    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    .line 59
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/reandroid/dex/smali/model/SmaliInstruction;

    .line 60
    invoke-virtual {v6}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getOpcode()Lcom/reandroid/dex/ins/Opcode;

    move-result-object v7

    if-ne v0, v7, :cond_2

    return-object v6

    :cond_3
    return-object v2
.end method


# virtual methods
.method public getSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->switchInstruction:Lcom/reandroid/dex/smali/model/SmaliInstruction;

    if-nez v0, :cond_0

    .line 35
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->findSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object v0

    .line 36
    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->switchInstruction:Lcom/reandroid/dex/smali/model/SmaliInstruction;

    :cond_0
    return-object v0
.end method

.method public abstract getSwitchOpcode()Lcom/reandroid/dex/ins/Opcode;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/ins/Opcode<",
            "*>;"
        }
    .end annotation
.end method

.method public setSwitch(Lcom/reandroid/dex/smali/model/SmaliInstruction;)V
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->switchInstruction:Lcom/reandroid/dex/smali/model/SmaliInstruction;

    return-void
.end method
