.class public Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;
.super Landroid/view/View;
.source "WaveSideBarView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$OnTouchLetterChangeListener;
    }
.end annotation


# static fields
.field private static final ANGLE:D = 0.7853981633974483

.field private static final ANGLE_R:D = 1.5707963267948966

.field private static final TAG:Ljava/lang/String; = "WaveSideBarView"


# instance fields
.field private listener:Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$OnTouchLetterChangeListener;

.field private mBallCentreX:F

.field private mBallPath:Landroid/graphics/Path;

.field private mBallRadius:I

.field private mCenterY:I

.field private mChoose:I

.field private mHeight:I

.field private mItemHeight:I

.field private mLargeTextSize:F

.field private mLetters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mLettersPaint:Landroid/graphics/Paint;

.field private mPadding:I

.field private mPosX:F

.field private mPosY:F

.field private mRadius:I

.field private mRatio:F

.field mRatioAnimator:Landroid/animation/ValueAnimator;

.field private mTextColor:I

.field private mTextColorChoose:I

.field private mTextPaint:Landroid/graphics/Paint;

.field private mTextSize:F

.field private mWaveColor:I

.field private mWavePaint:Landroid/graphics/Paint;

.field private mWavePath:Landroid/graphics/Path;

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 86
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 90
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 94
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, -0x1

    .line 39
    iput p3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mChoose:I

    .line 42
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    .line 45
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextPaint:Landroid/graphics/Paint;

    .line 47
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePaint:Landroid/graphics/Paint;

    .line 60
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePath:Landroid/graphics/Path;

    .line 63
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallPath:Landroid/graphics/Path;

    .line 95
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$002(Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;F)F
    .locals 0

    .line 26
    iput p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatio:F

    return p1
.end method

.method private drawBallPath(Landroid/graphics/Canvas;)V
    .locals 5

    .line 289
    iget v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWidth:I

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallRadius:I

    add-int/2addr v0, v1

    int-to-float v0, v0

    iget v2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRadius:I

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    int-to-float v1, v1

    mul-float/2addr v1, v3

    add-float/2addr v2, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatio:F

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallCentreX:F

    .line 290
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 291
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallPath:Landroid/graphics/Path;

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallCentreX:F

    iget v2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mCenterY:I

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallRadius:I

    int-to-float v3, v3

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 293
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePath:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Op;->DIFFERENCE:Landroid/graphics/Path$Op;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    .line 295
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 296
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawChooseText(Landroid/graphics/Canvas;)V
    .locals 5

    .line 237
    iget v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mChoose:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 239
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->reset()V

    .line 240
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextColorChoose:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 241
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 242
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 243
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLetters:Ljava/util/List;

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mChoose:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mPosX:F

    iget v2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mPosY:F

    iget-object v3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 246
    iget v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatio:F

    const v1, 0x3f666666    # 0.9f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    .line 247
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLetters:Ljava/util/List;

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mChoose:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 248
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 249
    iget v2, v1, Landroid/graphics/Paint$FontMetrics;->bottom:F

    neg-float v2, v2

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 250
    iget v2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallCentreX:F

    .line 251
    iget v3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mCenterY:I

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    add-float/2addr v3, v1

    .line 252
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private drawLetters(Landroid/graphics/Canvas;)V
    .locals 7

    .line 197
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 198
    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mPosX:F

    iget v2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    sub-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 199
    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mPosX:F

    iget v2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    add-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 200
    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 201
    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mHeight:I

    int-to-float v1, v1

    iget v3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    div-float/2addr v3, v2

    sub-float/2addr v1, v3

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 203
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->reset()V

    .line 204
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 205
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    const-string v3, "#F9F9F9"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 206
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 207
    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    iget-object v4, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 209
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->reset()V

    .line 210
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 211
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextColor:I

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 212
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 213
    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    iget-object v4, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v0, 0x0

    .line 215
    :goto_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLetters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 216
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->reset()V

    .line 217
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextColor:I

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 218
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 219
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 220
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 222
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 223
    iget v4, v1, Landroid/graphics/Paint$FontMetrics;->bottom:F

    neg-float v4, v4

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 225
    iget v4, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mItemHeight:I

    mul-int/2addr v4, v0

    int-to-float v4, v4

    div-float/2addr v1, v2

    add-float/2addr v4, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mPadding:I

    int-to-float v1, v1

    add-float/2addr v4, v1

    .line 227
    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mChoose:I

    if-ne v0, v1, :cond_0

    .line 228
    iput v4, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mPosY:F

    goto :goto_1

    .line 230
    :cond_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLetters:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget v5, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mPosX:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLettersPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v5, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private drawWavePath(Landroid/graphics/Canvas;)V
    .locals 12

    .line 263
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 265
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePath:Landroid/graphics/Path;

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWidth:I

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mCenterY:I

    iget v3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRadius:I

    mul-int/lit8 v3, v3, 0x3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 267
    iget v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mCenterY:I

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRadius:I

    mul-int/lit8 v2, v1, 0x2

    sub-int/2addr v0, v2

    .line 270
    iget v2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWidth:I

    int-to-double v2, v2

    int-to-double v4, v1

    const-wide v6, 0x3fe921fb54442d18L    # 0.7853981633974483

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    mul-double/2addr v4, v8

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatio:F

    float-to-double v8, v1

    mul-double/2addr v4, v8

    sub-double/2addr v2, v4

    double-to-int v1, v2

    int-to-double v2, v0

    .line 271
    iget v4, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRadius:I

    int-to-double v4, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v4, v8

    add-double/2addr v2, v4

    double-to-int v2, v2

    .line 272
    iget-object v3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePath:Landroid/graphics/Path;

    iget v4, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWidth:I

    int-to-float v4, v4

    int-to-float v0, v0

    int-to-float v1, v1

    int-to-float v2, v2

    invoke-virtual {v3, v4, v0, v1, v2}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 275
    iget v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWidth:I

    int-to-double v2, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRadius:I

    int-to-float v0, v0

    const v4, 0x3fe66666    # 1.8f

    mul-float/2addr v0, v4

    float-to-double v4, v0

    const-wide v8, 0x3ff921fb54442d18L    # 1.5707963267948966

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double/2addr v4, v8

    iget v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatio:F

    float-to-double v8, v0

    mul-double/2addr v4, v8

    sub-double/2addr v2, v4

    double-to-int v0, v2

    .line 276
    iget v2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mCenterY:I

    .line 278
    iget v3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRadius:I

    mul-int/lit8 v4, v3, 0x2

    add-int/2addr v4, v2

    int-to-double v8, v4

    int-to-double v10, v3

    .line 280
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double/2addr v10, v5

    sub-double/2addr v8, v10

    double-to-int v3, v8

    .line 281
    iget-object v5, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePath:Landroid/graphics/Path;

    int-to-float v0, v0

    int-to-float v2, v2

    int-to-float v3, v3

    invoke-virtual {v5, v0, v2, v1, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 282
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePath:Landroid/graphics/Path;

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWidth:I

    int-to-float v2, v1

    int-to-float v3, v4

    int-to-float v1, v1

    iget v5, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRadius:I

    add-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 283
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 284
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 99
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$array;->waveSideBarLetters:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLetters:Ljava/util/List;

    .line 101
    const-string v0, "#969696"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextColor:I

    .line 102
    const-string v0, "#be2580D5"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWaveColor:I

    .line 103
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x106000b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextColorChoose:I

    .line 104
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$dimen;->textSize_sidebar:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    .line 105
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$dimen;->large_textSize_sidebar:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLargeTextSize:F

    .line 106
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$dimen;->textSize_sidebar_padding:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mPadding:I

    if-eqz p2, :cond_0

    .line 108
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->WaveSideBarView:[I

    invoke-virtual {v0, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 109
    sget v0, Lcom/tamsiree/rxui/R$styleable;->WaveSideBarView_sidebarTextColor:I

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextColor:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextColor:I

    .line 110
    sget v0, Lcom/tamsiree/rxui/R$styleable;->WaveSideBarView_sidebarChooseTextColor:I

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextColorChoose:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextColorChoose:I

    .line 111
    sget v0, Lcom/tamsiree/rxui/R$styleable;->WaveSideBarView_sidebarTextSize:I

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    .line 112
    sget v0, Lcom/tamsiree/rxui/R$styleable;->WaveSideBarView_sidebarLargeTextSize:I

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLargeTextSize:F

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLargeTextSize:F

    .line 113
    sget v0, Lcom/tamsiree/rxui/R$styleable;->WaveSideBarView_sidebarBackgroundColor:I

    iget v1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWaveColor:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWaveColor:I

    .line 114
    sget v0, Lcom/tamsiree/rxui/R$styleable;->WaveSideBarView_sidebarRadius:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$dimen;->radius_sidebar:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRadius:I

    .line 115
    sget v0, Lcom/tamsiree/rxui/R$styleable;->WaveSideBarView_sidebarBallRadius:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v1, Lcom/tamsiree/rxui/R$dimen;->ball_radius_sidebar:I

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    invoke-virtual {p2, v0, p1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mBallRadius:I

    .line 116
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 119
    :cond_0
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePaint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    .line 120
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 121
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 122
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWavePaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWaveColor:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 124
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 125
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextColorChoose:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 126
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 127
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLargeTextSize:F

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 128
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private varargs startAnimator([F)V
    .locals 1

    .line 302
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatioAnimator:Landroid/animation/ValueAnimator;

    if-nez v0, :cond_0

    .line 303
    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatioAnimator:Landroid/animation/ValueAnimator;

    .line 305
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatioAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 306
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatioAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 307
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatioAnimator:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$1;-><init>(Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 314
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatioAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    .line 133
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    .line 134
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    .line 136
    iget v2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mChoose:I

    .line 137
    iget v3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mHeight:I

    int-to-float v3, v3

    div-float v3, v0, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLetters:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    float-to-int v3, v3

    .line 139
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz p1, :cond_3

    if-eq p1, v6, :cond_2

    if-eq p1, v5, :cond_0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    goto :goto_0

    :cond_0
    float-to-int p1, v0

    .line 148
    iput p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mCenterY:I

    if-eq v2, v3, :cond_1

    if-ltz v3, :cond_1

    .line 150
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLetters:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-ge v3, p1, :cond_1

    .line 151
    iput v3, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mChoose:I

    .line 152
    iget-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->listener:Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$OnTouchLetterChangeListener;

    if-eqz p1, :cond_1

    .line 153
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLetters:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$OnTouchLetterChangeListener;->onLetterChange(Ljava/lang/String;)V

    .line 157
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->invalidate()V

    goto :goto_0

    .line 161
    :cond_2
    iget p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatio:F

    new-array v0, v5, [F

    aput p1, v0, v4

    const/4 p1, 0x0

    aput p1, v0, v6

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->startAnimator([F)V

    const/4 p1, -0x1

    .line 162
    iput p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mChoose:I

    goto :goto_0

    .line 141
    :cond_3
    iget p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWidth:I

    iget v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRadius:I

    mul-int/2addr v0, v5

    sub-int/2addr p1, v0

    int-to-float p1, p1

    cmpg-float p1, v1, p1

    if-gez p1, :cond_4

    return v4

    .line 144
    :cond_4
    iget p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mRatio:F

    new-array v0, v5, [F

    aput p1, v0, v4

    const/high16 p1, 0x3f800000    # 1.0f

    aput p1, v0, v6

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->startAnimator([F)V

    :goto_0
    return v6
.end method

.method public getLetters()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 323
    iget-object v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLetters:Ljava/util/List;

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 181
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 183
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->drawLetters(Landroid/graphics/Canvas;)V

    .line 186
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->drawWavePath(Landroid/graphics/Canvas;)V

    .line 189
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->drawBallPath(Landroid/graphics/Canvas;)V

    .line 192
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->drawChooseText(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 172
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 173
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mHeight:I

    .line 174
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->getMeasuredWidth()I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWidth:I

    .line 175
    iget p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mHeight:I

    iget p2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mPadding:I

    sub-int/2addr p1, p2

    iget-object p2, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLetters:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    div-int/2addr p1, p2

    iput p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mItemHeight:I

    .line 176
    iget p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mWidth:I

    int-to-float p1, p1

    const p2, 0x3fcccccd    # 1.6f

    iget v0, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mTextSize:F

    mul-float/2addr v0, p2

    sub-float/2addr p1, v0

    iput p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mPosX:F

    return-void
.end method

.method public setLetters(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 327
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->mLetters:Ljava/util/List;

    .line 328
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->invalidate()V

    return-void
.end method

.method public setOnTouchLetterChangeListener(Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$OnTouchLetterChangeListener;)V
    .locals 0

    .line 319
    iput-object p1, p0, Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView;->listener:Lcom/tamsiree/rxui/view/wavesidebar/WaveSideBarView$OnTouchLetterChangeListener;

    return-void
.end method
