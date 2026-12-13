.class public Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;
.super Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IntegerKey"
.end annotation


# instance fields
.field private final value:I


# direct methods
.method public constructor <init>(I)V
    .locals 0

    .line 445
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;-><init>()V

    .line 446
    iput p1, p0, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value:I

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

    .line 492
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(I)V

    return-void
.end method

.method public asObject()Ljava/lang/Integer;
    .locals 1

    .line 454
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic asObject()Ljava/lang/Number;
    .locals 1

    .line 440
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->asObject()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 1

    .line 440
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->asObject()Ljava/lang/Integer;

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

    .line 484
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 487
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result v2

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result p1

    if-ne v2, p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public getValueAsLong()J
    .locals 2

    .line 463
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 1

    .line 477
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value()I

    move-result v0

    return v0
.end method

.method public isInteger()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 497
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->asObject()Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->toSignedHex(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public value()I
    .locals 1

    .line 450
    iget v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$IntegerKey;->value:I

    return v0
.end method

.method public valueType()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 468
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_I:Lcom/reandroid/dex/key/TypeKey;

    return-object v0
.end method

.method public width()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method
