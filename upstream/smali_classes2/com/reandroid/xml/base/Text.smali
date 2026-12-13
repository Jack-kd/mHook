.class public interface abstract Lcom/reandroid/xml/base/Text;
.super Ljava/lang/Object;
.source "Text.java"

# interfaces
.implements Lcom/reandroid/xml/base/Node;


# virtual methods
.method public bridge synthetic getParentNode()Lcom/reandroid/xml/base/Node;
    .locals 1

    .line 18
    invoke-interface {p0}, Lcom/reandroid/xml/base/Text;->getParentNode()Lcom/reandroid/xml/base/NodeTree;

    move-result-object v0

    return-object v0
.end method

.method public abstract getParentNode()Lcom/reandroid/xml/base/NodeTree;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/xml/base/NodeTree<",
            "*>;"
        }
    .end annotation
.end method

.method public abstract getText()Ljava/lang/String;
.end method

.method public abstract setText(Ljava/lang/String;)V
.end method
