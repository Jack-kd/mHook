.class Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;
.super Lcom/reandroid/common/TextPosition;
.source "SmaliReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reandroid/dex/smali/SmaliReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "SmaliTextPosition"
.end annotation


# instance fields
.field private byteSource:Lcom/reandroid/common/ByteSource;

.field private final position:I

.field private final withDescription:Z


# direct methods
.method public constructor <init>(Lcom/reandroid/common/ByteSource;IZ)V
    .locals 0

    .line 668
    invoke-direct {p0}, Lcom/reandroid/common/TextPosition;-><init>()V

    .line 669
    iput-object p1, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->byteSource:Lcom/reandroid/common/ByteSource;

    .line 670
    iput p2, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->position:I

    .line 671
    iput-boolean p3, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->withDescription:Z

    return-void
.end method

.method private computePositionDescription(Lcom/reandroid/common/ByteSource;)Ljava/lang/String;
    .locals 7

    .line 711
    iget-boolean v0, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->withDescription:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 714
    :cond_0
    iget v0, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->position:I

    .line 715
    invoke-interface {p1}, Lcom/reandroid/common/ByteSource;->length()I

    move-result v1

    if-lt v0, v1, :cond_1

    .line 716
    const-string p1, "EOF"

    return-object p1

    .line 718
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move v2, v0

    .line 721
    :goto_0
    invoke-interface {p1, v2}, Lcom/reandroid/common/ByteSource;->read(I)B

    move-result v3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_3

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 727
    :cond_3
    :goto_1
    invoke-interface {p1, v2}, Lcom/reandroid/common/ByteSource;->read(I)B

    move-result v3

    if-ne v3, v4, :cond_4

    add-int/lit8 v2, v2, 0x1

    :cond_4
    sub-int v3, v0, v2

    const/16 v5, 0x26

    if-le v3, v5, :cond_5

    add-int/lit8 v2, v0, -0x26

    .line 735
    :cond_5
    invoke-interface {p1}, Lcom/reandroid/common/ByteSource;->length()I

    move-result v3

    sub-int/2addr v3, v0

    const/4 v6, 0x1

    if-le v3, v6, :cond_6

    .line 736
    invoke-interface {p1, v2, v4}, Lcom/reandroid/common/ByteSource;->indexOf(IB)I

    move-result v3

    goto :goto_2

    :cond_6
    const/4 v3, -0x1

    :goto_2
    if-gez v3, :cond_8

    if-nez v0, :cond_7

    move v3, v2

    goto :goto_3

    :cond_7
    move v3, v0

    .line 744
    :goto_3
    invoke-interface {p1}, Lcom/reandroid/common/ByteSource;->length()I

    move-result v6

    sub-int/2addr v6, v0

    add-int/2addr v3, v6

    :cond_8
    sub-int v6, v3, v0

    if-le v6, v5, :cond_9

    add-int/lit8 v3, v0, 0x26

    :cond_9
    move v5, v2

    :goto_4
    if-ge v5, v3, :cond_a

    .line 750
    invoke-interface {p1, v5}, Lcom/reandroid/common/ByteSource;->read(I)B

    move-result v6

    and-int/lit16 v6, v6, 0xff

    int-to-char v6, v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 752
    :cond_a
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_5
    if-ge v2, v0, :cond_b

    const/16 p1, 0x20

    .line 754
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_b
    const/16 p1, 0x5e

    .line 756
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 757
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private computeValues()V
    .locals 9

    .line 685
    iget-object v0, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->byteSource:Lcom/reandroid/common/ByteSource;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 689
    iput-object v1, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->byteSource:Lcom/reandroid/common/ByteSource;

    const/4 v2, 0x1

    .line 693
    :try_start_0
    iget v3, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->position:I

    invoke-interface {v0}, Lcom/reandroid/common/ByteSource;->length()I

    move-result v4

    invoke-static {v3, v4}, Lcom/reandroid/utils/NumbersUtil;->min(II)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x0

    move v5, v2

    move v6, v5

    :goto_0
    if-ge v4, v3, :cond_2

    .line 695
    :try_start_1
    invoke-interface {v0, v4}, Lcom/reandroid/common/ByteSource;->read(I)B

    move-result v7

    const/16 v8, 0xa

    if-ne v7, v8, :cond_1

    add-int/lit8 v5, v5, 0x1

    move v6, v2

    goto :goto_1

    :cond_1
    add-int/lit8 v6, v6, 0x1

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 702
    :cond_2
    invoke-direct {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->computePositionDescription(Lcom/reandroid/common/ByteSource;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->setDescription(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    move v2, v5

    goto :goto_2

    :catchall_1
    move-exception v0

    move v6, v2

    .line 704
    :goto_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->setDescription(Ljava/lang/String;)V

    move v5, v2

    .line 706
    :goto_3
    invoke-virtual {p0, v5}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->setLineNumber(I)V

    .line 707
    invoke-virtual {p0, v6}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->setColumnNumber(I)V

    .line 708
    iput-object v1, p0, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->byteSource:Lcom/reandroid/common/ByteSource;

    return-void
.end method


# virtual methods
.method public getColumnNumber()I
    .locals 1

    .line 681
    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->computeValues()V

    .line 682
    invoke-super {p0}, Lcom/reandroid/common/TextPosition;->getColumnNumber()I

    move-result v0

    return v0
.end method

.method public getLineNumber()I
    .locals 1

    .line 676
    invoke-direct {p0}, Lcom/reandroid/dex/smali/SmaliReader$SmaliTextPosition;->computeValues()V

    .line 677
    invoke-super {p0}, Lcom/reandroid/common/TextPosition;->getLineNumber()I

    move-result v0

    return v0
.end method
