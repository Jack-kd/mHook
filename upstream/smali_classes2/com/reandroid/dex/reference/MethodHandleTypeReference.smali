.class public Lcom/reandroid/dex/reference/MethodHandleTypeReference;
.super Lcom/reandroid/dex/base/IndirectShort;
.source "MethodHandleTypeReference.java"


# direct methods
.method public constructor <init>(Lcom/reandroid/arsc/item/BlockItem;I)V
    .locals 0

    .line 27
    invoke-direct {p0, p1, p2}, Lcom/reandroid/dex/base/IndirectShort;-><init>(Lcom/reandroid/arsc/item/BlockItem;I)V

    return-void
.end method


# virtual methods
.method public getHandleType()Lcom/reandroid/dex/common/MethodHandleType;
    .locals 1

    .line 31
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/MethodHandleTypeReference;->get()I

    move-result v0

    invoke-static {v0}, Lcom/reandroid/dex/common/MethodHandleType;->valueOf(I)Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v0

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

    .line 39
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/MethodHandleTypeReference;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 42
    invoke-virtual {v0}, Lcom/reandroid/dex/common/MethodHandleType;->isField()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 43
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->FIELD_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object v0

    .line 45
    :cond_0
    sget-object v0, Lcom/reandroid/dex/sections/SectionType;->METHOD_ID:Lcom/reandroid/dex/sections/SectionType;

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public setMethodHandleType(Lcom/reandroid/dex/common/MethodHandleType;)V
    .locals 0

    .line 34
    invoke-virtual {p1}, Lcom/reandroid/dex/common/MethodHandleType;->type()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/reandroid/dex/reference/MethodHandleTypeReference;->set(I)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 56
    invoke-virtual {p0}, Lcom/reandroid/dex/reference/MethodHandleTypeReference;->getHandleType()Lcom/reandroid/dex/common/MethodHandleType;

    move-result-object v0

    if-nez v0, :cond_0

    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "unknown: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/reandroid/dex/reference/MethodHandleTypeReference;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 60
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/dex/common/MethodHandleType;->name()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
