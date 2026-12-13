.class public Lcom/tamsiree/rxui/view/RxRotateBarBasic;
.super Ljava/lang/Object;
.source "RxRotateBarBasic.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;
    }
.end annotation


# static fields
.field private static final ITEM_OFFSET:I = 0x1

.field private static final OUTLINE_ALPHA:I = 0x66

.field private static final RATING_ALPHA:I = 0xff

.field private static final SHADOW_ALPHA:I = 0x33

.field private static final UN_RATING_ALPHA:I = 0x4c


# instance fields
.field private isShowTitle:Z

.field private isSingle:Z

.field private mCenterX:I

.field private mCenterY:I

.field private mCurRate:I

.field private mRadius:I

.field private mStartAngle:F

.field private mSweepAngle:F

.field private mTitle:Ljava/lang/String;

.field private maxRate:I

.field private outlineOval:Landroid/graphics/RectF;

.field private outlinePaint:Landroid/graphics/Paint;

.field private outlineWidth:I

.field private ratedPaint:Landroid/graphics/Paint;

.field private rates:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;",
            ">;"
        }
    .end annotation
.end field

.field private ratingBarWidth:I

.field private ratingOval:Landroid/graphics/RectF;

.field private shadowOval:Landroid/graphics/RectF;

.field private shadowPaint:Landroid/graphics/Paint;

.field private shadowWidth:I

.field private textWidth:I

.field private titlePaint:Landroid/text/TextPaint;

.field private unRatedPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 28
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->isSingle:Z

    const/4 v0, 0x1

    .line 30
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->isShowTitle:Z

    const/16 v0, 0xa

    .line 38
    iput v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->maxRate:I

    .line 56
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCurRate:I

    .line 57
    iput-object p2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mTitle:Ljava/lang/String;

    .line 59
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlinePaint:Landroid/graphics/Paint;

    .line 60
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratedPaint:Landroid/graphics/Paint;

    .line 61
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->unRatedPaint:Landroid/graphics/Paint;

    .line 62
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowPaint:Landroid/graphics/Paint;

    .line 63
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1}, Landroid/text/TextPaint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->titlePaint:Landroid/text/TextPaint;

    const/4 p1, -0x1

    .line 65
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setRatingBarColor(I)V

    return-void
.end method

.method private initOval()V
    .locals 5

    .line 76
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterX:I

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterY:I

    if-le v0, v1, :cond_0

    move v0, v1

    :cond_0
    iput v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mRadius:I

    .line 79
    div-int/lit8 v1, v0, 0xa

    iput v1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->textWidth:I

    .line 81
    div-int/lit8 v2, v0, 0xa

    iput v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratingBarWidth:I

    .line 83
    div-int/lit8 v3, v2, 0x3

    iput v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowWidth:I

    .line 85
    div-int/lit8 v4, v3, 0x3

    iput v4, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineWidth:I

    .line 88
    div-int/lit8 v4, v1, 0x2

    sub-int/2addr v0, v4

    .line 91
    div-int/lit8 v4, v1, 0x2

    sub-int v4, v0, v4

    .line 93
    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v4, v1

    div-int/lit8 v1, v2, 0x2

    sub-int/2addr v4, v1

    .line 95
    div-int/lit8 v2, v2, 0x2

    sub-int v1, v4, v2

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v1, v3

    .line 97
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    .line 98
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratingOval:Landroid/graphics/RectF;

    .line 99
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowOval:Landroid/graphics/RectF;

    .line 101
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterX:I

    sub-int/2addr v3, v0

    int-to-float v3, v3

    iput v3, v2, Landroid/graphics/RectF;->left:F

    .line 102
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterY:I

    sub-int/2addr v3, v0

    int-to-float v3, v3

    iput v3, v2, Landroid/graphics/RectF;->top:F

    .line 103
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterX:I

    add-int/2addr v3, v0

    int-to-float v3, v3

    iput v3, v2, Landroid/graphics/RectF;->right:F

    .line 104
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterY:I

    add-int/2addr v3, v0

    int-to-float v0, v3

    iput v0, v2, Landroid/graphics/RectF;->bottom:F

    .line 106
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratingOval:Landroid/graphics/RectF;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterX:I

    sub-int/2addr v2, v4

    int-to-float v2, v2

    iput v2, v0, Landroid/graphics/RectF;->left:F

    .line 107
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratingOval:Landroid/graphics/RectF;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterY:I

    sub-int/2addr v2, v4

    int-to-float v2, v2

    iput v2, v0, Landroid/graphics/RectF;->top:F

    .line 108
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratingOval:Landroid/graphics/RectF;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterX:I

    add-int/2addr v2, v4

    int-to-float v2, v2

    iput v2, v0, Landroid/graphics/RectF;->right:F

    .line 109
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratingOval:Landroid/graphics/RectF;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterY:I

    add-int/2addr v2, v4

    int-to-float v2, v2

    iput v2, v0, Landroid/graphics/RectF;->bottom:F

    .line 111
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowOval:Landroid/graphics/RectF;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterX:I

    sub-int/2addr v2, v1

    int-to-float v2, v2

    iput v2, v0, Landroid/graphics/RectF;->left:F

    .line 112
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowOval:Landroid/graphics/RectF;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterY:I

    sub-int/2addr v2, v1

    int-to-float v2, v2

    iput v2, v0, Landroid/graphics/RectF;->top:F

    .line 113
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowOval:Landroid/graphics/RectF;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterX:I

    add-int/2addr v2, v1

    int-to-float v2, v2

    iput v2, v0, Landroid/graphics/RectF;->right:F

    .line 114
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowOval:Landroid/graphics/RectF;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterY:I

    add-int/2addr v2, v1

    int-to-float v1, v2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    return-void
.end method

.method private initPaint()V
    .locals 4

    .line 119
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlinePaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 120
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlinePaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 121
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlinePaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineWidth:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 122
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlinePaint:Landroid/graphics/Paint;

    const/16 v2, 0x66

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 124
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratedPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 125
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratedPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 126
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratedPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratingBarWidth:I

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 127
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratedPaint:Landroid/graphics/Paint;

    const/16 v2, 0xff

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 129
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->unRatedPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 130
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->unRatedPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 131
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->unRatedPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratingBarWidth:I

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 132
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->unRatedPaint:Landroid/graphics/Paint;

    const/16 v3, 0x4c

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 134
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 135
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 136
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowWidth:I

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 137
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowPaint:Landroid/graphics/Paint;

    const/16 v3, 0x33

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 139
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->titlePaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 140
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->titlePaint:Landroid/text/TextPaint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->textWidth:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 141
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->titlePaint:Landroid/text/TextPaint;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setAlpha(I)V

    return-void
.end method

.method private initRatingBar()V
    .locals 5

    .line 145
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->rates:Ljava/util/ArrayList;

    .line 148
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->isSingle:Z

    if-eqz v0, :cond_0

    .line 149
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mSweepAngle:F

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->maxRate:I

    int-to-float v2, v1

    goto :goto_0

    .line 151
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mSweepAngle:F

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->maxRate:I

    add-int/lit8 v2, v1, -0x1

    int-to-float v2, v2

    :goto_0
    sub-float/2addr v0, v2

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/4 v1, 0x0

    .line 154
    :goto_1
    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->maxRate:I

    if-ge v1, v2, :cond_1

    .line 155
    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mStartAngle:F

    int-to-float v3, v1

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v4, v0

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    .line 156
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->rates:Ljava/util/ArrayList;

    new-instance v4, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;

    invoke-direct {v4, p0, v2, v0}, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;-><init>(Lcom/tamsiree/rxui/view/RxRotateBarBasic;FF)V

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method protected drawOutLine(Landroid/graphics/Canvas;)V
    .locals 12

    .line 202
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    const-wide v2, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v2

    double-to-float v0, v0

    const/high16 v1, 0x43b40000    # 360.0f

    div-float/2addr v1, v0

    .line 203
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->titlePaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    mul-float/2addr v1, v0

    .line 205
    iget v5, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mSweepAngle:F

    sub-float v0, v5, v1

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float v9, v0, v1

    .line 207
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->isShowTitle:Z

    if-eqz v0, :cond_0

    .line 209
    iget v8, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mStartAngle:F

    .line 210
    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    const/4 v10, 0x0

    iget-object v11, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlinePaint:Landroid/graphics/Paint;

    move-object v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 212
    iget p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mStartAngle:F

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mSweepAngle:F

    add-float/2addr p1, v0

    sub-float v8, p1, v9

    .line 213
    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    iget-object v11, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlinePaint:Landroid/graphics/Paint;

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void

    :cond_0
    move-object v6, p1

    .line 215
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    iget v4, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mStartAngle:F

    move-object v2, v6

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlinePaint:Landroid/graphics/Paint;

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method

.method protected drawRate(Landroid/graphics/Canvas;I)V
    .locals 2

    .line 167
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->maxRate:I

    if-lt p2, v0, :cond_0

    return-void

    .line 170
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->rates:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;

    .line 171
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratingOval:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratedPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p1, v0, v1}, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;->drawArc(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected drawShadow(Landroid/graphics/Canvas;)V
    .locals 4

    .line 175
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->rates:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;

    .line 176
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowOval:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v2, v3}, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;->drawArc(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected drawTitle(Landroid/graphics/Canvas;I)V
    .locals 7

    if-lez p2, :cond_1

    .line 181
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->isShowTitle:Z

    if-eqz v0, :cond_1

    .line 182
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 183
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v0, v4

    double-to-float v0, v0

    const/high16 v1, 0x43b40000    # 360.0f

    div-float/2addr v1, v0

    .line 184
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->titlePaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    mul-float/2addr v1, v0

    .line 186
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mStartAngle:F

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mSweepAngle:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float v5, v2, v4

    add-float/2addr v0, v5

    div-float/2addr v1, v4

    sub-float/2addr v0, v1

    .line 188
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->isSingle:Z

    if-eqz v1, :cond_0

    .line 190
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    div-float v5, v2, v4

    sub-float/2addr v0, v5

    div-float/2addr v2, v4

    invoke-virtual {v3, v1, v0, v2}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    goto :goto_0

    .line 192
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlineOval:Landroid/graphics/RectF;

    invoke-virtual {v3, v1, v0, v2}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 195
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->titlePaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 196
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mTitle:Ljava/lang/String;

    iget p2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->textWidth:I

    div-int/lit8 p2, p2, 0x3

    int-to-float v5, p2

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->titlePaint:Landroid/text/TextPaint;

    const/4 v4, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawTextOnPath(Ljava/lang/String;Landroid/graphics/Path;FFLandroid/graphics/Paint;)V

    :cond_1
    return-void
.end method

.method protected drawUnRate(Landroid/graphics/Canvas;)V
    .locals 4

    .line 161
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->rates:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;

    .line 162
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratingOval:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->unRatedPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v2, v3}, Lcom/tamsiree/rxui/view/RxRotateBarBasic$Rate;->drawArc(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public getRate()I
    .locals 1

    .line 226
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCurRate:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 254
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mTitle:Ljava/lang/String;

    return-object v0
.end method

.method protected init()V
    .locals 0

    .line 70
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->initRatingBar()V

    .line 71
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->initOval()V

    .line 72
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->initPaint()V

    return-void
.end method

.method public isShowTitle(Z)V
    .locals 0

    .line 282
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->isShowTitle:Z

    return-void
.end method

.method protected setCenterX(I)V
    .locals 0

    .line 242
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterX:I

    return-void
.end method

.method protected setCenterY(I)V
    .locals 0

    .line 246
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCenterY:I

    return-void
.end method

.method protected setIsSingle(Z)V
    .locals 0

    .line 250
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->isSingle:Z

    return-void
.end method

.method public setMaxRate(I)V
    .locals 0

    .line 222
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->maxRate:I

    return-void
.end method

.method public setOutlineColor(I)V
    .locals 1

    .line 274
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlinePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setRate(I)V
    .locals 0

    .line 230
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mCurRate:I

    return-void
.end method

.method public setRatedColor(I)V
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratedPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setRatingBarColor(I)V
    .locals 1

    .line 286
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->ratedPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 287
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->unRatedPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 288
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->titlePaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 289
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->outlinePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 290
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setShadowColor(I)V
    .locals 1

    .line 278
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->shadowPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method protected setStartAngle(F)V
    .locals 0

    .line 234
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mStartAngle:F

    return-void
.end method

.method protected setSweepAngle(F)V
    .locals 0

    .line 238
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mSweepAngle:F

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 258
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->mTitle:Ljava/lang/String;

    return-void
.end method

.method public setTitleColor(I)V
    .locals 1

    .line 270
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->titlePaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method

.method public setUnRatedColor(I)V
    .locals 1

    .line 266
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->unRatedPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method
