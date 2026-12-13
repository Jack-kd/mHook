.class public Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;
.super Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "DoubleKey"
.end annotation


# instance fields
.field private final value:D


# direct methods
.method public constructor <init>(D)V
    .locals 0

    .line 303
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;-><init>()V

    .line 304
    iput-wide p1, p0, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value:D

    return-void
.end method


# virtual methods
.method public append(Lcom/reandroid/dex/smali/SmaliWriter;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 359
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->append(D)V

    return-void
.end method

.method public asObject()Ljava/lang/Double;
    .locals 2

    .line 312
    iget-wide v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value:D

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic asObject()Ljava/lang/Number;
    .locals 1

    .line 298
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->asObject()Ljava/lang/Double;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 1

    .line 298
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->asObject()Ljava/lang/Double;

    move-result-object v0

    return-object v0
.end method

.method public compareTo(Ljava/lang/Object;)I
    .locals 4

    if-ne p1, p0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 337
    :cond_0
    instance-of v0, p1, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;

    if-nez v0, :cond_1

    .line 338
    invoke-static {p0, p1}, Lcom/reandroid/utils/StringsUtil;->compareToString(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1

    .line 340
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value()D

    move-result-wide v0

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value()D

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Double;->compare(DD)I

    move-result p1

    return p1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 351
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 354
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v2

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v4

    cmp-long p1, v2, v4

    if-nez p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public getValueAsLong()J
    .locals 2

    .line 321
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->doubleToLongBits(D)J

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    .line 344
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->hashCode(D)I

    move-result v0

    return v0
.end method

.method public isDouble()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 364
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->toString(D)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public value()D
    .locals 2

    .line 308
    iget-wide v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$DoubleKey;->value:D

    return-wide v0
.end method

.method public valueType()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 325
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_D:Lcom/reandroid/dex/key/TypeKey;

    return-object v0
.end method

.method public width()I
    .locals 1

    const/16 v0, 0x8

    return v0
.end method
