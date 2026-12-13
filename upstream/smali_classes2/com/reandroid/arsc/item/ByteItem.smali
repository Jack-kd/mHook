.class public Lcom/reandroid/arsc/item/ByteItem;
.super Lcom/reandroid/arsc/item/BlockItem;
.source "ByteItem.java"

# interfaces
.implements Lcom/reandroid/arsc/item/IntegerReference;
.implements Lcom/reandroid/arsc/base/DirectStreamReader;


# static fields
.field public static final CREATOR:Lcom/reandroid/arsc/base/Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/reandroid/arsc/base/Creator<",
            "Lcom/reandroid/arsc/item/ByteItem;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 67
    new-instance v0, Lcom/reandroid/arsc/item/ByteItem$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/reandroid/arsc/item/ByteItem$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Lcom/reandroid/arsc/item/ByteItem;->CREATOR:Lcom/reandroid/arsc/base/Creator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    .line 25
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/BlockItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method public get()I
    .locals 1

    .line 53
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result v0

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public getBit(I)Z
    .locals 1

    .line 29
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result v0

    shr-int p1, v0, p1

    const/4 v0, 0x1

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getByte()B
    .locals 2

    .line 49
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x0

    aget-byte v0, v0, v1

    return v0
.end method

.method public putBit(IZ)V
    .locals 2

    .line 32
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result v0

    shr-int v1, v0, p1

    if-eqz p2, :cond_0

    or-int/lit8 p2, v1, 0x1

    goto :goto_0

    :cond_0
    and-int/lit16 p2, v1, 0xfe

    :goto_0
    shl-int/2addr p2, p1

    rsub-int/lit8 p1, p1, 0x8

    const/16 v1, 0xff

    shr-int p1, v1, p1

    and-int/2addr p1, v0

    or-int/2addr p1, p2

    int-to-byte p1, p1

    .line 43
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    return-void
.end method

.method public set(B)V
    .locals 2

    .line 46
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x0

    aput-byte p1, v0, v1

    return-void
.end method

.method public set(I)V
    .locals 0

    int-to-byte p1, p1

    .line 57
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/ByteItem;->set(B)V

    return-void
.end method

.method public toHex()Ljava/lang/String;
    .locals 1

    .line 60
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result v0

    invoke-static {v0}, Lcom/reandroid/utils/HexUtil;->toHex2(B)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 64
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/ByteItem;->getByte()B

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
