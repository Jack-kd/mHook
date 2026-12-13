.class Lcom/reandroid/arsc/item/OffsetItem$Offset16;
.super Lcom/reandroid/arsc/item/OffsetItem;
.source "OffsetItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/arsc/item/OffsetItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Offset16"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x2

    .line 160
    invoke-direct {p0, v0}, Lcom/reandroid/arsc/item/OffsetItem;-><init>(I)V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/reandroid/arsc/item/OffsetItem;)I
    .locals 0

    .line 187
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Offset16;->compareIdx(Lcom/reandroid/arsc/item/OffsetItem;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 157
    check-cast p1, Lcom/reandroid/arsc/item/OffsetItem;

    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Offset16;->compareTo(Lcom/reandroid/arsc/item/OffsetItem;)I

    move-result p1

    return p1
.end method

.method protected readOffset()I
    .locals 2

    .line 165
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem$Offset16;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/reandroid/arsc/item/OffsetItem$Offset16;->getShortUnsigned([BI)I

    move-result v0

    .line 166
    sget v1, Lcom/reandroid/arsc/item/OffsetItem$Offset16;->NO_ENTRY16:I

    if-ne v0, v1, :cond_0

    .line 167
    sget v0, Lcom/reandroid/arsc/item/OffsetItem$Offset16;->NO_ENTRY:I

    return v0

    :cond_0
    mul-int/lit8 v0, v0, 0x4

    return v0
.end method

.method protected writeOffset(I)V
    .locals 2

    .line 176
    sget v0, Lcom/reandroid/arsc/item/OffsetItem$Offset16;->NO_ENTRY:I

    if-ne p1, v0, :cond_0

    .line 177
    sget p1, Lcom/reandroid/arsc/item/OffsetItem$Offset16;->NO_ENTRY16:I

    goto :goto_0

    .line 179
    :cond_0
    div-int/lit8 p1, p1, 0x4

    .line 180
    invoke-virtual {p0, p1}, Lcom/reandroid/arsc/item/OffsetItem$Offset16;->validateValueRange(I)V

    .line 182
    :goto_0
    invoke-virtual {p0}, Lcom/reandroid/arsc/item/OffsetItem$Offset16;->getBytesInternal()[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lcom/reandroid/arsc/item/OffsetItem$Offset16;->putShort([BII)V

    return-void
.end method
