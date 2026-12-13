.class public Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;
.super Ljava/lang/Object;
.source "ApkMetaTranslator.java"

# interfaces
.implements Lnet/dongliu/apk/parser/parser/XmlStreamer;


# instance fields
.field private apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

.field private depth:I

.field private iconPaths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/IconPath;",
            ">;"
        }
    .end annotation
.end field

.field private locale:Ljava/util/Locale;
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation
.end field

.field private resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

.field private tagStack:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)V
    .locals 1
    .param p2    # Ljava/util/Locale;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    .line 21
    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->tagStack:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 22
    iput v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    .line 23
    invoke-static {}, Lnet/dongliu/apk/parser/bean/ApkMeta;->newBuilder()Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 24
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->iconPaths:Ljava/util/List;

    .line 31
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    iput-object p1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    .line 32
    iput-object p2, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->locale:Ljava/util/Locale;

    return-void
.end method

.method private matchLastTag(Ljava/lang/String;)Z
    .locals 2

    .line 207
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->tagStack:[Ljava/lang/String;

    iget v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private varargs matchTagPath([Ljava/lang/String;)Z
    .locals 5

    .line 194
    iget v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    array-length v1, p1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    return v3

    :cond_0
    move v0, v2

    .line 197
    :goto_0
    iget v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    if-ge v0, v1, :cond_2

    .line 198
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->tagStack:[Ljava/lang/String;

    aget-object v1, v1, v0

    add-int/lit8 v4, v0, -0x1

    aget-object v4, p1, v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v3

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v2
.end method


# virtual methods
.method public getApkMeta()Lnet/dongliu/apk/parser/bean/ApkMeta;
    .locals 1
    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 184
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v0}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->build()Lnet/dongliu/apk/parser/bean/ApkMeta;

    move-result-object v0

    return-object v0
.end method

.method public getIconPaths()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/bean/IconPath;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    .line 189
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->iconPaths:Ljava/util/List;

    return-object v0
.end method

.method public onCData(Lnet/dongliu/apk/parser/struct/xml/XmlCData;)V
    .locals 0

    return-void
.end method

.method public onEndTag(Lnet/dongliu/apk/parser/struct/xml/XmlNodeEndTag;)V
    .locals 0

    .line 164
    iget p1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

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
    .locals 10

    .line 37
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getAttributes()Lnet/dongliu/apk/parser/struct/xml/Attributes;

    move-result-object v0

    .line 38
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, -0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "uses-feature"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v5, 0x6

    goto :goto_0

    :sswitch_1
    const-string v2, "application"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x5

    goto :goto_0

    :sswitch_2
    const-string v2, "supports-screens"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v5, 0x4

    goto :goto_0

    :sswitch_3
    const-string v2, "uses-permission"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v5, 0x3

    goto :goto_0

    :sswitch_4
    const-string v2, "manifest"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    const/4 v5, 0x2

    goto :goto_0

    :sswitch_5
    const-string v2, "uses-sdk"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    move v5, v3

    goto :goto_0

    :sswitch_6
    const-string v2, "permission"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    move v5, v4

    :goto_0
    const-string v1, "icon"

    const-string v2, "label"

    const-string v6, "name"

    packed-switch v5, :pswitch_data_0

    goto/16 :goto_2

    .line 131
    :pswitch_0
    invoke-virtual {v0, v6}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 132
    const-string v2, "required"

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v1, :cond_7

    .line 134
    new-instance v0, Lnet/dongliu/apk/parser/bean/UseFeature;

    invoke-direct {v0, v1, v2}, Lnet/dongliu/apk/parser/bean/UseFeature;-><init>(Ljava/lang/String;Z)V

    .line 135
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->addUsesFeature(Lnet/dongliu/apk/parser/bean/UseFeature;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    goto/16 :goto_2

    .line 137
    :cond_7
    const-string v1, "glEsVersion"

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getInt(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 139
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 140
    new-instance v1, Lnet/dongliu/apk/parser/bean/GlEsVersion;

    shr-int/lit8 v3, v0, 0x10

    const v4, 0xffff

    and-int/2addr v0, v4

    invoke-direct {v1, v3, v0, v2}, Lnet/dongliu/apk/parser/bean/GlEsVersion;-><init>(IIZ)V

    .line 141
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setGlEsVersion(Lnet/dongliu/apk/parser/bean/GlEsVersion;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    goto/16 :goto_2

    .line 40
    :pswitch_1
    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 42
    iget-object v5, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v5, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setLabel(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 44
    :cond_8
    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->get(Ljava/lang/String;)Lnet/dongliu/apk/parser/struct/xml/Attribute;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 46
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getTypedValue()Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object v1

    .line 47
    instance-of v2, v1, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;

    if-eqz v2, :cond_c

    .line 48
    check-cast v1, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;

    invoke-virtual {v1}, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;->getReferenceResourceId()J

    move-result-wide v0

    .line 49
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    invoke-virtual {v2, v0, v1}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->getResourcesById(J)Ljava/util/List;

    move-result-object v0

    .line 50
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12

    .line 51
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 53
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v4

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;

    .line 54
    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->getType()Lnet/dongliu/apk/parser/struct/resource/Type;

    move-result-object v6

    .line 55
    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;->getResourceEntry()Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;

    move-result-object v5

    .line 56
    iget-object v7, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->resourceTable:Lnet/dongliu/apk/parser/struct/resource/ResourceTable;

    iget-object v8, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->locale:Ljava/util/Locale;

    invoke-virtual {v5, v7, v8}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    .line 57
    invoke-virtual {v6}, Lnet/dongliu/apk/parser/struct/resource/Type;->getDensity()I

    move-result v7

    if-nez v7, :cond_9

    .line 59
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v2, v5}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setIcon(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    move v2, v3

    .line 61
    :cond_9
    new-instance v7, Lnet/dongliu/apk/parser/bean/IconPath;

    invoke-virtual {v6}, Lnet/dongliu/apk/parser/struct/resource/Type;->getDensity()I

    move-result v6

    invoke-direct {v7, v5, v6}, Lnet/dongliu/apk/parser/bean/IconPath;-><init>(Ljava/lang/String;I)V

    .line 62
    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_a
    if-nez v2, :cond_b

    .line 65
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/dongliu/apk/parser/bean/IconPath;

    invoke-virtual {v2}, Lnet/dongliu/apk/parser/bean/IconPath;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setIcon(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 67
    :cond_b
    iput-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->iconPaths:Ljava/util/List;

    goto/16 :goto_2

    .line 70
    :cond_c
    invoke-virtual {v0}, Lnet/dongliu/apk/parser/struct/xml/Attribute;->getValue()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 72
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setIcon(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 73
    new-instance v1, Lnet/dongliu/apk/parser/bean/IconPath;

    invoke-direct {v1, v0, v4}, Lnet/dongliu/apk/parser/bean/IconPath;-><init>(Ljava/lang/String;I)V

    .line 74
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->iconPaths:Ljava/util/List;

    goto/16 :goto_2

    .line 125
    :pswitch_2
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "anyDensity"

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setAnyDensity(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 126
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "smallScreens"

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setSmallScreens(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 127
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "normalScreens"

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setNormalScreens(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 128
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "largeScreens"

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setLargeScreens(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    goto/16 :goto_2

    .line 146
    :pswitch_3
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v0, v6}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->addUsesPermission(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    goto/16 :goto_2

    .line 80
    :pswitch_4
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "package"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setPackageName(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 81
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "versionName"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setVersionName(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 82
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "revisionCode"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setRevisionCode(Ljava/lang/Long;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 83
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "sharedUserId"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setSharedUserId(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 84
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "sharedUserLabel"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setSharedUserLabel(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 85
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "split"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setSplit(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 86
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "configForSplit"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setConfigForSplit(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 87
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "isFeatureSplit"

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setIsFeatureSplit(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 88
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "isSplitRequired"

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setIsSplitRequired(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 89
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "isolatedSplits"

    invoke-virtual {v0, v2, v4}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setIsolatedSplits(Z)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 91
    const-string v1, "versionCodeMajor"

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    .line 92
    const-string v2, "versionCode"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getLong(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v2

    if-eqz v1, :cond_e

    if-nez v2, :cond_d

    const-wide/16 v2, 0x0

    .line 95
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 97
    :cond_d
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    const/16 v1, 0x20

    shl-long/2addr v3, v1

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide v5, 0xffffffffL

    and-long/2addr v1, v5

    or-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 99
    :cond_e
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setVersionCode(Ljava/lang/Long;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 101
    const-string v1, "installLocation"

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_f

    .line 103
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v2, v1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setInstallLocation(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 105
    :cond_f
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "compileSdkVersion"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setCompileSdkVersion(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 106
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "compileSdkVersionCodename"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setCompileSdkVersionCodename(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 107
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "platformBuildVersionCode"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setPlatformBuildVersionCode(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 108
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    const-string v2, "platformBuildVersionName"

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setPlatformBuildVersionName(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    goto :goto_2

    .line 111
    :pswitch_5
    const-string v1, "minSdkVersion"

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_10

    .line 113
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v2, v1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setMinSdkVersion(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 115
    :cond_10
    const-string v1, "targetSdkVersion"

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_11

    .line 117
    iget-object v2, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v2, v1}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setTargetSdkVersion(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 119
    :cond_11
    const-string v1, "maxSdkVersion"

    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 121
    iget-object v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v1, v0}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->setMaxSdkVersion(Ljava/lang/String;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    goto :goto_2

    :pswitch_6
    move-object v3, v2

    .line 149
    new-instance v2, Lnet/dongliu/apk/parser/bean/Permission;

    .line 150
    invoke-virtual {v0, v6}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 151
    invoke-virtual {v0, v3}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 152
    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v1, "description"

    .line 153
    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v1, "group"

    .line 154
    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v1, "android:protectionLevel"

    .line 155
    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/xml/Attributes;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object v9, v4

    move-object v4, v3

    move-object v3, v9

    invoke-direct/range {v2 .. v8}, Lnet/dongliu/apk/parser/bean/Permission;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->apkMetaBuilder:Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    invoke-virtual {v0, v2}, Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;->addPermissions(Lnet/dongliu/apk/parser/bean/Permission;)Lnet/dongliu/apk/parser/bean/ApkMeta$Builder;

    .line 159
    :cond_12
    :goto_2
    iget-object v0, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->tagStack:[Ljava/lang/String;

    iget v1, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lnet/dongliu/apk/parser/parser/ApkMetaTranslator;->depth:I

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/xml/XmlNodeStartTag;->getName()Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v1

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x1eda3a31 -> :sswitch_6
        -0xfe5a947 -> :sswitch_5
        0x7c92e2f -> :sswitch_4
        0x23c12e70 -> :sswitch_3
        0x3573e73e -> :sswitch_2
        0x5ca40550 -> :sswitch_1
        0x6adbbdf5 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
