.class public abstract Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;
.super Lcom/reandroid/dex/smali/model/Smali;
.source "SmaliSwitchEntry.java"


# instance fields
.field private final label:Lcom/reandroid/dex/smali/model/SmaliLabel;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/Smali;-><init>()V

    .line 26
    new-instance v0, Lcom/reandroid/dex/smali/model/SmaliLabel;

    invoke-direct {v0}, Lcom/reandroid/dex/smali/model/SmaliLabel;-><init>()V

    iput-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->label:Lcom/reandroid/dex/smali/model/SmaliLabel;

    .line 27
    invoke-virtual {v0, p0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->setParent(Lcom/reandroid/dex/smali/model/Smali;)V

    return-void
.end method


# virtual methods
.method public getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;
    .locals 1

    .line 31
    iget-object v0, p0, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->label:Lcom/reandroid/dex/smali/model/SmaliLabel;

    return-object v0
.end method

.method public getPayload()Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/smali/model/SmaliSwitchPayload<",
            "*>;"
        }
    .end annotation

    .line 56
    const-class v0, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->getParentInstance(Ljava/lang/Class;)Lcom/reandroid/dex/smali/model/Smali;

    move-result-object v0

    invoke-static {v0}, Lcom/reandroid/utils/ObjectsUtil;->cast(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;

    return-object v0
.end method

.method public getRelativeOffset()Ljava/lang/Integer;
    .locals 2

    .line 36
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->getSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 38
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->getTargetInstruction()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 40
    invoke-virtual {v1}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getAddress()I

    move-result v1

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliInstruction;->getAddress()I

    move-result v0

    sub-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 1

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->getPayload()Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 51
    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliSwitchPayload;->getSwitch()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/smali/model/SmaliInstruction;
    .locals 1

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliSwitchEntry;->getLabel()Lcom/reandroid/dex/smali/model/SmaliLabel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/smali/model/SmaliLabel;->getTargetInstruction()Lcom/reandroid/dex/smali/model/SmaliInstruction;

    move-result-object v0

    return-object v0
.end method
