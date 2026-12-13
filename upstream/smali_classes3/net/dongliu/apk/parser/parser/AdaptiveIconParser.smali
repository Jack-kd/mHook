.class public Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;
.super Ljava/lang/Object;
.source "AdaptiveIconParser.java"

# interfaces
.implements Lnet/dongliu/apk/parser/parser/XmlStreamer;


# instance fields
.field private background:Ljava/lang/String;

.field private foreground:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getDrawable(Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;)Ljava/lang/String;
    .locals 5

    .line 33
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getAttributes()Lnet/dongliu/apk/parser/struct/xml/Attributes;

    move-result-object p1

    .line 34
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->values()[Lnet/dongliu/apk/parser/struct/xml/Attribute;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 35
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "drawable"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 36
    invoke-virtual {v2}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getValue()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public getBackground()Ljava/lang/String;
    .locals 1

    .line 20
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;->background:Ljava/lang/String;

    return-object v0
.end method

.method public getForeground()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;->foreground:Ljava/lang/String;

    return-object v0
.end method

.method public onCData(Lnet/dongliu/apk/parser/struct/xml/XmlCData;)V
    .locals 0

    return-void
.end method

.method public onEndTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;)V
    .locals 0

    return-void
.end method

.method public onNamespaceEnd(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceEndTag;)V
    .locals 0

    return-void
.end method

.method public onNamespaceStart(Lnet/dongliu/apk/parser/struct/xml/XmlNamespaceStartTag;)V
    .locals 0

    return-void
.end method

.method public onStartTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;)V
    .locals 2

    .line 25
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "background"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 26
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;->getDrawable(Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;->background:Ljava/lang/String;

    return-void

    .line 27
    :cond_0
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "foreground"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 28
    invoke-direct {p0, p1}, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;->getDrawable(Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/AdaptiveIconParser;->foreground:Ljava/lang/String;

    :cond_1
    return-void
.end method
