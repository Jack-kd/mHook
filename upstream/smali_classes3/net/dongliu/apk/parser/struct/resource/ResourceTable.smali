.class public Lnet/dongliu/apk/parser/struct/resource/ResourceTable;
.super Ljava/lang/Object;
.source "ResourceTable.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;
    }
.end annotation


# static fields
.field public static sysStyle:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private packageMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Short;",
            "Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;",
            ">;"
        }
    .end annotation
.end field

.field private stringPool:Lnet/dongliu/apk/parser/struct/StringPool;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    invoke-static {}, Lnet/dongliu/apk/parser/utils/ResourceLoader;->loadSystemStyles()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->sysStyle:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->packageMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public addPackage(Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;)V
    .locals 2

    .line 22
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->packageMap:Ljava/util/Map;

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->getId()S

    move-result v1

    invoke-static {v1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v1

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public getPackage(S)Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;
    .locals 1

    .line 26
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->packageMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;

    return-object p1
.end method

.method public getResourcesById(J)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/annotation/Nonnull;
    .end annotation

    const/16 v0, 0x18

    shr-long v0, p1, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    long-to-int v0, v0

    int-to-short v0, v0

    const/16 v1, 0x10

    shr-long v4, p1, v1

    and-long v1, v4, v2

    long-to-int v1, v1

    int-to-short v1, v1

    const-wide/32 v2, 0xffff

    and-long/2addr v2, p1

    long-to-int v2, v2

    .line 52
    invoke-virtual {p0, v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->getPackage(S)Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;

    move-result-object v0

    if-nez v0, :cond_0

    .line 54
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 56
    :cond_0
    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->getTypeSpec(S)Lnet/dongliu/apk/parser/struct/resource/TypeSpec;

    move-result-object v3

    .line 57
    invoke-virtual {v0, v1}, Lnet/dongliu/apk/parser/struct/resource/ResourcePackage;->getTypes(S)Ljava/util/List;

    move-result-object v0

    if-eqz v3, :cond_7

    if-nez v0, :cond_1

    goto :goto_1

    .line 61
    :cond_1
    invoke-virtual {v3, v2}, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->exists(I)Z

    move-result v1

    if-nez v1, :cond_2

    .line 62
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 66
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 67
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lnet/dongliu/apk/parser/struct/resource/Type;

    .line 68
    invoke-virtual {v4, v2}, Lnet/dongliu/apk/parser/struct/resource/Type;->getResourceEntry(I)Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;

    move-result-object v5

    if-nez v5, :cond_3

    goto :goto_0

    .line 72
    :cond_3
    invoke-virtual {v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->getValue()Lnet/dongliu/apk/parser/struct/ResourceValue;

    move-result-object v6

    if-nez v6, :cond_4

    goto :goto_0

    .line 78
    :cond_4
    instance-of v7, v6, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;

    if-eqz v7, :cond_5

    .line 79
    check-cast v6, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;

    .line 80
    invoke-virtual {v6}, Lnet/dongliu/apk/parser/struct/ResourceValue$ReferenceResourceValue;->getReferenceResourceId()J

    move-result-wide v6

    cmp-long v6, p1, v6

    if-nez v6, :cond_5

    goto :goto_0

    .line 85
    :cond_5
    new-instance v6, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;

    invoke-direct {v6, v3, v4, v5}, Lnet/dongliu/apk/parser/struct/resource/ResourceTable$Resource;-><init>(Lnet/dongliu/apk/parser/struct/resource/TypeSpec;Lnet/dongliu/apk/parser/struct/resource/Type;Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;)V

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    return-object v1

    .line 59
    :cond_7
    :goto_1
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getStringPool()Lnet/dongliu/apk/parser/struct/StringPool;
    .locals 1

    .line 30
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-object v0
.end method

.method public setStringPool(Lnet/dongliu/apk/parser/struct/StringPool;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceTable;->stringPool:Lnet/dongliu/apk/parser/struct/StringPool;

    return-void
.end method
