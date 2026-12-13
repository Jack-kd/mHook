.class public Lcom/reandroid/dex/reference/InsIdSectionReference;
.super Lcom/reandroid/dex/reference/IdSectionReference;
.source "InsIdSectionReference.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/reference/IdSectionReference<",
        "Lcom/reandroid/dex/id/IdItem;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>(Lcom/reandroid/dex/ins/SizeXIns;)V
    .locals 1

    .line 30
    sget v0, Lcom/reandroid/dex/base/UsageMarker;->USAGE_INSTRUCTION:I

    invoke-direct {p0, p1, v0}, Lcom/reandroid/dex/reference/IdSectionReference;-><init>(Lcom/reandroid/dex/common/SectionTool;I)V

    return-void
.end method

.method private validateType(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;
    .locals 4

    .line 69
    invoke-virtual {p1}, Lcom/reandroid/dex/id/IdItem;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    .line 70
    instance-of v1, v0, Lcom/reandroid/dex/key/TypeKey;

    if-eqz v1, :cond_1

    .line 71
    move-object v1, v0

    check-cast v1, Lcom/reandroid/dex/key/TypeKey;

    .line 72
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getItem()Lcom/reandroid/dex/id/IdItem;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lcom/reandroid/dex/key/TypeKey;->isTypeObject()Z

    move-result v1

    if-nez v1, :cond_1

    .line 73
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object v1

    sget-object v2, Lcom/reandroid/dex/ins/Opcode;->CONST_CLASS:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/ins/SizeXIns;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 74
    :cond_0
    new-instance v1, Lcom/reandroid/dex/base/DexException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unexpected type \'"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\', "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/InsIdSectionReference;->buildTrace(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/reandroid/dex/base/DexException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    return-object p1
.end method


# virtual methods
.method protected buildTrace(Lcom/reandroid/dex/id/IdItem;)Ljava/lang/String;
    .locals 2

    .line 81
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->get()I

    move-result v1

    invoke-static {v0, p1, v1}, Lcom/reandroid/dex/ins/SizeXIns;->buildTrace(Lcom/reandroid/dex/ins/SizeXIns;Lcom/reandroid/dex/id/IdItem;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public get()I
    .locals 1

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/SizeXIns;->getData()I

    move-result v0

    return v0
.end method

.method protected bridge synthetic getSectionTool()Lcom/reandroid/dex/common/SectionTool;
    .locals 1

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object v0

    return-object v0
.end method

.method protected getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;
    .locals 1

    .line 35
    invoke-super {p0}, Lcom/reandroid/dex/reference/IdSectionReference;->getSectionTool()Lcom/reandroid/dex/common/SectionTool;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/ins/SizeXIns;

    return-object v0
.end method

.method public getSectionType()Lcom/reandroid/dex/sections/SectionType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/sections/SectionType<",
            "Lcom/reandroid/dex/id/IdItem;",
            ">;"
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/ins/SizeXIns;->getSectionType()Lcom/reandroid/dex/sections/SectionType;

    move-result-object v0

    return-object v0
.end method

.method protected onSetKey(I)I
    .locals 2

    const v0, 0xffff

    if-le p1, v0, :cond_0

    .line 50
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object v0

    sget-object v1, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {v0, v1}, Lcom/reandroid/dex/ins/SizeXIns;->is(Lcom/reandroid/dex/ins/Opcode;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    return p1
.end method

.method public set(I)V
    .locals 1

    .line 44
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/InsIdSectionReference;->getSectionTool()Lcom/reandroid/dex/ins/SizeXIns;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/ins/SizeXIns;->setData(I)V

    return-void
.end method

.method public validateReplace(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;
    .locals 0

    .line 65
    invoke-super {p0, p1}, Lcom/reandroid/dex/reference/IdSectionReference;->validateReplace(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    .line 66
    invoke-direct {p0, p1}, Lcom/reandroid/dex/reference/InsIdSectionReference;->validateType(Lcom/reandroid/dex/id/IdItem;)Lcom/reandroid/dex/id/IdItem;

    move-result-object p1

    return-object p1
.end method
