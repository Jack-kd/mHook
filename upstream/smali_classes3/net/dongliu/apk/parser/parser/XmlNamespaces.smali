.class Lnet/dongliu/apk/parser/parser/XmlNamespaces;
.super Ljava/lang/Object;
.source "XmlNamespaces.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;
    }
.end annotation


# instance fields
.field private namespaces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;",
            ">;"
        }
    .end annotation
.end field

.field private newNamespaces:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->namespaces:Ljava/util/List;

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->newNamespaces:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addNamespace(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;)V
    .locals 3

    .line 27
    new-instance v0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;->getUri()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;-><init>(Ljava/lang/String;Ljava/lang/String;Lnet/dongliu/apk/parser/parser/XmlNamespaces$1;)V

    .line 28
    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->namespaces:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 29
    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->newNamespaces:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public consumeNameSpaces()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;",
            ">;"
        }
    .end annotation

    .line 51
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->newNamespaces:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 53
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->newNamespaces:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 54
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->newNamespaces:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    return-object v0

    .line 57
    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getPrefixViaUri(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 42
    :cond_0
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->namespaces:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;

    .line 43
    invoke-static {v2}, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->access$100(Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 44
    invoke-static {v2}, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;->access$200(Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    return-object v0
.end method

.method public removeNamespace(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;)V
    .locals 3

    .line 33
    new-instance v0, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;->getPrefix()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;->getUri()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2}, Lnet/dongliu/apk/parser/parser/XmlNamespaces$XmlNamespace;-><init>(Ljava/lang/String;Ljava/lang/String;Lnet/dongliu/apk/parser/parser/XmlNamespaces$1;)V

    .line 34
    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->namespaces:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 35
    iget-object p1, p0, Lnet/dongliu/apk/parser/parser/XmlNamespaces;->newNamespaces:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method
