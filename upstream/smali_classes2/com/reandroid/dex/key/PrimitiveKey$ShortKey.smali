.class public Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;
.super Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ShortKey"
.end annotation


# instance fields
.field private final value:S


# direct methods
.method public constructor <init>(S)V
    .locals 0

    .line 566
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;-><init>()V

    .line 567
    iput-short p1, p0, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value:S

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

    .line 613
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result v0

    invoke-virtual {p1, v0}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(S)V

    return-void
.end method

.method public bridge synthetic asObject()Ljava/lang/Number;
    .locals 1

    .line 561
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->asObject()Ljava/lang/Short;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 1

    .line 561
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->asObject()Ljava/lang/Short;

    move-result-object v0

    return-object v0
.end method

.method public asObject()Ljava/lang/Short;
    .locals 1

    .line 575
    iget-short v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value:S

    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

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

    .line 605
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 608
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result v2

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result p1

    if-ne v2, p1, :cond_2

    return v0

    :cond_2
    :goto_0
    return v1
.end method

.method public getValueAsLong()J
    .locals 2

    .line 584
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 1

    .line 598
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result v0

    return v0
.end method

.method public isShort()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 617
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value()S

    move-result v1

    invoke-static {v1}, Lcom/reandroid/utils/HexUtil;->toSignedHex(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "S"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public value()S
    .locals 1

    .line 571
    iget-short v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$ShortKey;->value:S

    return v0
.end method

.method public valueType()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    .line 589
    sget-object v0, Lcom/reandroid/dex/key/TypeKey;->TYPE_S:Lcom/reandroid/dex/key/TypeKey;

    return-object v0
.end method

.method public width()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method
