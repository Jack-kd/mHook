.class public Lcom/reandroid/dex/ins/InsConstStringJumbo;
.super Lcom/reandroid/dex/ins/Ins31c;
.source "InsConstStringJumbo.java"

# interfaces
.implements Lcom/reandroid/dex/ins/ConstString;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    sget-object v0, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING_JUMBO:Lcom/reandroid/dex/ins/Opcode;

    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/Ins31c;-><init>(Lcom/reandroid/dex/ins/Opcode;)V

    return-void
.end method

.method private needsConvertToConstString(Lcom/reandroid/dex/id/StringId;)Z
    .locals 1

    .line 73
    invoke-virtual {p1}, Lcom/reandroid/dex/id/StringId;->getIndex()I

    move-result p1

    const v0, 0xffff

    and-int/2addr v0, p1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->getKey()Lcom/reandroid/dex/key/StringKey;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Lcom/reandroid/dex/key/StringKey;
    .locals 1

    .line 56
    invoke-super {p0}, Lcom/reandroid/dex/ins/Ins31c;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/StringKey;

    return-object v0
.end method

.method public getRegister()I
    .locals 1

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p0, v0}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->getRegister(I)I

    move-result v0

    return v0
.end method

.method public bridge synthetic getSectionId()Lcom/reandroid/dex/id/IdItem;
    .locals 1

    .line 21
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->getSectionId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    return-object v0
.end method

.method public getSectionId()Lcom/reandroid/dex/id/StringId;
    .locals 1

    .line 52
    invoke-super {p0}, Lcom/reandroid/dex/ins/Ins31c;->getSectionId()Lcom/reandroid/dex/id/IdItem;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/id/StringId;

    return-object v0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->getStringId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 31
    invoke-virtual {v0}, Lcom/reandroid/dex/id/StringId;->getString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getStringId()Lcom/reandroid/dex/id/StringId;
    .locals 1

    .line 48
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->getSectionId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    return-object v0
.end method

.method public setRegister(I)V
    .locals 1

    const/4 v0, 0x0

    .line 45
    invoke-virtual {p0, v0, p1}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->setRegister(II)V

    return-void
.end method

.method public setString(Lcom/reandroid/dex/key/StringKey;)V
    .locals 0

    .line 37
    invoke-super {p0, p1}, Lcom/reandroid/dex/ins/Ins31c;->setKey(Lcom/reandroid/dex/key/Key;)V

    return-void
.end method

.method public toConstString()Lcom/reandroid/dex/ins/InsConstString;
    .locals 3

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->getParent()Lcom/reandroid/arsc/base/Block;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 63
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->getSectionId()Lcom/reandroid/dex/id/StringId;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 64
    invoke-direct {p0, v0}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->needsConvertToConstString(Lcom/reandroid/dex/id/StringId;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 67
    :cond_1
    sget-object v1, Lcom/reandroid/dex/ins/Opcode;->CONST_STRING:Lcom/reandroid/dex/ins/Opcode;

    invoke-virtual {p0, v1}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->replace(Lcom/reandroid/dex/ins/Opcode;)Lcom/reandroid/dex/ins/Ins;

    move-result-object v1

    check-cast v1, Lcom/reandroid/dex/ins/InsConstString;

    .line 68
    invoke-virtual {p0}, Lcom/reandroid/dex/ins/InsConstStringJumbo;->getRegister()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/reandroid/dex/ins/InsConstString;->setRegister(I)V

    .line 69
    invoke-virtual {v1, v0}, Lcom/reandroid/dex/ins/InsConstString;->setSectionId(Lcom/reandroid/dex/id/IdItem;)V

    :cond_2
    :goto_0
    return-object v1
.end method
