.class public Lcom/reandroid/dex/key/PrimitiveKey$CharKey;
.super Lcom/reandroid/dex/key/PrimitiveKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "CharKey"
.end annotation


# instance fields
.field private final value:C


# direct methods
.method public constructor <init>(C)V
    .locals 0

    .line 242
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey;-><init>()V

    .line 243
    iput-char p1, p0, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value:C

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

    .line 289
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value()C

    move-result v0

    invoke-static {v0}, Lcom/reandroid/dex/common/DexUtils;->quoteChar(C)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->append(Ljava/lang/CharSequence;)Lcom/reandroid/dex/smali/SmaliWriter;

    return-void
.end method

.method public asObject()Ljava/lang/Character;
    .locals 1

    .line 251
    iget-char v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value:C

    invoke-static {v0}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 1

    .line 237
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->asObject()Ljava/lang/Character;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 281
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 284
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value()C

    move-result v2

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value()C

    move-result p1

    if-ne v2, p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public getValueAsLong()J
    .locals 2

    .line 260
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value()C

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 1

    .line 274
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value()C

    move-result v0

    return v0
.end method

.method public isChar()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 294
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value()C

    move-result v0

    invoke-static {v0}, Lcom/reandroid/dex/common/DexUtils;->quoteChar(C)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public value()C
    .locals 1

    .line 247
    iget-char v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$CharKey;->value:C

    return v0
.end method

.method public valueType()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 265
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_C:Lcom/reandroid/dex/key/TypeKey;

    return-object v0
.end method

.method public width()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
