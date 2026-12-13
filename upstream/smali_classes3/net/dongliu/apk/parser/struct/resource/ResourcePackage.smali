.class public Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;
.super Ljava/lang/Object;
.source "ResourcePackage.java"


# instance fields
.field private id:S

.field private keyStringPool:Lnet/dongliu/apk/parser/struct/StringPool;

.field private name:Ljava/lang/String;

.field private typeSpecMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Short;",
            "Lnet/dongliu/apk/parser/struct/resource/TypeSpec;",
            ">;"
        }
    .end annotation
.end field

.field private typeStringPool:Lnet/dongliu/apk/parser/struct/StringPool;

.field private typesMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Short;",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/resource/Type;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lnet/dongliu/apk/parser/struct/resource/PackageHeader;)V
    .locals 2

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typeSpecMap:Ljava/util/Map;

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typesMap:Ljava/util/Map;

    .line 26
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->name:Ljava/lang/String;

    .line 27
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/PackageHeader;->getId()J

    move-result-wide v0

    long-to-int p1, v0

    int-to-short p1, p1

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->id:S

    return-void
.end method


# virtual methods
.method public addType(Lnet/dongliu/apk/parser/struct/resource/Type;)V
    .locals 3

    .line 44
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typesMap:Ljava/util/Map;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/Type;->getId()S

    move-result v1

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_0

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 47
    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typesMap:Ljava/util/Map;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/Type;->getId()S

    move-result v2

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    :cond_0
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public addTypeSpec(Lnet/dongliu/apk/parser/struct/resource/TypeSpec;)V
    .locals 2

    .line 35
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typeSpecMap:Ljava/util/Map;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->getId()S

    move-result v1

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getId()S
    .locals 1

    .line 66
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->id:S

    return v0
.end method

.method public getKeyStringPool()Lnet/dongliu/apk/parser/struct/StringPool;
    .locals 1

    .line 82
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->keyStringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 58
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeSpec(S)Lnet/dongliu/apk/parser/struct/resource/TypeSpec;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 40
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typeSpecMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;

    return-object p1
.end method

.method public getTypeSpecMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Short;",
            "Lnet/dongliu/apk/parser/struct/resource/TypeSpec;",
            ">;"
        }
    .end annotation

    .line 90
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typeSpecMap:Ljava/util/Map;

    return-object v0
.end method

.method public getTypeStringPool()Lnet/dongliu/apk/parser/struct/StringPool;
    .locals 1

    .line 74
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typeStringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-object v0
.end method

.method public getTypes(S)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(S)",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/resource/Type;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 54
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typesMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    return-object p1
.end method

.method public getTypesMap()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Short;",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/resource/Type;",
            ">;>;"
        }
    .end annotation

    .line 98
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typesMap:Ljava/util/Map;

    return-object v0
.end method

.method public setId(S)V
    .locals 0

    .line 70
    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->id:S

    return-void
.end method

.method public setKeyStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->keyStringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 62
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->name:Ljava/lang/String;

    return-void
.end method

.method public setTypeSpecMap(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Short;",
            "Lnet/dongliu/apk/parser/struct/resource/TypeSpec;",
            ">;)V"
        }
    .end annotation

    .line 94
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typeSpecMap:Ljava/util/Map;

    return-void
.end method

.method public setTypeStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V
    .locals 0

    .line 78
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typeStringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-void
.end method

.method public setTypesMap(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Short;",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/resource/Type;",
            ">;>;)V"
        }
    .end annotation

    .line 102
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->typesMap:Ljava/util/Map;

    return-void
.end method
