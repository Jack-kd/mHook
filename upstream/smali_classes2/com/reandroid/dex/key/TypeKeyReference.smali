.class public interface abstract Lcom/reandroid/dex/key/TypeKeyReference;
.super Ljava/lang/Object;
.source "TypeKeyReference.java"

# interfaces
.implements Lcom/reandroid/dex/key/KeyReference;


# virtual methods
.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 18
    invoke-interface {p0}, Lcom/reandroid/dex/key/TypeKeyReference;->getKey()Lcom/reandroid/dex/key/TypeKey;

    move-result-object v0

    return-object v0
.end method

.method public abstract getKey()Lcom/reandroid/dex/key/TypeKey;
.end method

.method public abstract setKey(Lcom/reandroid/dex/key/Key;)V
.end method
