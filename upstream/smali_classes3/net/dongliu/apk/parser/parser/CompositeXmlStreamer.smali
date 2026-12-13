.class public Lnet/dongliu/apk/parser/parser/CompositeXmlStreamer;
.super Ljava/lang/Object;
.source "CompositeXmlStreamer.java"

# interfaces
.implements Lnet/dongliu/apk/parser/parser/XmlStreamer;


# instance fields
.field public xmlStreamers:[Lnet/dongliu/apk/parser/parser/XmlStreamer;


# direct methods
.method public varargs constructor <init>([Lnet/dongliu/apk/parser/parser/XmlStreamer;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/CompositeXmlStreamer;->xmlStreamers:[Lnet/dongliu/apk/parser/parser/XmlStreamer;

    return-void
.end method


# virtual methods
.method public onCData(Lnet/dongliu/apk/parser/struct/xml/XmlCData;)V
    .locals 4

    .line 32
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/CompositeXmlStreamer;->xmlStreamers:[Lnet/dongliu/apk/parser/parser/XmlStreamer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 33
    invoke-interface {v3, p1}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onCData(Lnet/dongliu/apk/parser/struct/xml/XmlCData;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onEndTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;)V
    .locals 4

    .line 25
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/CompositeXmlStreamer;->xmlStreamers:[Lnet/dongliu/apk/parser/parser/XmlStreamer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 26
    invoke-interface {v3, p1}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onEndTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onNamespaceEnd(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;)V
    .locals 4

    .line 46
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/CompositeXmlStreamer;->xmlStreamers:[Lnet/dongliu/apk/parser/parser/XmlStreamer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 47
    invoke-interface {v3, p1}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onNamespaceEnd(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onNamespaceStart(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;)V
    .locals 4

    .line 39
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/CompositeXmlStreamer;->xmlStreamers:[Lnet/dongliu/apk/parser/parser/XmlStreamer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 40
    invoke-interface {v3, p1}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onNamespaceStart(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onStartTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;)V
    .locals 4

    .line 18
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/CompositeXmlStreamer;->xmlStreamers:[Lnet/dongliu/apk/parser/parser/XmlStreamer;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-object v3, v0, v2

    .line 19
    invoke-interface {v3, p1}, Lnet/dongliu/apk/parser/parser/XmlStreamer;->onStartTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method
