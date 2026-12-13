.class public Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;
.super Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;
.source "ResourceMapEntry.java"


# instance fields
.field private count:J

.field private parent:J

.field private resourceTableMaps:[Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;


# direct methods
.method public constructor <init>(Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;)V
    .locals 1

    .line 20
    invoke-direct {p0}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;-><init>()V

    .line 21
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->getSize()I

    move-result v0

    invoke-virtual {p0, v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->setSize(I)V

    .line 22
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->getFlags()I

    move-result v0

    invoke-virtual {p0, v0}, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->setFlags(I)V

    .line 23
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->setKey(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getCount()J
    .locals 2

    .line 35
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->count:J

    return-wide v0
.end method

.method public getParent()J
    .locals 2

    .line 27
    iget-wide v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->parent:J

    return-wide v0
.end method

.method public getResourceTableMaps()[Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;
    .locals 1

    .line 43
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->resourceTableMaps:[Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;

    return-object v0
.end method

.method public setCount(J)V
    .locals 0

    .line 39
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->count:J

    return-void
.end method

.method public setParent(J)V
    .locals 0

    .line 31
    iput-wide p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->parent:J

    return-void
.end method

.method public setResourceTableMaps([Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->resourceTableMaps:[Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 65
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ResourceMapEntry{parent="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->parent:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", count="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->count:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", resourceTableMaps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->resourceTableMaps:[Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;

    .line 68
    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 0

    .line 56
    iget-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceMapEntry;->resourceTableMaps:[Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;

    array-length p2, p1

    if-lez p2, :cond_0

    const/4 p2, 0x0

    .line 57
    aget-object p1, p1, p2

    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/ResourceTableMap;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method
