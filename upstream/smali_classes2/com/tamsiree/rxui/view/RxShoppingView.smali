.class public Lcom/tamsiree/rxui/view/RxShoppingView;
.super Landroid/view/View;
.source "RxShoppingView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;
    }
.end annotation


# static fields
.field private static final DEFAULT_DURATION:I = 0xfa

.field private static final DEFAULT_SHOPPING_TEXT:Ljava/lang/String; = "\u52a0\u5165\u8d2d\u7269\u8f66"

.field private static final STATE_MOVE:I = 0x1

.field private static final STATE_MOVE_OVER:I = 0x2

.field private static final STATE_NONE:I = 0x0

.field private static final STATE_ROTATE:I = 0x3

.field private static final STATE_ROTATE_OVER:I = 0x4


# instance fields
.field private MAX_HEIGHT:I

.field private MAX_WIDTH:I

.field private mAlpha:I

.field private mAngle:I

.field private mDuration:I

.field private mIsForward:Z

.field private mMinusBtnPosition:I

.field private mNum:I

.field private mPaintBg:Landroid/graphics/Paint;

.field private mPaintMinus:Landroid/graphics/Paint;

.field private mPaintNum:Landroid/graphics/Paint;

.field private mPaintText:Landroid/graphics/Paint;

.field private mShoppingClickListener:Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;

.field private mShoppingText:Ljava/lang/String;

.field private mState:I

.field private mTextPosition:I

.field private mWidth:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 68
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/RxShoppingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 72
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/RxShoppingView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 76
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x1

    .line 45
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    const/4 p1, 0x0

    .line 49
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    .line 53
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mState:I

    .line 56
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mWidth:I

    .line 57
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mAngle:I

    .line 58
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mTextPosition:I

    .line 59
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mMinusBtnPosition:I

    .line 60
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mAlpha:I

    .line 77
    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/RxShoppingView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/RxShoppingView;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mWidth:I

    return p0
.end method

.method static synthetic access$002(Lcom/tamsiree/rxui/view/RxShoppingView;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mWidth:I

    return p1
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/RxShoppingView;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    return p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/RxShoppingView;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    return p0
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/RxShoppingView;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    return p0
.end method

.method static synthetic access$402(Lcom/tamsiree/rxui/view/RxShoppingView;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mState:I

    return p1
.end method

.method static synthetic access$500(Lcom/tamsiree/rxui/view/RxShoppingView;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mAngle:I

    return p0
.end method

.method static synthetic access$502(Lcom/tamsiree/rxui/view/RxShoppingView;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mAngle:I

    return p1
.end method

.method static synthetic access$600(Lcom/tamsiree/rxui/view/RxShoppingView;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mAlpha:I

    return p0
.end method

.method static synthetic access$602(Lcom/tamsiree/rxui/view/RxShoppingView;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mAlpha:I

    return p1
.end method

.method static synthetic access$700(Lcom/tamsiree/rxui/view/RxShoppingView;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mTextPosition:I

    return p0
.end method

.method static synthetic access$702(Lcom/tamsiree/rxui/view/RxShoppingView;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mTextPosition:I

    return p1
.end method

.method static synthetic access$800(Lcom/tamsiree/rxui/view/RxShoppingView;)I
    .locals 0

    .line 30
    iget p0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mMinusBtnPosition:I

    return p0
.end method

.method static synthetic access$802(Lcom/tamsiree/rxui/view/RxShoppingView;I)I
    .locals 0

    .line 30
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mMinusBtnPosition:I

    return p1
.end method

.method private drawAddBtn(Landroid/graphics/Canvas;)V
    .locals 10

    .line 192
    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v2, v1, 0x2

    sub-int/2addr v0, v2

    int-to-float v0, v0

    div-int/lit8 v2, v1, 0x2

    int-to-float v2, v2

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 193
    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v2, v1, 0x2

    sub-int v2, v0, v2

    int-to-float v5, v2

    div-int/lit8 v2, v1, 0x4

    int-to-float v6, v2

    div-int/lit8 v2, v1, 0x2

    sub-int/2addr v0, v2

    int-to-float v7, v0

    div-int/lit8 v1, v1, 0x4

    mul-int/lit8 v1, v1, 0x3

    int-to-float v8, v1

    iget-object v9, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintText:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 194
    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v2, v1, 0x2

    sub-int v2, v0, v2

    div-int/lit8 v3, v1, 0x4

    sub-int/2addr v2, v3

    int-to-float v5, v2

    div-int/lit8 v2, v1, 0x2

    int-to-float v6, v2

    div-int/lit8 v2, v1, 0x4

    sub-int/2addr v0, v2

    int-to-float v7, v0

    div-int/lit8 v1, v1, 0x2

    int-to-float v8, v1

    iget-object v9, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawBgMove(Landroid/graphics/Canvas;)V
    .locals 13

    .line 172
    new-instance v1, Landroid/graphics/RectF;

    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mWidth:I

    int-to-float v2, v0

    iget v3, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    add-int/2addr v0, v3

    int-to-float v0, v0

    int-to-float v3, v3

    const/4 v6, 0x0

    invoke-direct {v1, v2, v6, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintBg:Landroid/graphics/Paint;

    const/high16 v2, 0x42b40000    # 90.0f

    const/high16 v3, 0x43340000    # 180.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 173
    new-instance p1, Landroid/graphics/RectF;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mWidth:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v3, v2, 0x2

    add-int/2addr v1, v3

    int-to-float v1, v1

    iget v3, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    div-int/lit8 v4, v2, 0x2

    sub-int/2addr v3, v4

    int-to-float v3, v3

    int-to-float v2, v2

    invoke-direct {p1, v1, v6, v3, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintBg:Landroid/graphics/Paint;

    invoke-virtual {v0, p1, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 174
    new-instance v8, Landroid/graphics/RectF;

    iget p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    sub-int v2, p1, v1

    int-to-float v2, v2

    int-to-float p1, p1

    int-to-float v1, v1

    invoke-direct {v8, v2, v6, p1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v11, 0x0

    iget-object v12, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintBg:Landroid/graphics/Paint;

    const/high16 v9, 0x43340000    # 180.0f

    const/high16 v10, 0x43870000    # 270.0f

    move-object v7, v0

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawMinusBtn(Landroid/graphics/Canvas;F)V
    .locals 10

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-eqz v0, :cond_0

    .line 205
    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mMinusBtnPosition:I

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p1, p2, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 207
    :cond_0
    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mMinusBtnPosition:I

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v3, v2, 0x2

    int-to-float v3, v3

    div-int/lit8 v4, v2, 0x2

    div-int/lit8 v2, v2, 0x14

    sub-int/2addr v4, v2

    int-to-float v2, v4

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintMinus:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 208
    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mMinusBtnPosition:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v3, v2, 0x4

    sub-int v3, v1, v3

    int-to-float v5, v3

    div-int/lit8 v3, v2, 0x2

    int-to-float v6, v3

    div-int/lit8 v3, v2, 0x4

    add-int/2addr v1, v3

    int-to-float v7, v1

    div-int/lit8 v2, v2, 0x2

    int-to-float v8, v2

    iget-object v9, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintMinus:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    if-eqz v0, :cond_1

    neg-float p1, p2

    .line 210
    iget p2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mMinusBtnPosition:I

    int-to-float p2, p2

    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {v4, p1, p2, v0}, Landroid/graphics/Canvas;->rotate(FFF)V

    :cond_1
    return-void
.end method

.method private drawNumText(Landroid/graphics/Canvas;)V
    .locals 8

    .line 220
    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mTextPosition:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintNum:Landroid/graphics/Paint;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v2}, Lcom/tamsiree/rxui/view/RxShoppingView;->getTextWidth(Landroid/graphics/Paint;Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float v4, v0, v1

    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintNum:Landroid/graphics/Paint;

    invoke-direct {p0, v1, v5}, Lcom/tamsiree/rxui/view/RxShoppingView;->getTextHeight(Ljava/lang/String;Landroid/graphics/Paint;)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    add-float v5, v0, v1

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintNum:Landroid/graphics/Paint;

    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mAngle:I

    int-to-float v7, v0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v7}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawText(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;F)V

    return-void
.end method

.method private drawShoppingText(Landroid/graphics/Canvas;)V
    .locals 6

    .line 183
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mShoppingText:Ljava/lang/String;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintText:Landroid/graphics/Paint;

    invoke-direct {p0, v2, v0}, Lcom/tamsiree/rxui/view/RxShoppingView;->getTextWidth(Landroid/graphics/Paint;Ljava/lang/String;)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mShoppingText:Ljava/lang/String;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintText:Landroid/graphics/Paint;

    invoke-direct {p0, v4, v5}, Lcom/tamsiree/rxui/view/RxShoppingView;->getTextHeight(Ljava/lang/String;Landroid/graphics/Paint;)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    add-float/2addr v2, v4

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawText(Landroid/graphics/Canvas;Ljava/lang/String;FFLandroid/graphics/Paint;F)V
    .locals 1

    const/4 v0, 0x0

    cmpl-float v0, p6, v0

    if-eqz v0, :cond_0

    .line 235
    invoke-virtual {p1, p6, p3, p4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 237
    :cond_0
    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    if-eqz v0, :cond_1

    neg-float p2, p6

    .line 239
    invoke-virtual {p1, p2, p3, p4}, Landroid/graphics/Canvas;->rotate(FFF)V

    :cond_1
    return-void
.end method

.method private getTextHeight(Ljava/lang/String;Landroid/graphics/Paint;)I
    .locals 3

    .line 489
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    const/4 v1, 0x0

    .line 490
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p2, p1, v1, v2, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 491
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x42040000    # 33.0f

    div-float/2addr p1, p2

    const/high16 p2, 0x41e80000    # 29.0f

    mul-float/2addr p1, p2

    float-to-int p1, p1

    return p1
.end method

.method private getTextWidth(Landroid/graphics/Paint;Ljava/lang/String;)I
    .locals 5

    const/4 v0, 0x0

    if-eqz p2, :cond_1

    .line 497
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    .line 498
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    .line 499
    new-array v2, v1, [F

    .line 500
    invoke-virtual {p1, p2, v2}, Landroid/graphics/Paint;->getTextWidths(Ljava/lang/String;[F)I

    move p1, v0

    :goto_0
    if-ge v0, v1, :cond_0

    .line 502
    aget p2, v2, v0

    float-to-double v3, p2

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int p2, v3

    add-int/2addr p1, p2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return p1

    :cond_1
    return v0
.end method

.method private init(Landroid/util/AttributeSet;)V
    .locals 5

    .line 82
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxShoppingView;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->ShoppingView:[I

    invoke-virtual {v0, p1, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 84
    sget v0, Lcom/tamsiree/rxui/R$styleable;->ShoppingView_sv_duration:I

    const/16 v1, 0xfa

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mDuration:I

    .line 85
    sget v0, Lcom/tamsiree/rxui/R$styleable;->ShoppingView_sv_text:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u52a0\u5165\u8d2d\u7269\u8f66"

    goto :goto_0

    :cond_0
    sget v0, Lcom/tamsiree/rxui/R$styleable;->ShoppingView_sv_text:I

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mShoppingText:Ljava/lang/String;

    .line 87
    sget v0, Lcom/tamsiree/rxui/R$styleable;->ShoppingView_sv_text_size:I

    const/high16 v1, 0x41800000    # 16.0f

    invoke-direct {p0, v1}, Lcom/tamsiree/rxui/view/RxShoppingView;->sp2px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    .line 89
    sget v1, Lcom/tamsiree/rxui/R$styleable;->ShoppingView_sv_bg_color:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxShoppingView;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/tamsiree/rxui/R$color;->slateblue:I

    invoke-static {v2, v3}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    .line 90
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 92
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintBg:Landroid/graphics/Paint;

    .line 93
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 94
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintBg:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 95
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintBg:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 96
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintMinus:Landroid/graphics/Paint;

    .line 97
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 98
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintMinus:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 99
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintMinus:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 100
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintMinus:Landroid/graphics/Paint;

    div-int/lit8 v1, v0, 0x6

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 101
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintText:Landroid/graphics/Paint;

    const/4 v3, -0x1

    .line 102
    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 103
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 104
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintText:Landroid/graphics/Paint;

    int-to-float v3, v0

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 105
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintText:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 106
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintNum:Landroid/graphics/Paint;

    const/high16 v3, -0x1000000

    .line 107
    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 108
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintNum:Landroid/graphics/Paint;

    div-int/lit8 v3, v0, 0x3

    mul-int/lit8 v3, v3, 0x4

    int-to-float v3, v3

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 109
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintNum:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 110
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintNum:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 112
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintText:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mShoppingText:Ljava/lang/String;

    invoke-direct {p0, p1, v1}, Lcom/tamsiree/rxui/view/RxShoppingView;->getTextWidth(Landroid/graphics/Paint;Ljava/lang/String;)I

    move-result p1

    div-int/lit8 p1, p1, 0x5

    mul-int/lit8 p1, p1, 0x8

    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    mul-int/lit8 v0, v0, 0x2

    .line 113
    iput v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    int-to-float p1, p1

    int-to-float v1, v0

    div-float/2addr p1, v1

    float-to-double v1, p1

    const-wide/high16 v3, 0x400c000000000000L    # 3.5

    cmpg-double p1, v1, v3

    if-gez p1, :cond_1

    int-to-double v1, v0

    mul-double/2addr v1, v3

    double-to-int p1, v1

    .line 116
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    .line 119
    :cond_1
    iget p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mTextPosition:I

    .line 120
    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mMinusBtnPosition:I

    return-void
.end method

.method private isPointInCircle(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Z
    .locals 4

    .line 479
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    add-double/2addr v0, p1

    float-to-double p1, p3

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p1

    cmpg-double p1, v0, p1

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private sp2px(F)I
    .locals 1

    .line 483
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxShoppingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method private startMoveAnim()V
    .locals 3

    const/4 v0, 0x1

    .line 293
    iput v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mState:I

    .line 295
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 296
    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    sub-int/2addr v0, v2

    filled-new-array {v1, v0}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    goto :goto_0

    .line 298
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    sub-int/2addr v0, v2

    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    .line 300
    :goto_0
    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 301
    new-instance v1, Lcom/tamsiree/rxui/view/RxShoppingView$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/RxShoppingView$1;-><init>(Lcom/tamsiree/rxui/view/RxShoppingView;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 320
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private startRotateAnim()V
    .locals 6

    .line 328
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 331
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    const/16 v2, 0x168

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 332
    filled-new-array {v3, v2}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    goto :goto_0

    .line 334
    :cond_0
    filled-new-array {v2, v3}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 336
    :goto_0
    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mDuration:I

    int-to-long v4, v2

    invoke-virtual {v1, v4, v5}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 337
    new-instance v2, Lcom/tamsiree/rxui/view/RxShoppingView$2;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/RxShoppingView$2;-><init>(Lcom/tamsiree/rxui/view/RxShoppingView;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 356
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 359
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    const/16 v2, 0xff

    if-eqz v1, :cond_1

    .line 360
    filled-new-array {v3, v2}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    goto :goto_1

    .line 362
    :cond_1
    filled-new-array {v2, v3}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 364
    :goto_1
    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mDuration:I

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 365
    new-instance v2, Lcom/tamsiree/rxui/view/RxShoppingView$3;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/RxShoppingView$3;-><init>(Lcom/tamsiree/rxui/view/RxShoppingView;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 384
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 387
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    if-eqz v1, :cond_2

    .line 388
    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v2, v2, 0x2

    sub-int v2, v1, v2

    div-int/lit8 v1, v1, 0x2

    filled-new-array {v2, v1}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    goto :goto_2

    .line 390
    :cond_2
    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    div-int/lit8 v2, v1, 0x2

    iget v3, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v1, v3

    filled-new-array {v2, v1}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 392
    :goto_2
    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mDuration:I

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 393
    new-instance v2, Lcom/tamsiree/rxui/view/RxShoppingView$4;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/RxShoppingView$4;-><init>(Lcom/tamsiree/rxui/view/RxShoppingView;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 412
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 415
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    if-eqz v1, :cond_3

    .line 416
    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v3, v2, 0x2

    sub-int/2addr v1, v3

    div-int/lit8 v2, v2, 0x2

    filled-new-array {v1, v2}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    goto :goto_3

    .line 418
    :cond_3
    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v2, v1, 0x2

    iget v3, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v3, v1

    filled-new-array {v2, v3}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    .line 420
    :goto_3
    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mDuration:I

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 421
    new-instance v2, Lcom/tamsiree/rxui/view/RxShoppingView$5;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/RxShoppingView$5;-><init>(Lcom/tamsiree/rxui/view/RxShoppingView;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 441
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 443
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    .line 444
    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mDuration:I

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 445
    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    .line 446
    invoke-virtual {v1}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 130
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 132
    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mState:I

    if-nez v0, :cond_0

    .line 133
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawBgMove(Landroid/graphics/Canvas;)V

    .line 134
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawShoppingText(Landroid/graphics/Canvas;)V

    return-void

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 136
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawBgMove(Landroid/graphics/Canvas;)V

    return-void

    :cond_1
    const/4 v2, 0x2

    const/4 v3, 0x3

    if-ne v0, v2, :cond_3

    .line 138
    iput v3, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mState:I

    .line 139
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    if-eqz v0, :cond_2

    .line 140
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawAddBtn(Landroid/graphics/Canvas;)V

    .line 141
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxShoppingView;->startRotateAnim()V

    return-void

    .line 143
    :cond_2
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawBgMove(Landroid/graphics/Canvas;)V

    .line 144
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawShoppingText(Landroid/graphics/Canvas;)V

    const/4 p1, 0x0

    .line 145
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mState:I

    .line 146
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    .line 147
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    return-void

    :cond_3
    if-ne v0, v3, :cond_4

    .line 150
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintMinus:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mAlpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 151
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mPaintNum:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mAlpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 152
    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mAngle:I

    int-to-float v0, v0

    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawMinusBtn(Landroid/graphics/Canvas;F)V

    .line 153
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawNumText(Landroid/graphics/Canvas;)V

    .line 154
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawAddBtn(Landroid/graphics/Canvas;)V

    return-void

    :cond_4
    const/4 v1, 0x4

    if-ne v0, v1, :cond_5

    .line 156
    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mAngle:I

    int-to-float v0, v0

    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawMinusBtn(Landroid/graphics/Canvas;F)V

    .line 157
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawNumText(Landroid/graphics/Canvas;)V

    .line 158
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView;->drawAddBtn(Landroid/graphics/Canvas;)V

    .line 159
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    if-nez p1, :cond_5

    .line 160
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxShoppingView;->startMoveAnim()V

    :cond_5
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 125
    iget p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    iget p2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxShoppingView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 245
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-eqz v0, :cond_0

    .line 286
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 248
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mState:I

    const/4 v1, 0x1

    if-nez v0, :cond_1

    .line 249
    iget p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    .line 250
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxShoppingView;->startMoveAnim()V

    .line 251
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mShoppingClickListener:Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;

    if-eqz p1, :cond_7

    .line 252
    iget v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;->onAddClick(I)V

    goto/16 :goto_0

    :cond_1
    const/4 v2, 0x4

    if-ne v0, v2, :cond_7

    .line 255
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v2, Landroid/graphics/PointF;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_WIDTH:I

    iget v4, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v5, v4, 0x2

    sub-int/2addr v3, v5

    int-to-float v3, v3

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iget v3, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    invoke-direct {p0, v0, v2, v3}, Lcom/tamsiree/rxui/view/RxShoppingView;->isPointInCircle(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 256
    iget p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    if-lez p1, :cond_2

    add-int/2addr p1, v1

    .line 257
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    .line 258
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    .line 259
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mShoppingClickListener:Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;

    if-eqz v0, :cond_2

    .line 260
    invoke-interface {v0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;->onAddClick(I)V

    .line 263
    :cond_2
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxShoppingView;->invalidate()V

    goto :goto_0

    .line 264
    :cond_3
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {v0, v2, p1}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance p1, Landroid/graphics/PointF;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v3, v2, 0x2

    int-to-float v3, v3

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-direct {p1, v3, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iget v2, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->MAX_HEIGHT:I

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-direct {p0, v0, p1, v2}, Lcom/tamsiree/rxui/view/RxShoppingView;->isPointInCircle(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 265
    iget p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    if-le p1, v1, :cond_5

    sub-int/2addr p1, v1

    .line 266
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    .line 267
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mShoppingClickListener:Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;

    if-eqz v0, :cond_4

    .line 268
    invoke-interface {v0, p1}, Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;->onMinusClick(I)V

    .line 270
    :cond_4
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxShoppingView;->invalidate()V

    goto :goto_0

    .line 272
    :cond_5
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mShoppingClickListener:Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    .line 273
    invoke-interface {p1, v0}, Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;->onMinusClick(I)V

    :cond_6
    const/4 p1, 0x3

    .line 275
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mState:I

    .line 276
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mIsForward:Z

    .line 277
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxShoppingView;->startRotateAnim()V

    :cond_7
    :goto_0
    return v1
.end method

.method public setOnShoppingClickListener(Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;)V
    .locals 0

    .line 461
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mShoppingClickListener:Lcom/tamsiree/rxui/view/RxShoppingView$ShoppingClickListener;

    return-void
.end method

.method public setTextNum(I)V
    .locals 0

    .line 455
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mNum:I

    const/4 p1, 0x4

    .line 456
    iput p1, p0, Lcom/tamsiree/rxui/view/RxShoppingView;->mState:I

    .line 457
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxShoppingView;->invalidate()V

    return-void
.end method
