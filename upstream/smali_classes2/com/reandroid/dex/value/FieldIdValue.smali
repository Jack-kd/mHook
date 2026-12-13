.class public Lcom/reandroid/dex/value/FieldIdValue;
.super Lcom/reandroid/dex/value/SectionIdValue;
.source "FieldIdValue.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/reandroid/dex/value/SectionIdValue<",
        "Lcom/reandroid/dex/id/FieldId;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 26
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    sget-object v1, Lcom/reandroid/dex/value/DexValueType;->FIELD:Lcom/reandroid/dex/value/DexValueType;

    invoke-direct {p0, v0, v1}, Lcom/reandroid/dex/value/SectionIdValue;-><init>(Lcom/reandroid/dex/sections/SectionType;Lcom/reandroid/dex/value/DexValueType;)V

    return-void
.end method


# virtual methods
.method public getKey()Lcom/reandroid/dex/key/FieldKey;
    .locals 1

    .line 31
    invoke-super {p0}, Lcom/reandroid/dex/value/SectionIdValue;->getKey()Lcom/reandroid/dex/key/Key;

    move-result-object v0

    check-cast v0, Lcom/reandroid/dex/key/FieldKey;

    return-object v0
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 23
    invoke-virtual {p0}, Lcom/reandroid/dex/value/FieldIdValue;->getKey()Lcom/reandroid/dex/key/FieldKey;

    move-result-object v0

    return-object v0
.end method

.method public getValueType()Lcom/reandroid/dex/value/DexValueType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 36
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->FIELD:Lcom/reandroid/dex/value/DexValueType;

    return-object v0
.end method
