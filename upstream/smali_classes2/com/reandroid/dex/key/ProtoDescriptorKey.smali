.class public interface abstract Lcom/reandroid/dex/key/ProtoDescriptorKey;
.super Ljava/lang/Object;
.source "ProtoDescriptorKey.java"

# interfaces
.implements Lcom/reandroid/dex/key/TypeDescriptorKey;


# virtual methods
.method public getParameter(I)Lcom/reandroid/dex/key/TypeDescriptorKey;
    .locals 1

    .line 26
    invoke-interface {p0}, Lcom/reandroid/dex/key/ProtoDescriptorKey;->getParameters()Lcom/reandroid/dex/key/KeyList;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/reandroid/dex/key/KeyList;->get(I)Lcom/reandroid/dex/key/Key;

    move-result-object p1

    check-cast p1, Lcom/reandroid/dex/key/TypeDescriptorKey;

    return-object p1
.end method

.method public abstract getParameters()Lcom/reandroid/dex/key/KeyList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/key/KeyList<",
            "+",
            "Lcom/reandroid/dex/key/TypeDescriptorKey;",
            ">;"
        }
    .end annotation
.end method

.method public getParametersCount()I
    .locals 1

    .line 23
    invoke-interface {p0}, Lcom/reandroid/dex/key/ProtoDescriptorKey;->getParameters()Lcom/reandroid/dex/key/KeyList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/reandroid/dex/key/KeyList;->size()I

    move-result v0

    return v0
.end method

.method public abstract getReturnType()Lcom/reandroid/dex/key/TypeDescriptorKey;
.end method
