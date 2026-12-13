.class public abstract Lcom/reandroid/dex/smali/model/SmaliDebugElement;
.super Lcom/reandroid/dex/smali/model/SmaliDebug;
.source "SmaliDebugElement.java"

# interfaces
.implements Lcom/reandroid/dex/debug/DebugElement;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliDebug;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract getDebugElementType()Lcom/reandroid/dex/debug/DebugElementType;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/debug/DebugElementType<",
            "*>;"
        }
    .end annotation
.end method

.method public getLabelType()Lcom/reandroid/dex/program/InstructionLabelType;
    .locals 1

    .line 33
    sget-object v0, Lcom/reandroid/dex/program/InstructionLabelType;->DEBUG:Lcom/reandroid/dex/program/InstructionLabelType;

    return-object v0
.end method

.method public getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;
    .locals 1

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliDebugElement;->getDebugElementType()Lcom/reandroid/dex/debug/DebugElementType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/debug/DebugElementType;->getSmaliDirective()Lcom/reandroid/dex/smali/SmaliDirective;

    move-result-object v0

    return-object v0
.end method

.method public getTargetInstruction()Lcom/reandroid/dex/program/Instruction;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method
