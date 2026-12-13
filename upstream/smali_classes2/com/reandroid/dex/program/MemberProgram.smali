.class public interface abstract Lcom/reandroid/dex/program/MemberProgram;
.super Ljava/lang/Object;
.source "MemberProgram.java"

# interfaces
.implements Lcom/reandroid/dex/program/AccessibleProgram;


# virtual methods
.method public getHiddenApiFlags()Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/reandroid/dex/common/HiddenApiFlag;",
            ">;"
        }
    .end annotation

    .line 43
    invoke-interface {p0}, Lcom/reandroid/dex/program/MemberProgram;->getHiddenApiFlagsValue()I

    move-result v0

    invoke-static {v0}, Lcom/reandroid/dex/common/HiddenApiFlag;->valuesOf(I)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public getHiddenApiFlagsValue()I
    .locals 1

    const/4 v0, 0x7

    return v0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/MemberKey;
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/ProgramKey;
    .locals 1

    .line 25
    invoke-interface {p0}, Lcom/reandroid/dex/program/MemberProgram;->getKey()Lcom/reandroid/dex/key/MemberKey;

    move-result-object v0

    return-object v0
.end method

.method public getModifiers()Ljava/util/Iterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "+",
            "Lcom/reandroid/dex/common/Modifier;",
            ">;"
        }
    .end annotation

    .line 48
    invoke-interface {p0}, Lcom/reandroid/dex/program/MemberProgram;->getAccessFlags()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {p0}, Lcom/reandroid/dex/program/MemberProgram;->getHiddenApiFlags()Ljava/util/Iterator;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reandroid/utils/collection/CombiningIterator;->two(Ljava/util/Iterator;Ljava/util/Iterator;)Ljava/util/Iterator;

    move-result-object v0

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 31
    invoke-interface {p0}, Lcom/reandroid/dex/program/MemberProgram;->getKey()Lcom/reandroid/dex/key/MemberKey;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 33
    invoke-interface {v0}, Lcom/reandroid/dex/key/MemberKey;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public setHiddenApiFlagsValue(I)V
    .locals 0

    return-void
.end method
