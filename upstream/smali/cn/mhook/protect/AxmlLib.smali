.class public final Lcn/mhook/protect/AxmlLib;
.super Ljava/lang/Object;
.source "AxmlLib.java"


# static fields
.field public static final ID_appComponentFactory:I = 0x101057a

.field public static final ID_authorities:I = 0x1010018

.field public static final ID_exported:I = 0x1010010

.field public static final ID_name:I = 0x1010003


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addProvider([BLjava/lang/String;Ljava/lang/String;Z)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 74
    invoke-static {p0}, Lcn/mhook/protect/AxmlLib;->load([B)Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 75
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    if-nez v1, :cond_0

    return-object p0

    .line 77
    :cond_0
    const-string p0, "provider"

    invoke-virtual {v1, p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->newElement(Ljava/lang/String;)Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    .line 78
    const-string v1, "name"

    const v2, 0x1010003

    invoke-virtual {p0, v1, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    .line 79
    const-string p1, "authorities"

    const v1, 0x1010018

    invoke-virtual {p0, p1, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    .line 80
    const-string p1, "exported"

    const p2, 0x1010010

    invoke-virtual {p0, p1, p2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    invoke-virtual {p0, p3}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsBoolean(Z)V

    .line 81
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->refreshFull()V

    .line 82
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getBytes()[B

    move-result-object p0

    return-object p0
.end method

.method public static getAppComponentFactory([B)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 39
    :try_start_0
    invoke-static {p0}, Lcn/mhook/protect/AxmlLib;->load([B)Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    .line 40
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const v1, 0x101057a

    .line 42
    invoke-virtual {p0, v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->searchAttributeByResourceId(I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 43
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    :cond_1
    return-object v0
.end method

.method public static listAndroidNames([B)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 51
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 53
    :try_start_0
    invoke-static {p0}, Lcn/mhook/protect/AxmlLib;->load([B)Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object p0

    .line 54
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getDocumentElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_1

    .line 56
    :cond_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->recursiveElements()Ljava/util/Iterator;

    move-result-object p0

    .line 57
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 58
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    .line 59
    invoke-virtual {v1}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getAttributes()Ljava/util/Iterator;

    move-result-object v1

    .line 60
    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 61
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    .line 62
    const-string v3, "name"

    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 63
    invoke-virtual {v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->getValueAsString()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    const/16 v3, 0x2e

    .line 64
    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-lez v3, :cond_2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    :cond_3
    :goto_1
    return-object v0
.end method

.method private static load([B)Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 23
    new-instance v0, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    invoke-direct {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;-><init>()V

    .line 24
    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-direct {v1, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v0, v1}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->readBytes(Ljava/io/InputStream;)V

    return-object v0
.end method

.method public static setAppComponentFactory([BLjava/lang/String;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 29
    invoke-static {p0}, Lcn/mhook/protect/AxmlLib;->load([B)Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;

    move-result-object v0

    .line 30
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getApplicationElement()Lcom/reandroid/arsc/chunk/xml/ResXmlElement;

    move-result-object v1

    if-nez v1, :cond_0

    return-object p0

    .line 32
    :cond_0
    const-string p0, "appComponentFactory"

    const v2, 0x101057a

    invoke-virtual {v1, p0, v2}, Lcom/reandroid/arsc/chunk/xml/ResXmlElement;->getOrCreateAndroidAttribute(Ljava/lang/String;I)Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/chunk/xml/ResXmlAttribute;->setValueAsString(Ljava/lang/String;)V

    .line 33
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->refreshFull()V

    .line 34
    invoke-virtual {v0}, Lcom/reandroid/arsc/chunk/xml/AndroidManifestBlock;->getBytes()[B

    move-result-object p0

    return-object p0
.end method
