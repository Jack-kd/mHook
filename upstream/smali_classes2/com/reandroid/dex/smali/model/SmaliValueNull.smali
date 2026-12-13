.class public Lcom/reandroid/dex/smali/model/SmaliValueNull;
.super Lcom/reandroid/dex/smali/model/SmaliValue;
.source "SmaliValueNull.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/reandroid/dex/smali/model/SmaliValue;-><init>()V

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 49
    const-string v0, "null"

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public bridge synthetic getKey()Lcom/reandroid/dex/key/Key;
    .locals 1

    .line 27
    invoke-virtual {p0}, Lcom/reandroid/dex/smali/model/SmaliValueNull;->getKey()Lcom/reandroid/dex/key/NullValueKey;

    move-result-object v0

    return-object v0
.end method

.method public getKey()Lcom/reandroid/dex/key/NullValueKey;
    .locals 1

    .line 40
    sget-object v0, Lcom/reandroid/dex/key/NullValueKey;->INSTANCE:Lcom/reandroid/dex/key/NullValueKey;

    return-object v0
.end method

.method public getValueType()Lcom/reandroid/dex/value/DexValueType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/reandroid/dex/value/DexValueType<",
            "*>;"
        }
    .end annotation

    .line 35
    sget-object v0, Lcom/reandroid/dex/value/DexValueType;->NULL:Lcom/reandroid/dex/value/DexValueType;

    return-object v0
.end method

.method public parse(Lcom/reandroid/dex/smali/SmaliReader;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    invoke-virtual {p1}, Lcom/reandroid/dex/smali/SmaliReader;->skipSpaces()Z

    const/4 v0, 0x4

    .line 54
    new-array v1, v0, [B

    fill-array-data v1, :array_0

    .line 55
    invoke-virtual {p1, v1}, Lcom/reandroid/dex/smali/SmaliReader;->startsWith([B)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 56
    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliReader;->skip(I)V

    return-void

    .line 58
    :cond_0
    new-instance v0, Lcom/reandroid/dex/smali/SmaliParseException;

    const-string v1, "Not \'null\' value"

    invoke-direct {v0, v1, p1}, Lcom/reandroid/dex/smali/SmaliParseException;-><init>(Ljava/lang/String;Lcom/reandroid/dex/smali/SmaliReader;)V

    throw v0

    nop

    :array_0
    .array-data 1
        0x6et
        0x75t
        0x6ct
        0x6ct
    .end array-data
.end method

.method public setKey(Lcom/reandroid/dex/key/Key;)V
    .locals 0

    .line 44
    check-cast p1, Lcom/reandroid/dex/key/NullValueKey;

    return-void
.end method
