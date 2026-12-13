.class public Lnet/dongliu/apk/parser/struct/resource/TypeSpec;
.super Ljava/lang/Object;
.source "TypeSpec.java"


# instance fields
.field private entryFlags:[J

.field private id:S

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    invoke-virtual {p1}, Lnet/dongliu/apk/parser/struct/resource/TypeSpecHeader;->getId()S

    move-result p1

    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->id:S

    return-void
.end method


# virtual methods
.method public exists(I)Z
    .locals 1

    .line 17
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->entryFlags:[J

    array-length v0, v0

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getEntryFlags()[J
    .locals 1

    .line 21
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->entryFlags:[J

    return-object v0
.end method

.method public getId()S
    .locals 1

    .line 37
    iget-short v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->id:S

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 29
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->name:Ljava/lang/String;

    return-object v0
.end method

.method public setEntryFlags([J)V
    .locals 0

    .line 25
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->entryFlags:[J

    return-void
.end method

.method public setId(S)V
    .locals 0

    .line 41
    iput-short p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->id:S

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 33
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->name:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TypeSpec{name=\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', id="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-short v1, p0, Lnet/dongliu/apk/parser/struct/resource/TypeSpec;->id:S

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
