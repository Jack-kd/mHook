.class public Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;
.super Ljava/lang/Object;
.source "ResourceEntry.java"


# static fields
.field public static final FLAG_COMPLEX:I = 0x1

.field public static final FLAG_PUBLIC:I = 0x2


# instance fields
.field private flags:I

.field private key:Ljava/lang/String;

.field private size:I

.field private value:Lnet/dongliu/apk/parser/struct/ResourceValue;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getFlags()I
    .locals 1

    .line 57
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->flags:I

    return v0
.end method

.method public getKey()Ljava/lang/String;
    .locals 1

    .line 65
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->key:Ljava/lang/String;

    return-object v0
.end method

.method public getSize()I
    .locals 1

    .line 49
    iget v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->size:I

    return v0
.end method

.method public getValue()Lnet/dongliu/apk/parser/struct/ResourceValue;
    .locals 1
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 74
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->value:Lnet/dongliu/apk/parser/struct/ResourceValue;

    return-object v0
.end method

.method public setFlags(I)V
    .locals 0

    .line 61
    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->flags:I

    return-void
.end method

.method public setKey(Ljava/lang/String;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->key:Ljava/lang/String;

    return-void
.end method

.method public setSize(I)V
    .locals 0

    .line 53
    iput p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->size:I

    return-void
.end method

.method public setValue(Lnet/dongliu/apk/parser/struct/ResourceValue;)V
    .locals 0
    .param p1    # Lnet/dongliu/apk/parser/struct/ResourceValue;
        .annotation runtime Ljavax/annotation/Nullable;
        .end annotation
    .end param
    .annotation runtime Ljavax/annotation/Nullable;
    .end annotation

    .line 79
    iput-object p1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->value:Lnet/dongliu/apk/parser/struct/ResourceValue;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 84
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ResourceEntry{size="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->size:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flags="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->flags:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", key=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\', value="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->value:Lnet/dongliu/apk/parser/struct/ResourceValue;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lnet/dongliu/apk/parser/struct/resource/ResourceEntry;->value:Lnet/dongliu/apk/parser/struct/ResourceValue;

    if-eqz v0, :cond_0

    .line 42
    invoke-virtual {v0, p1, p2}, Lnet/dongliu/apk/parser/struct/ResourceValue;->toStringValue(Lnet/dongliu/apk/parser/struct/resource/ResourceTable;Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 44
    :cond_0
    const-string p1, "null"

    return-object p1
.end method
