.class public Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;
.super Ljava/lang/Object;
.source "QMUISectionDiffCallback.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "IndexGenerationInfo"
.end annotation


# instance fields
.field private currentPosition:I

.field private itemIndexArray:Landroid/util/SparseIntArray;

.field private sectionIndexArray:Landroid/util/SparseIntArray;


# direct methods
.method private constructor <init>(Landroid/util/SparseIntArray;Landroid/util/SparseIntArray;)V
    .locals 0

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 259
    iput-object p1, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->sectionIndexArray:Landroid/util/SparseIntArray;

    .line 260
    iput-object p2, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->itemIndexArray:Landroid/util/SparseIntArray;

    const/4 p1, 0x0

    .line 261
    iput p1, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->currentPosition:I

    return-void
.end method

.method synthetic constructor <init>(Landroid/util/SparseIntArray;Landroid/util/SparseIntArray;Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$1;)V
    .locals 0

    .line 253
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;-><init>(Landroid/util/SparseIntArray;Landroid/util/SparseIntArray;)V

    return-void
.end method

.method static synthetic access$100(Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;II)V
    .locals 0

    .line 253
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->appendIndex(II)V

    return-void
.end method

.method private final appendIndex(II)V
    .locals 2

    if-ltz p1, :cond_0

    .line 278
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->sectionIndexArray:Landroid/util/SparseIntArray;

    iget v1, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->currentPosition:I

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseIntArray;->append(II)V

    .line 279
    iget-object p1, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->itemIndexArray:Landroid/util/SparseIntArray;

    iget v0, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->currentPosition:I

    invoke-virtual {p1, v0, p2}, Landroid/util/SparseIntArray;->append(II)V

    .line 280
    iget p1, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->currentPosition:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->currentPosition:I

    return-void

    .line 276
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "use appendWholeListCustomIndex for whole list"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private final appendWholeListIndex(I)V
    .locals 3

    .line 293
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->sectionIndexArray:Landroid/util/SparseIntArray;

    iget v1, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->currentPosition:I

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->append(II)V

    .line 294
    iget-object v0, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->itemIndexArray:Landroid/util/SparseIntArray;

    iget v1, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->currentPosition:I

    invoke-virtual {v0, v1, p1}, Landroid/util/SparseIntArray;->append(II)V

    .line 295
    iget p1, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->currentPosition:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->currentPosition:I

    return-void
.end method


# virtual methods
.method public final appendCustomIndex(II)V
    .locals 1

    add-int/lit16 p2, p2, -0x3e8

    .line 267
    invoke-static {p2}, Lcom/qmuiteam/qmui/widget/section/QMUISection;->isCustomItemIndex(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 271
    invoke-direct {p0, p1, p2}, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->appendIndex(II)V

    return-void

    .line 268
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Index conflicts with index used internally, please use negative number for custom item"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final appendWholeListCustomIndex(I)V
    .locals 1

    add-int/lit16 p1, p1, -0x3e8

    .line 285
    invoke-static {p1}, Lcom/qmuiteam/qmui/widget/section/QMUISection;->isCustomItemIndex(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 289
    invoke-direct {p0, p1}, Lcom/qmuiteam/qmui/widget/section/QMUISectionDiffCallback$IndexGenerationInfo;->appendWholeListIndex(I)V

    return-void

    .line 286
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Index conflicts with index used internally, please use negative number for custom item"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
