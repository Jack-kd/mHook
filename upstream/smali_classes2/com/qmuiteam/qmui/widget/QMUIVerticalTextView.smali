.class public Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;
.super Landroidx/appcompat/widget/AppCompatTextView;
.source "QMUIVerticalTextView.java"


# instance fields
.field private mIsVerticalMode:Z

.field private mLineBreakIndex:[I

.field private mLineCount:I

.field private mLineWidths:[F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 48
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 41
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mIsVerticalMode:Z

    .line 49
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 53
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    .line 41
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mIsVerticalMode:Z

    .line 54
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 41
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mIsVerticalMode:Z

    .line 59
    invoke-direct {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->init()V

    return-void
.end method

.method private init()V
    .locals 0

    return-void
.end method

.method private static isCJKCharacter(I)Z
    .locals 1

    .line 234
    invoke-static {p0}, Ljava/lang/Character$UnicodeBlock;->of(I)Ljava/lang/Character$UnicodeBlock;

    move-result-object p0

    .line 236
    sget-object v0, Ljava/lang/Character$UnicodeBlock;->CJK_UNIFIED_IDEOGRAPHS:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->CJK_COMPATIBILITY_IDEOGRAPHS:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->CJK_UNIFIED_IDEOGRAPHS_EXTENSION_A:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->HALFWIDTH_AND_FULLWIDTH_FORMS:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->HANGUL_SYLLABLES:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->HANGUL_JAMO:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->HANGUL_COMPATIBILITY_JAMO:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->HIRAGANA:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->KATAKANA:Ljava/lang/Character$UnicodeBlock;

    if-eq p0, v0, :cond_1

    sget-object v0, Ljava/lang/Character$UnicodeBlock;->KATAKANA_PHONETIC_EXTENSIONS:Ljava/lang/Character$UnicodeBlock;

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public isVerticalMode()Z
    .locals 1

    .line 265
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mIsVerticalMode:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 170
    iget-boolean v0, p0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mIsVerticalMode:Z

    if-nez v0, :cond_0

    .line 171
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatTextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void

    .line 173
    :cond_0
    iget v0, p0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineCount:I

    if-nez v0, :cond_1

    return-void

    .line 177
    :cond_1
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v7

    .line 178
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getCurrentTextColor()I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 179
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getDrawableState()[I

    move-result-object v0

    iput-object v0, v7, Landroid/text/TextPaint;->drawableState:[I

    .line 180
    invoke-virtual {v7}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    .line 181
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toCharArray()[C

    move-result-object v2

    .line 183
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 186
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaddingRight()I

    move-result v3

    sub-int/2addr v1, v3

    int-to-float v1, v1

    iget-object v3, p0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineWidths:[F

    const/4 v4, 0x0

    aget v3, v3, v4

    sub-float/2addr v1, v3

    .line 188
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaddingTop()I

    move-result v3

    int-to-float v3, v3

    move v5, v1

    move v8, v5

    move v9, v3

    move v3, v4

    move v10, v3

    .line 190
    :goto_0
    array-length v1, v2

    if-ge v3, v1, :cond_7

    .line 191
    invoke-static {v2, v3}, Ljava/lang/Character;->codePointAt([CI)I

    move-result v1

    .line 192
    invoke-static {v1}, Ljava/lang/Character;->charCount(I)I

    move-result v4

    .line 193
    invoke-static {v1}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->isCJKCharacter(I)Z

    move-result v11

    .line 194
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v12

    if-nez v11, :cond_2

    const/high16 v1, 0x42b40000    # 90.0f

    .line 196
    invoke-virtual {p1, v1, v5, v9}, Landroid/graphics/Canvas;->rotate(FFF)V

    :cond_2
    if-nez v11, :cond_3

    .line 200
    iget-object v1, p0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineWidths:[F

    aget v1, v1, v10

    iget v6, v0, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iget v13, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    sub-int/2addr v6, v13

    int-to-float v6, v6

    sub-float/2addr v1, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v1, v6

    sub-float v1, v9, v1

    iget v6, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    int-to-float v6, v6

    sub-float/2addr v1, v6

    goto :goto_1

    :cond_3
    iget v1, v0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    int-to-float v1, v1

    sub-float v1, v9, v1

    :goto_1
    move v6, v1

    move-object v1, p1

    .line 203
    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    .line 204
    invoke-virtual {v1, v12}, Landroid/graphics/Canvas;->restoreToCount(I)V

    add-int p1, v3, v4

    .line 207
    array-length v6, v2

    if-ge p1, v6, :cond_6

    add-int/lit8 v6, v3, 0x1

    .line 210
    iget-object v12, p0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineBreakIndex:[I

    aget v12, v12, v10

    if-le v6, v12, :cond_4

    add-int/lit8 v6, v10, 0x1

    .line 211
    iget-object v12, p0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineWidths:[F

    array-length v13, v12

    if-ge v6, v13, :cond_4

    .line 214
    aget v3, v12, v6

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getLineSpacingMultiplier()F

    move-result v4

    mul-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getLineSpacingExtra()F

    move-result v4

    add-float/2addr v3, v4

    sub-float/2addr v8, v3

    .line 216
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaddingTop()I

    move-result v3

    int-to-float v3, v3

    move v9, v3

    move v10, v6

    move v5, v8

    goto :goto_3

    :cond_4
    if-nez v11, :cond_5

    .line 220
    invoke-virtual {v7, v2, v3, v4}, Landroid/text/TextPaint;->measureText([CII)F

    move-result v3

    goto :goto_2

    .line 222
    :cond_5
    iget v3, v0, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    iget v4, v0, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr v3, v4

    int-to-float v3, v3

    :goto_2
    add-float/2addr v9, v3

    :cond_6
    :goto_3
    move v3, p1

    move-object p1, v1

    goto :goto_0

    :cond_7
    move-object v1, p1

    .line 228
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 21

    move-object/from16 v0, p0

    .line 69
    invoke-super/range {p0 .. p2}, Landroidx/appcompat/widget/AppCompatTextView;->onMeasure(II)V

    .line 71
    iget-boolean v1, v0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mIsVerticalMode:Z

    if-eqz v1, :cond_e

    .line 72
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 73
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    .line 74
    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    .line 75
    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v4

    .line 77
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaddingLeft()I

    move-result v5

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaddingRight()I

    move-result v6

    add-int/2addr v5, v6

    int-to-float v5, v5

    .line 78
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaddingTop()I

    move-result v6

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaddingBottom()I

    move-result v7

    add-int/2addr v6, v7

    int-to-float v6, v6

    .line 79
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toCharArray()[C

    move-result-object v7

    .line 80
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v8

    .line 81
    invoke-virtual {v8}, Landroid/graphics/Paint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v9

    if-nez v2, :cond_0

    const v10, 0x7fffffff

    goto :goto_0

    :cond_0
    move v10, v4

    .line 84
    :goto_0
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaddingBottom()I

    move-result v11

    sub-int/2addr v10, v11

    .line 86
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaddingTop()I

    move-result v11

    int-to-float v11, v11

    const/4 v12, 0x0

    .line 89
    iput v12, v0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineCount:I

    .line 90
    array-length v13, v7

    const/4 v14, 0x1

    add-int/2addr v13, v14

    new-array v13, v13, [F

    iput-object v13, v0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineWidths:[F

    .line 91
    array-length v13, v7

    add-int/2addr v13, v14

    new-array v13, v13, [I

    iput-object v13, v0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineBreakIndex:[I

    move v13, v11

    move v15, v12

    move/from16 v16, v15

    move/from16 v17, v14

    .line 94
    :goto_1
    array-length v12, v7

    if-ge v15, v12, :cond_7

    .line 95
    invoke-static {v7, v15}, Ljava/lang/Character;->codePointAt([CI)I

    move-result v12

    .line 96
    invoke-static {v12}, Ljava/lang/Character;->charCount(I)I

    move-result v14

    .line 98
    invoke-static {v12}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->isCJKCharacter(I)Z

    move-result v12

    if-nez v12, :cond_1

    .line 103
    iget v12, v9, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    move/from16 v18, v5

    iget v5, v9, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr v12, v5

    int-to-float v5, v12

    .line 104
    invoke-virtual {v8, v7, v15, v14}, Landroid/graphics/Paint;->measureText([CII)F

    move-result v12

    goto :goto_2

    :cond_1
    move/from16 v18, v5

    .line 106
    invoke-virtual {v8, v7, v15, v14}, Landroid/graphics/Paint;->measureText([CII)F

    move-result v5

    .line 107
    iget v12, v9, Landroid/graphics/Paint$FontMetricsInt;->descent:I

    move/from16 v17, v5

    iget v5, v9, Landroid/graphics/Paint$FontMetricsInt;->ascent:I

    sub-int/2addr v12, v5

    int-to-float v12, v12

    move/from16 v5, v17

    :goto_2
    add-float v17, v11, v12

    move/from16 v19, v5

    int-to-float v5, v10

    cmpl-float v5, v17, v5

    if-lez v5, :cond_3

    if-lez v15, :cond_3

    cmpg-float v5, v13, v11

    if-gez v5, :cond_2

    goto :goto_3

    :cond_2
    move v11, v13

    .line 118
    :goto_3
    iget-object v5, v0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineBreakIndex:[I

    sub-int v13, v15, v14

    aput v13, v5, v16

    .line 119
    iget-object v5, v0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineWidths:[F

    aget v5, v5, v16

    add-float v5, v18, v5

    add-int/lit8 v16, v16, 0x1

    .line 122
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaddingTop()I

    move-result v13

    int-to-float v13, v13

    add-float/2addr v13, v12

    move/from16 v20, v13

    move v13, v11

    move/from16 v11, v20

    goto :goto_4

    :cond_3
    cmpg-float v5, v13, v17

    move/from16 v11, v17

    if-gez v5, :cond_4

    move v13, v11

    :cond_4
    move/from16 v5, v18

    .line 130
    :goto_4
    iget-object v12, v0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineWidths:[F

    aget v17, v12, v16

    cmpg-float v17, v17, v19

    if-gez v17, :cond_5

    .line 131
    aput v19, v12, v16

    :cond_5
    add-int/2addr v15, v14

    move/from16 v17, v5

    .line 134
    array-length v5, v7

    if-lt v15, v5, :cond_6

    .line 135
    aget v5, v12, v16

    add-float v5, v17, v5

    .line 136
    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getPaddingBottom()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v13

    goto :goto_5

    :cond_6
    move/from16 v5, v17

    :goto_5
    move/from16 v17, v14

    const/4 v14, 0x1

    goto/16 :goto_1

    :cond_7
    move/from16 v18, v5

    .line 139
    array-length v5, v7

    if-lez v5, :cond_8

    add-int/lit8 v5, v16, 0x1

    .line 140
    iput v5, v0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineCount:I

    .line 141
    iget-object v5, v0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineBreakIndex:[I

    array-length v7, v7

    sub-int v7, v7, v17

    aput v7, v5, v16

    .line 145
    :cond_8
    iget v5, v0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineCount:I

    const/4 v7, 0x1

    if-le v5, v7, :cond_9

    sub-int/2addr v5, v7

    const/4 v12, 0x0

    :goto_6
    if-ge v12, v5, :cond_9

    .line 148
    iget-object v7, v0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mLineWidths:[F

    aget v7, v7, v12

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getLineSpacingMultiplier()F

    move-result v8

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float/2addr v8, v9

    mul-float/2addr v7, v8

    invoke-virtual {v0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->getLineSpacingExtra()F

    move-result v8

    add-float/2addr v7, v8

    add-float v18, v18, v7

    add-int/lit8 v12, v12, 0x1

    goto :goto_6

    :cond_9
    move/from16 v5, v18

    const/high16 v7, -0x80000000

    const/high16 v8, 0x40000000    # 2.0f

    if-ne v2, v8, :cond_a

    int-to-float v6, v4

    goto :goto_7

    :cond_a
    if-ne v2, v7, :cond_b

    int-to-float v2, v4

    .line 155
    invoke-static {v6, v2}, Ljava/lang/Math;->min(FF)F

    move-result v6

    :cond_b
    :goto_7
    if-ne v1, v8, :cond_c

    int-to-float v5, v3

    goto :goto_8

    :cond_c
    if-ne v1, v7, :cond_d

    int-to-float v1, v3

    .line 160
    invoke-static {v5, v1}, Ljava/lang/Math;->min(FF)F

    move-result v5

    :cond_d
    :goto_8
    float-to-int v1, v5

    float-to-int v2, v6

    .line 163
    invoke-virtual {v0, v1, v2}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->setMeasuredDimension(II)V

    :cond_e
    return-void
.end method

.method public setVerticalMode(Z)V
    .locals 0

    .line 260
    iput-boolean p1, p0, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->mIsVerticalMode:Z

    .line 261
    invoke-virtual {p0}, Lcom/qmuiteam/qmui/widget/QMUIVerticalTextView;->requestLayout()V

    return-void
.end method
