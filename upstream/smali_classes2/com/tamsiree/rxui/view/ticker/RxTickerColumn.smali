.class Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;
.super Ljava/lang/Object;
.source "RxTickerColumn.java"


# static fields
.field private static final UNKNOWN_END_INDEX:I = -0x2

.field private static final UNKNOWN_START_INDEX:I = -0x1


# instance fields
.field private bottomCharIndex:I

.field private bottomDelta:F

.field private charHeight:F

.field private final characterIndicesMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final characterList:[C

.field private currentBottomDelta:F

.field private currentChar:C

.field private currentWidth:F

.field private directionAdjustment:I

.field private endIndex:I

.field private final metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

.field private minimumRequiredWidth:F

.field private previousBottomDelta:F

.field private sourceWidth:F

.field private startIndex:I

.field private targetChar:C

.field private targetWidth:F


# direct methods
.method constructor <init>([CLjava/util/Map;Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([C",
            "Ljava/util/Map<",
            "Ljava/lang/Character;",
            "Ljava/lang/Integer;",
            ">;",
            "Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;",
            ")V"
        }
    .end annotation

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 22
    iput-char v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentChar:C

    .line 23
    iput-char v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->targetChar:C

    .line 50
    iput-object p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->characterList:[C

    .line 51
    iput-object p2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->characterIndicesMap:Ljava/util/Map;

    .line 52
    iput-object p3, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    return-void
.end method

.method private drawText(Landroid/graphics/Canvas;Landroid/graphics/Paint;[CIF)Z
    .locals 16

    move-object/from16 v0, p0

    move/from16 v3, p4

    const/4 v8, 0x1

    if-ltz v3, :cond_0

    move-object/from16 v2, p3

    .line 195
    array-length v1, v2

    if-ge v3, v1, :cond_0

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v7, p2

    move/from16 v6, p5

    .line 196
    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    return v8

    .line 198
    :cond_0
    iget v1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->startIndex:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    if-ne v3, v2, :cond_1

    .line 199
    iget-char v1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentChar:C

    invoke-static {v1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v11, 0x0

    move-object/from16 v9, p1

    move-object/from16 v15, p2

    move/from16 v14, p5

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    return v8

    .line 201
    :cond_1
    iget v1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->endIndex:I

    const/4 v2, -0x2

    if-ne v1, v2, :cond_2

    if-ne v3, v2, :cond_2

    .line 202
    iget-char v1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->targetChar:C

    invoke-static {v1}, Ljava/lang/Character;->toString(C)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/4 v11, 0x0

    move-object/from16 v9, p1

    move-object/from16 v15, p2

    move/from16 v14, p5

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    return v8

    :cond_2
    const/4 v1, 0x0

    return v1
.end method

.method private setCharacterIndices()V
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->characterIndicesMap:Ljava/util/Map;

    iget-char v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentChar:C

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->characterIndicesMap:Ljava/util/Map;

    iget-char v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentChar:C

    .line 102
    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    iput v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->startIndex:I

    .line 103
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->characterIndicesMap:Ljava/util/Map;

    iget-char v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->targetChar:C

    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->characterIndicesMap:Ljava/util/Map;

    iget-char v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->targetChar:C

    .line 104
    invoke-static {v1}, Ljava/lang/Character;->valueOf(C)Ljava/lang/Character;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v0, -0x2

    :goto_1
    iput v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->endIndex:I

    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 6

    .line 169
    iget-object v3, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->characterList:[C

    iget v4, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->bottomCharIndex:I

    iget v5, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->bottomDelta:F

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->drawText(Landroid/graphics/Canvas;Landroid/graphics/Paint;[CIF)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 171
    iget p1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->bottomCharIndex:I

    if-ltz p1, :cond_0

    .line 172
    iget-object p2, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->characterList:[C

    aget-char p1, p2, p1

    iput-char p1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentChar:C

    goto :goto_0

    :cond_0
    const/4 p2, -0x2

    if-ne p1, p2, :cond_1

    .line 174
    iget-char p1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->targetChar:C

    iput-char p1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentChar:C

    .line 176
    :cond_1
    :goto_0
    iget p1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->bottomDelta:F

    iput p1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentBottomDelta:F

    .line 180
    :cond_2
    iget-object v3, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->characterList:[C

    iget p1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->bottomCharIndex:I

    add-int/lit8 v4, p1, 0x1

    iget p1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->bottomDelta:F

    iget p2, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->charHeight:F

    sub-float v5, p1, p2

    invoke-direct/range {v0 .. v5}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->drawText(Landroid/graphics/Canvas;Landroid/graphics/Paint;[CIF)Z

    .line 186
    iget-object v3, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->characterList:[C

    iget p1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->bottomCharIndex:I

    add-int/lit8 v4, p1, -0x1

    iget p1, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->bottomDelta:F

    iget p2, v0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->charHeight:F

    add-float v5, p1, p2

    invoke-direct/range {v0 .. v5}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->drawText(Landroid/graphics/Canvas;Landroid/graphics/Paint;[CIF)Z

    return-void
.end method

.method getCurrentChar()C
    .locals 1

    .line 81
    iget-char v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentChar:C

    return v0
.end method

.method getCurrentWidth()F
    .locals 1

    .line 89
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentWidth:F

    return v0
.end method

.method getMinimumRequiredWidth()F
    .locals 1

    .line 93
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->minimumRequiredWidth:F

    return v0
.end method

.method getTargetChar()C
    .locals 1

    .line 85
    iget-char v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->targetChar:C

    return v0
.end method

.method onAnimationEnd()V
    .locals 1

    .line 108
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentWidth:F

    iput v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->minimumRequiredWidth:F

    return-void
.end method

.method setAnimationProgress(F)V
    .locals 6

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-nez v1, :cond_0

    .line 114
    iget-char v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->targetChar:C

    iput-char v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentChar:C

    const/4 v1, 0x0

    .line 115
    iput v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentBottomDelta:F

    .line 116
    iput v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->previousBottomDelta:F

    .line 119
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;->getCharHeight()F

    move-result v1

    .line 122
    iget v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->endIndex:I

    iget v3, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->startIndex:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    mul-float/2addr v2, p1

    div-float/2addr v2, v1

    float-to-int v3, v2

    int-to-float v4, v3

    sub-float/2addr v2, v4

    .line 146
    iget v4, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->previousBottomDelta:F

    sub-float/2addr v0, p1

    mul-float/2addr v4, v0

    mul-float/2addr v2, v1

    .line 151
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->directionAdjustment:I

    int-to-float v5, v0

    mul-float/2addr v2, v5

    add-float/2addr v2, v4

    iput v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->bottomDelta:F

    .line 156
    iget v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->startIndex:I

    mul-int/2addr v3, v0

    add-int/2addr v2, v3

    iput v2, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->bottomCharIndex:I

    .line 158
    iput v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->charHeight:F

    .line 159
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->sourceWidth:F

    iget v1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->targetWidth:F

    sub-float/2addr v1, v0

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentWidth:F

    return-void
.end method

.method setTargetChar(C)V
    .locals 1

    .line 62
    iput-char p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->targetChar:C

    .line 63
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentWidth:F

    iput v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->sourceWidth:F

    .line 64
    iget-object v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->metrics:Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/ticker/RxTickerDrawMetrics;->getCharWidth(C)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->targetWidth:F

    .line 65
    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->sourceWidth:F

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->minimumRequiredWidth:F

    .line 68
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->setCharacterIndices()V

    .line 70
    iget p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->endIndex:I

    iget v0, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->startIndex:I

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    .line 71
    :goto_0
    iput p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->directionAdjustment:I

    .line 76
    iget p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentBottomDelta:F

    iput p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->previousBottomDelta:F

    const/4 p1, 0x0

    .line 77
    iput p1, p0, Lcom/tamsiree/rxui/view/ticker/RxTickerColumn;->currentBottomDelta:F

    return-void
.end method
