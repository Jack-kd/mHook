.class public interface abstract Lcom/reandroid/xml/base/NamedNode;
.super Ljava/lang/Object;
.source "NamedNode.java"


# virtual methods
.method public abstract getName()Ljava/lang/String;
.end method

.method public getName(Z)Ljava/lang/String;
    .locals 2

    .line 30
    invoke-interface {p0}, Lcom/reandroid/xml/base/NamedNode;->getName()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 32
    invoke-interface {p0}, Lcom/reandroid/xml/base/NamedNode;->getPrefix()Ljava/lang/String;

    move-result-object p1

    .line 33
    invoke-static {p1}, Lcom/reandroid/utils/StringsUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 34
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ":"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v0
.end method

.method public abstract getNamespace()Lcom/reandroid/common/Namespace;
.end method

.method public getPrefix()Ljava/lang/String;
    .locals 1

    .line 40
    invoke-interface {p0}, Lcom/reandroid/xml/base/NamedNode;->getNamespace()Lcom/reandroid/common/Namespace;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 42
    invoke-interface {v0}, Lcom/reandroid/common/Namespace;->getPrefix()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getUri()Ljava/lang/String;
    .locals 1

    .line 47
    invoke-interface {p0}, Lcom/reandroid/xml/base/NamedNode;->getNamespace()Lcom/reandroid/common/Namespace;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 49
    invoke-interface {v0}, Lcom/reandroid/common/Namespace;->getUri()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract setName(Ljava/lang/String;)V
.end method

.method public abstract setNamespace(Lcom/reandroid/common/Namespace;)V
.end method
