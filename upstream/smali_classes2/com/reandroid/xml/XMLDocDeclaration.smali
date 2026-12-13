.class public Lcom/reandroid/xml/XMLDocDeclaration;
.super Ljava/lang/Object;
.source "XMLDocDeclaration.java"

# interfaces
.implements Lcom/reandroid/xml/base/XmlReader;
.implements Lcom/reandroid/xml/base/XmlSerializable;


# instance fields
.field private encoding:Ljava/lang/String;

.field private standalone:Ljava/lang/Boolean;

.field private version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 92
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocDeclaration;->version(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone(Ljava/lang/Boolean;)V

    return-void
.end method

.method public encoding()Ljava/lang/String;
    .locals 1

    .line 73
    iget-object v0, p0, Lcom/reandroid/xml/XMLDocDeclaration;->encoding:Ljava/lang/String;

    return-object v0
.end method

.method public encoding(Ljava/lang/String;)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/reandroid/xml/XMLDocDeclaration;->encoding:Ljava/lang/String;

    return-void
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    .line 36
    const-string v0, "version"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_VERSION:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 39
    :cond_0
    const-string v0, "encoding"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 42
    :cond_1
    const-string v0, "standalone"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_STANDALONE:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1

    .line 43
    :cond_3
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone()Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 37
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->getVersion()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public getVersion()Ljava/lang/String;
    .locals 2

    .line 65
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->version()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 66
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->isValid()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 67
    const-string v0, "1.0"

    :cond_0
    return-object v0
.end method

.method public isValid()Z
    .locals 1

    .line 87
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->version()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 88
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 89
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone()Ljava/lang/Boolean;

    move-result-object v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public parse(Lorg/xmlpull/v1/XmlPullParser;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    .line 107
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->clear()V

    .line 108
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v0

    if-nez v0, :cond_0

    .line 109
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->nextToken()I

    .line 111
    :cond_0
    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_VERSION:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/reandroid/xml/XMLUtil;->getPropertySafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocDeclaration;->version(Ljava/lang/String;)V

    .line 112
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->getInputEncoding()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding(Ljava/lang/String;)V

    .line 113
    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_STANDALONE:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/reandroid/xml/XMLUtil;->getPropertySafe(Lorg/xmlpull/v1/XmlPullParser;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone(Ljava/lang/Boolean;)V

    return-void
.end method

.method public serialize(Lorg/xmlpull/v1/XmlSerializer;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone()Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Lorg/xmlpull/v1/XmlSerializer;->startDocument(Ljava/lang/String;Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method public set(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    .line 48
    const-string v0, "version"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_VERSION:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 50
    :cond_0
    const-string v0, "encoding"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 51
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding(Ljava/lang/String;)V

    return-void

    .line 52
    :cond_1
    const-string v0, "standalone"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    sget-object v0, Lcom/reandroid/xml/XMLUtil;->PROPERTY_XMLDECL_STANDALONE:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    return-void

    .line 53
    :cond_3
    :goto_0
    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p2}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone(Ljava/lang/Boolean;)V

    return-void

    .line 49
    :cond_4
    :goto_1
    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/reandroid/xml/XMLDocDeclaration;->version(Ljava/lang/String;)V

    return-void
.end method

.method public standalone()Ljava/lang/Boolean;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/reandroid/xml/XMLDocDeclaration;->standalone:Ljava/lang/Boolean;

    return-object v0
.end method

.method public standalone(Ljava/lang/Boolean;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/reandroid/xml/XMLDocDeclaration;->standalone:Ljava/lang/Boolean;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 118
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->isValid()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 121
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "<?xml version=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 123
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->getVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->encoding()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 128
    const-string v3, " encoding=\'"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/xml/XMLDocDeclaration;->standalone()Ljava/lang/Boolean;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 134
    const-string v3, " standalone=\'"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 136
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 138
    :cond_2
    const-string v1, " ?>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public version()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lcom/reandroid/xml/XMLDocDeclaration;->version:Ljava/lang/String;

    return-object v0
.end method

.method public version(Ljava/lang/String;)V
    .locals 0

    .line 61
    iput-object p1, p0, Lcom/reandroid/xml/XMLDocDeclaration;->version:Ljava/lang/String;

    return-void
.end method
