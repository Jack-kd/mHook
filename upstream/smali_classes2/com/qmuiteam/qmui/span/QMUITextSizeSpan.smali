.class public Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;
.super Landroid/text/style/ReplacementSpan;
.source "QMUITextSizeSpan.java"


# instance fields
.field private mPaint:Landroid/graphics/Paint;

.field private mTextSize:I

.field private mTypeface:Landroid/graphics/Typeface;

.field private mVerticalOffset:I


# direct methods
.method public constructor <init>(II)V
    .locals 1

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, p2, v0}, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;-><init>(IILandroid/graphics/Typeface;)V

    return-void
.end method

.method public constructor <init>(IILandroid/graphics/Typeface;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Landroid/text/style/ReplacementSpan;-><init>()V

    .line 44
    iput p1, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mTextSize:I

    .line 45
    iput p2, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mVerticalOffset:I

    .line 46
    iput-object p3, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mTypeface:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;Ljava/lang/CharSequence;IIFIIILandroid/graphics/Paint;)V
    .locals 7

    .line 67
    iget p6, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mVerticalOffset:I

    add-int/2addr p7, p6

    int-to-float v5, p7

    .line 68
    iget-object v6, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    move-object v0, p1

    move-object v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getSize(Landroid/graphics/Paint;Ljava/lang/CharSequence;IILandroid/graphics/Paint$FontMetricsInt;)I
    .locals 2

    .line 51
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v0, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    .line 52
    iget v1, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mTextSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 53
    iget-object v0, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mTypeface:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 54
    iget v0, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mTextSize:I

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result p1

    cmpl-float p1, v0, p1

    if-lez p1, :cond_0

    if-eqz p5, :cond_0

    .line 55
    iget-object p1, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object p1

    .line 56
    iget v0, p1, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iput v0, p5, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    .line 57
    iget v0, p1, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    iput v0, p5, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    .line 58
    iget v0, p1, Landroid/graphics/Paint$FontMetricsInt;->top:I

    iput v0, p5, Landroid/graphics/Paint$FontMetricsInt;->top:I

    .line 59
    iget p1, p1, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iput p1, p5, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    .line 61
    :cond_0
    iget-object p1, p0, Lcom/qmuiteam/qmui/span/QMUITextSizeSpan;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4}, Landroid/graphics/Paint;->measureText(Ljava/lang/CharSequence;II)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method
