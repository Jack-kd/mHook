.class public interface abstract Lcom/reandroid/xml/base/Attribute;
.super Ljava/lang/Object;
.source "Attribute.java"

# interfaces
.implements Lcom/reandroid/xml/base/Node;
.implements Lcom/reandroid/xml/base/NamedNode;


# virtual methods
.method public getAttributeValue()Ljava/lang/Object;
    .locals 1

    .line 31
    invoke-interface {p0}, Lcom/reandroid/xml/base/Attribute;->getValueAsString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNameId()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public abstract getNamespace()Lcom/reandroid/common/Namespace;
.end method

.method public abstract getParentNode()Lcom/reandroid/xml/base/Element;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/xml/base/Element<",
            "*>;"
        }
    .end annotation
.end method

.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Node;
    .locals 1

    .line 20
    invoke-interface {p0}, Lcom/reandroid/xml/base/Attribute;->getParentNode()Lcom/reandroid/xml/base/Element;

    move-result-object v0

    return-object v0
.end method

.method public abstract getValueAsEncoded()Ljava/lang/Object;
.end method

.method public abstract getValueAsString()Ljava/lang/String;
.end method

.method public abstract setNamespace(Lcom/reandroid/common/Namespace;)V
.end method
