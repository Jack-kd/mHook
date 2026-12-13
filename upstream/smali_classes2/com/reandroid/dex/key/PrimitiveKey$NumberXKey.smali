.class public Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;
.super Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;
.source "PrimitiveKey.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/key/PrimitiveKey;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "NumberXKey"
.end annotation


# instance fields
.field private final value:J

.field private final width:I


# direct methods
.method public constructor <init>(IJ)V
    .locals 0

    .line 627
    invoke-direct {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberKey;-><init>()V

    .line 628
    iput p1, p0, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->width:I

    .line 629
    iput-wide p2, p0, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->value:J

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

    .line 687
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->value()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/reandroid/dex/smali/SmaliWriter;->appendHex(J)V

    return-void
.end method

.method public asObject()Ljava/lang/Number;
    .locals 4

    .line 637
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->width()I

    move-result v0

    .line 638
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->value()J

    move-result-wide v1

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    long-to-int v0, v1

    int-to-byte v0, v0

    .line 640
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    long-to-int v0, v1

    int-to-short v0, v0

    .line 643
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    return-object v0

    :cond_1
    const/4 v3, 0x4

    if-ne v0, v3, :cond_2

    long-to-int v0, v1

    .line 646
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :cond_2
    const/16 v3, 0x8

    if-ne v0, v3, :cond_3

    .line 649
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0

    .line 651
    :cond_3
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->width()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->value()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/reandroid/utils/NumberX;->valueOf(IJ)Lcom/reandroid/utils/NumberX;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic asObject()Ljava/lang/Object;
    .locals 1

    .line 621
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->asObject()Ljava/lang/Number;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 679
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_0

    .line 682
    :cond_1
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->value()J

    move-result-wide v2

    check-cast p1, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;

    invoke-virtual {p1}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->value()J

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

    .line 659
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->value()J

    move-result-wide v0

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    .line 672
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->value()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    return v0
.end method

.method public isX()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 691
    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->width()I

    move-result v0

    invoke-virtual {p0}, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->value()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/reandroid/utils/NumberX;->toHexString(IJ)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public value()J
    .locals 2

    .line 633
    iget-wide v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->value:J

    return-wide v0
.end method

.method public valueType()Lcom/reandroid/dex/key/TypeKey;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public width()I
    .locals 1

    .line 655
    iget v0, p0, Lcom/reandroid/dex/key/PrimitiveKey$NumberXKey;->width:I

    return v0
.end method
