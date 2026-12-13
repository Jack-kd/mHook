.class public interface abstract Lcom/reandroid/arsc/value/bag/Bag;
.super Ljava/lang/Object;
.source "Bag.java"


# virtual methods
.method public abstract getEntry()Lcom/reandroid/arsc/value/Entry;
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 8
    invoke-interface {p0}, Lcom/reandroid/arsc/value/bag/Bag;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 12
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTypeName()Ljava/lang/String;
    .locals 1

    .line 15
    invoke-interface {p0}, Lcom/reandroid/arsc/value/bag/Bag;->getEntry()Lcom/reandroid/arsc/value/Entry;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 19
    :cond_0
    invoke-virtual {v0}, Lcom/reandroid/arsc/value/Entry;->getTypeName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
