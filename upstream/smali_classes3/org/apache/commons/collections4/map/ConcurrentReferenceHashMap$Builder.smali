.class public Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
.super Ljava/lang/Object;
.source "ConcurrentReferenceHashMap.java"

# interfaces
.implements Ljava/util/function/Supplier;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap<",
        "TK;TV;>;>;"
    }
.end annotation


# static fields
.field private static final DEFAULT_SOURCE_MAP:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "**>;"
        }
    .end annotation
.end field


# instance fields
.field private concurrencyLevel:I

.field private initialCapacity:I

.field private keyReferenceType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

.field private loadFactor:F

.field private options:Ljava/util/EnumSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/EnumSet<",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Option;",
            ">;"
        }
    .end annotation
.end field

.field private sourceMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "+TK;+TV;>;"
        }
    .end annotation
.end field

.field private valueReferenceType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x10

    .line 149
    iput v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->initialCapacity:I

    const/high16 v1, 0x3f400000    # 0.75f

    .line 150
    iput v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->loadFactor:F

    .line 151
    iput v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->concurrencyLevel:I

    .line 152
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->DEFAULT_KEY_TYPE:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    iput-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->keyReferenceType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    .line 153
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->DEFAULT_VALUE_TYPE:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    iput-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->valueReferenceType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    .line 154
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->DEFAULT_OPTIONS:Ljava/util/EnumSet;

    iput-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->options:Ljava/util/EnumSet;

    .line 155
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->DEFAULT_SOURCE_MAP:Ljava/util/Map;

    iput-object v0, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->sourceMap:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public bridge synthetic get()Ljava/lang/Object;
    .locals 1

    .line 145
    invoke-virtual {p0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->get()Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    move-result-object v0

    return-object v0
.end method

.method public get()Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap<",
            "TK;TV;>;"
        }
    .end annotation

    .line 185
    new-instance v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;

    iget v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->initialCapacity:I

    iget v2, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->loadFactor:F

    iget v3, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->concurrencyLevel:I

    iget-object v4, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->keyReferenceType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    iget-object v5, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->valueReferenceType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    iget-object v6, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->options:Ljava/util/EnumSet;

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v7}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;-><init>(IFILorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;Ljava/util/EnumSet;Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$1;)V

    .line 187
    iget-object v1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->sourceMap:Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 188
    invoke-virtual {v0, v1}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap;->putAll(Ljava/util/Map;)V

    :cond_0
    return-object v0
.end method

.method public setConcurrencyLevel(I)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 200
    iput p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->concurrencyLevel:I

    return-object p0
.end method

.method public setInitialCapacity(I)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 211
    iput p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->initialCapacity:I

    return-object p0
.end method

.method public setKeyReferenceType(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;",
            ")",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 222
    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->keyReferenceType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    return-object p0
.end method

.method public setLoadFactor(F)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F)",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 233
    iput p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->loadFactor:F

    return-object p0
.end method

.method public setOptions(Ljava/util/EnumSet;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/EnumSet<",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Option;",
            ">;)",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 244
    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->options:Ljava/util/EnumSet;

    return-object p0
.end method

.method public setSourceMap(Ljava/util/Map;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "+TK;+TV;>;)",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 255
    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->sourceMap:Ljava/util/Map;

    return-object p0
.end method

.method public setValueReferenceType(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;",
            ")",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 266
    iput-object p1, p0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->valueReferenceType:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    return-object p0
.end method

.method public softKeys()Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 276
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;->SOFT:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->setKeyReferenceType(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;

    return-object p0
.end method

.method public softValues()Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 286
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;->SOFT:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->setValueReferenceType(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;

    return-object p0
.end method

.method public strongKeys()Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 296
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;->STRONG:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->setKeyReferenceType(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;

    return-object p0
.end method

.method public strongValues()Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 306
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;->STRONG:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->setValueReferenceType(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;

    return-object p0
.end method

.method public weakKeys()Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 316
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;->WEAK:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->setKeyReferenceType(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;

    return-object p0
.end method

.method public weakValues()Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder<",
            "TK;TV;>;"
        }
    .end annotation

    .line 326
    sget-object v0, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;->WEAK:Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;

    invoke-virtual {p0, v0}, Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;->setValueReferenceType(Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$ReferenceType;)Lorg/apache/commons/collections4/map/ConcurrentReferenceHashMap$Builder;

    return-object p0
.end method
