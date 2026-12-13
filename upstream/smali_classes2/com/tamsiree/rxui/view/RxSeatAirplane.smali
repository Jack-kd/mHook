.class public Lcom/tamsiree/rxui/view/RxSeatAirplane;
.super Landroid/view/View;
.source "RxSeatAirplane.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;,
        Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;,
        Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;,
        Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;,
        Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;,
        Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;
    }
.end annotation


# instance fields
.field fixedThreadPool:Ljava/util/concurrent/ExecutorService;

.field private mAnimatedValue:F

.field private mBitmapArrow:Landroid/graphics/Bitmap;

.field private mBitmapCabin:Landroid/graphics/Bitmap;

.field private mBitmapFuselage:Landroid/graphics/Bitmap;

.field private mBitmapSeatNormal:Landroid/graphics/Bitmap;

.field private mBitmapSeatSelected:Landroid/graphics/Bitmap;

.field private mBitmapSeatSelecting:Landroid/graphics/Bitmap;

.field private mBitmapTail:Landroid/graphics/Bitmap;

.field private mHandler:Landroid/os/Handler;

.field private mPaint:Landroid/graphics/Paint;

.field private mPaintMap:Landroid/graphics/Paint;

.field private mPaintOther:Landroid/graphics/Paint;

.field private mSeatSelected:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;",
            ">;"
        }
    .end annotation
.end field

.field private mSeatSelecting:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;",
            ">;"
        }
    .end annotation
.end field

.field private mSeatSelectingRectF:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private mSeats:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private maxSelectStates:I

.field private moveY:F

.field private pathArrow:Landroid/graphics/Path;

.field private pathFuselage:Landroid/graphics/Path;

.field private pathTail:Landroid/graphics/Path;

.field private rectFCabin:Landroid/graphics/RectF;

.field rectFWC:Landroid/graphics/RectF;

.field rectFWall:Landroid/graphics/RectF;

.field private scaleMap:F

.field private scaleMaxValue:F

.field private scaleValue:F

.field private valueAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 117
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 121
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 125
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 55
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeats:Ljava/util/HashMap;

    .line 58
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelecting:Ljava/util/HashMap;

    .line 61
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelected:Ljava/util/HashMap;

    .line 64
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelectingRectF:Ljava/util/HashMap;

    const/4 p1, 0x0

    .line 70
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapCabin:Landroid/graphics/Bitmap;

    .line 72
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapFuselage:Landroid/graphics/Bitmap;

    .line 73
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapArrow:Landroid/graphics/Bitmap;

    .line 74
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapTail:Landroid/graphics/Bitmap;

    .line 75
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatNormal:Landroid/graphics/Bitmap;

    .line 76
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatSelected:Landroid/graphics/Bitmap;

    .line 77
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatSelecting:Landroid/graphics/Bitmap;

    const/high16 p1, 0x40000000    # 2.0f

    .line 79
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleValue:F

    const/high16 p1, 0x40400000    # 3.0f

    .line 80
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    const/high16 p1, 0x41200000    # 10.0f

    .line 81
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMap:F

    const/16 p1, 0xa

    .line 82
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->maxSelectStates:I

    const/4 p1, 0x0

    .line 83
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    .line 129
    new-instance p2, Lcom/tamsiree/rxui/view/RxSeatAirplane$1;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane$1;-><init>(Lcom/tamsiree/rxui/view/RxSeatAirplane;)V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mHandler:Landroid/os/Handler;

    .line 1162
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    const/4 p1, 0x3

    .line 1342
    invoke-static {p1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->fixedThreadPool:Ljava/util/concurrent/ExecutorService;

    .line 126
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->initPaint()V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/Paint;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F
    .locals 0

    .line 46
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    return p0
.end method

.method static synthetic access$1000(Lcom/tamsiree/rxui/view/RxSeatAirplane;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;)Landroid/graphics/Bitmap;
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getSeat(FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$102(Lcom/tamsiree/rxui/view/RxSeatAirplane;F)F
    .locals 0

    .line 46
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    return p1
.end method

.method static synthetic access$1100(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/os/Handler;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F
    .locals 0

    .line 46
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    return p0
.end method

.method static synthetic access$202(Lcom/tamsiree/rxui/view/RxSeatAirplane;F)F
    .locals 0

    .line 46
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    return p1
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Landroid/graphics/RectF;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    return-object p0
.end method

.method static synthetic access$400(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeats:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$500(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelecting:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$600(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelectingRectF:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$700(Lcom/tamsiree/rxui/view/RxSeatAirplane;)I
    .locals 0

    .line 46
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->maxSelectStates:I

    return p0
.end method

.method static synthetic access$800(Lcom/tamsiree/rxui/view/RxSeatAirplane;)Ljava/util/HashMap;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelected:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$900(Lcom/tamsiree/rxui/view/RxSeatAirplane;)F
    .locals 0

    .line 46
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMap:F

    return p0
.end method

.method private drawSeatFirst(Landroid/graphics/Canvas;)V
    .locals 12

    .line 670
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeats:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 672
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x41100000    # 9.0f

    div-float v6, v0, v1

    const/4 v0, 0x0

    move v3, v0

    :goto_0
    const/4 v1, 0x7

    if-ge v3, v1, :cond_4

    move v4, v0

    :goto_1
    if-ge v4, v1, :cond_3

    const/4 v2, 0x2

    if-ge v4, v2, :cond_0

    .line 677
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Left:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v8, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Frist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v2 .. v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    goto :goto_2

    :cond_0
    move-object v5, p1

    const/4 p1, 0x5

    if-ge v4, p1, :cond_1

    const/4 v2, 0x6

    if-ge v3, v2, :cond_1

    .line 681
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v8, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Frist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    goto :goto_2

    :cond_1
    if-lt v4, p1, :cond_2

    .line 686
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Right:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v8, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Frist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    goto :goto_2

    :cond_2
    move-object v2, p0

    :goto_2
    add-int/lit8 v4, v4, 0x1

    move-object p1, v5

    goto :goto_1

    :cond_3
    move-object v2, p0

    move-object v5, p1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    move-object v2, p0

    move-object v5, p1

    .line 697
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v3, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v0, v3

    add-float/2addr v0, v6

    int-to-float v1, v1

    const/high16 v3, 0x40200000    # 2.5f

    add-float/2addr v3, v1

    mul-float/2addr v3, v6

    add-float/2addr v0, v3

    div-float v7, v6, v4

    add-float/2addr v0, v7

    iput v0, p1, Landroid/graphics/RectF;->top:F

    .line 700
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v8, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v8

    div-float/2addr v8, v4

    add-float/2addr v0, v8

    add-float/2addr v0, v6

    const/high16 v8, 0x40900000    # 4.5f

    add-float/2addr v8, v1

    mul-float/2addr v8, v6

    add-float/2addr v0, v8

    add-float/2addr v0, v7

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    .line 704
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/high16 v9, 0x40400000    # 3.0f

    div-float v9, v6, v9

    add-float/2addr v0, v9

    iput v0, p1, Landroid/graphics/RectF;->left:F

    .line 705
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v9

    mul-float v10, v6, v4

    add-float/2addr v0, v10

    iput v0, p1, Landroid/graphics/RectF;->right:F

    .line 709
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 711
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 714
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->drawWcText(Landroid/graphics/RectF;Landroid/graphics/Canvas;)V

    .line 717
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    .line 720
    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v11, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v11

    div-float/2addr v11, v4

    add-float/2addr v0, v11

    add-float/2addr v0, v6

    const/high16 v11, 0x3f800000    # 1.0f

    add-float/2addr v11, v1

    mul-float/2addr v11, v6

    add-float/2addr v0, v11

    add-float/2addr v0, v7

    iput v0, p1, Landroid/graphics/RectF;->top:F

    .line 722
    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v11, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v11

    div-float/2addr v11, v4

    add-float/2addr v0, v11

    add-float/2addr v0, v6

    add-float/2addr v0, v8

    add-float/2addr v0, v7

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    .line 725
    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr v0, v7

    iput v0, p1, Landroid/graphics/RectF;->left:F

    .line 727
    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    mul-float/2addr v1, v6

    add-float/2addr v0, v1

    add-float/2addr v0, v10

    sub-float/2addr v0, v9

    sub-float/2addr v0, v10

    sub-float/2addr v0, v7

    iput v0, p1, Landroid/graphics/RectF;->right:F

    .line 730
    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 733
    invoke-direct {p0, p1, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->drawWifiLogo(Landroid/graphics/RectF;Landroid/graphics/Canvas;)V

    .line 736
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v11, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v11

    div-float/2addr v11, v4

    add-float/2addr v0, v11

    add-float/2addr v0, v6

    add-float/2addr v0, v3

    add-float/2addr v0, v7

    iput v0, p1, Landroid/graphics/RectF;->top:F

    .line 739
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v3, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v3, v4

    add-float/2addr v0, v3

    add-float/2addr v0, v6

    add-float/2addr v0, v8

    add-float/2addr v0, v7

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    .line 743
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v1

    add-float/2addr v0, v10

    sub-float/2addr v0, v9

    iput v0, p1, Landroid/graphics/RectF;->right:F

    .line 745
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v1

    add-float/2addr v0, v10

    sub-float/2addr v0, v9

    sub-float/2addr v0, v10

    iput v0, p1, Landroid/graphics/RectF;->left:F

    .line 749
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 750
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 751
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->drawWcText(Landroid/graphics/RectF;Landroid/graphics/Canvas;)V

    .line 752
    invoke-direct {p0, v5, v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->drawSeatSecond(Landroid/graphics/Canvas;F)V

    return-void
.end method

.method private drawSeatLast(Landroid/graphics/Canvas;)V
    .locals 9

    .line 909
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x41400000    # 12.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    const/4 v1, 0x0

    move v3, v1

    :goto_0
    const/16 v2, 0x13

    if-ge v3, v2, :cond_3

    move v4, v1

    :goto_1
    const/16 v2, 0xa

    if-ge v4, v2, :cond_2

    const/4 v2, 0x3

    if-ge v4, v2, :cond_0

    int-to-float v6, v0

    .line 916
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Left:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v8, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Last:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v2 .. v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    goto :goto_2

    :cond_0
    move-object v5, p1

    const/4 p1, 0x7

    if-ge v4, p1, :cond_1

    int-to-float v6, v0

    .line 920
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v8, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Last:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    goto :goto_2

    :cond_1
    int-to-float v6, v0

    .line 924
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Right:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v8, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Last:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    :goto_2
    add-int/lit8 v4, v4, 0x1

    move-object p1, v5

    goto :goto_1

    :cond_2
    move-object v5, p1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private drawSeatMap(Landroid/graphics/Canvas;)V
    .locals 9

    .line 616
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 619
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMap:F

    div-float/2addr v0, v1

    .line 620
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/high16 v3, 0x40200000    # 2.5f

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMap:F

    div-float/2addr v1, v2

    .line 621
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMap:F

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    .line 622
    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    const v6, 0x3f4ccccd    # 0.8f

    mul-float/2addr v5, v6

    add-float/2addr v4, v5

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v0

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 623
    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v8

    mul-float/2addr v8, v6

    add-float/2addr v7, v8

    add-float/2addr v7, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    add-float/2addr v7, v1

    invoke-direct {v2, v3, v4, v5, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 624
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    const/16 v3, 0x8a

    invoke-static {v3, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 625
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    const/16 v3, 0x50

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 627
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 628
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 630
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMap:F

    div-float/2addr v1, v2

    .line 632
    new-instance v2, Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 633
    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    mul-float/2addr v7, v6

    add-float/2addr v5, v7

    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    add-float/2addr v5, v7

    iget v8, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMap:F

    div-float/2addr v7, v8

    add-float/2addr v5, v7

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    add-float/2addr v7, v0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 635
    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v8

    mul-float/2addr v8, v6

    add-float/2addr v0, v8

    add-float/2addr v0, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    add-float/2addr v0, v1

    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMap:F

    div-float/2addr v1, v6

    add-float/2addr v0, v1

    invoke-direct {v2, v4, v5, v7, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 636
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 637
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v4, 0x3f400000    # 0.75f

    invoke-static {v1, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 638
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    const/high16 v1, -0x10000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 640
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 642
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 644
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelectingRectF:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 645
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 646
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 647
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 648
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 650
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelectingRectF:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 652
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    .line 654
    iget v3, v2, Landroid/graphics/RectF;->top:F

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    add-float/2addr v3, v4

    iput v3, v0, Landroid/graphics/RectF;->top:F

    .line 655
    iget v3, v2, Landroid/graphics/RectF;->bottom:F

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    add-float/2addr v3, v4

    iput v3, v0, Landroid/graphics/RectF;->bottom:F

    .line 656
    iget v3, v2, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-static {v4, v5}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v3, v4

    iput v3, v0, Landroid/graphics/RectF;->left:F

    .line 657
    iget v2, v2, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v5}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v0, Landroid/graphics/RectF;->right:F

    .line 659
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private drawSeatSecond(Landroid/graphics/Canvas;F)V
    .locals 16

    move-object/from16 v0, p0

    .line 760
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    div-float v4, v1, v2

    const/4 v7, 0x0

    move v1, v7

    :goto_0
    const/4 v2, 0x3

    const/16 v8, 0x8

    if-ge v1, v2, :cond_3

    move v2, v7

    :goto_1
    if-ge v2, v8, :cond_2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    .line 766
    sget-object v5, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Left:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v6, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Second:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object/from16 v3, p1

    invoke-direct/range {v0 .. v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    move-object/from16 v0, p0

    goto :goto_2

    :cond_0
    const/4 v0, 0x6

    if-ge v2, v0, :cond_1

    .line 772
    sget-object v5, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v6, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Second:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    invoke-direct/range {v0 .. v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    goto :goto_2

    .line 777
    :cond_1
    sget-object v5, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Right:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v6, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Second:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    invoke-direct/range {v0 .. v6}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    move-object/from16 v3, p1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    move-object/from16 v3, p1

    .line 786
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 788
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x41500000    # 13.0f

    mul-float v5, v5, p2

    add-float/2addr v2, v5

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 790
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    add-float/2addr v2, v6

    add-float v2, v2, p2

    const/4 v6, 0x4

    int-to-float v6, v6

    mul-float/2addr v6, v4

    add-float/2addr v2, v6

    div-float v9, v4, v7

    add-float/2addr v2, v9

    iput v2, v1, Landroid/graphics/RectF;->top:F

    .line 792
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/high16 v10, 0x40400000    # 3.0f

    div-float v11, v4, v10

    add-float/2addr v2, v11

    iput v2, v1, Landroid/graphics/RectF;->left:F

    .line 793
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v11

    const/high16 v11, 0x40200000    # 2.5f

    mul-float/2addr v11, v4

    add-float/2addr v2, v11

    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 795
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v5

    iget-object v12, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 797
    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v12

    div-float/2addr v12, v7

    add-float/2addr v2, v12

    add-float v2, v2, p2

    add-float/2addr v2, v6

    add-float/2addr v2, v9

    .line 799
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v7}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v12

    int-to-float v12, v12

    iget v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    mul-float/2addr v12, v13

    const/high16 v13, 0x3f800000    # 1.0f

    cmpg-float v12, v12, v13

    const/4 v14, 0x1

    if-gez v12, :cond_4

    move v12, v14

    goto :goto_3

    :cond_4
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v7}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v12

    int-to-float v12, v12

    iget v15, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    mul-float/2addr v12, v15

    float-to-int v12, v12

    :goto_3
    int-to-float v12, v12

    add-float/2addr v2, v12

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    .line 800
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v13}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-static {v12, v13}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v12

    int-to-float v12, v12

    iget-object v15, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, v2, v12, v15}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 801
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v5

    iget-object v12, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 803
    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v12

    div-float/2addr v12, v7

    add-float/2addr v2, v12

    add-float v2, v2, p2

    add-float/2addr v2, v6

    add-float/2addr v2, v9

    iput v2, v1, Landroid/graphics/RectF;->top:F

    .line 805
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    int-to-float v8, v8

    mul-float/2addr v8, v4

    add-float/2addr v2, v8

    mul-float/2addr v4, v7

    add-float/2addr v2, v4

    div-float v10, p2, v10

    sub-float/2addr v2, v10

    sub-float/2addr v2, v11

    iput v2, v1, Landroid/graphics/RectF;->left:F

    .line 807
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v8

    add-float/2addr v2, v4

    sub-float/2addr v2, v10

    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 809
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v5

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 811
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v4, v7

    add-float/2addr v2, v4

    add-float v2, v2, p2

    add-float/2addr v2, v6

    add-float/2addr v2, v9

    .line 813
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v7}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    iget v5, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    mul-float/2addr v4, v5

    cmpg-float v4, v4, v13

    if-gez v4, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v7}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    iget v5, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    mul-float/2addr v4, v5

    float-to-int v14, v4

    :goto_4
    int-to-float v4, v14

    add-float/2addr v2, v4

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    .line 814
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v13}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v13}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawSeatTourist(Landroid/graphics/Canvas;)V
    .locals 12

    .line 821
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x41400000    # 12.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    const/4 v1, 0x0

    move v3, v1

    :goto_0
    const/16 v2, 0x19

    const/16 v9, 0xa

    if-ge v3, v2, :cond_3

    move v4, v1

    :goto_1
    if-ge v4, v9, :cond_2

    const/4 v2, 0x3

    if-ge v4, v2, :cond_0

    int-to-float v6, v0

    .line 829
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Left:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v8, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Tourist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v2 .. v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    goto :goto_2

    :cond_0
    move-object v5, p1

    const/4 p1, 0x7

    if-ge v4, p1, :cond_1

    int-to-float v6, v0

    .line 834
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v8, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Tourist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    goto :goto_2

    :cond_1
    int-to-float v6, v0

    .line 838
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Right:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    sget-object v8, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Tourist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V

    :goto_2
    add-int/lit8 v4, v4, 0x1

    move-object p1, v5

    goto :goto_1

    :cond_2
    move-object v2, p0

    move-object v5, p1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    move-object v2, p0

    move-object v5, p1

    .line 848
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    int-to-float v3, v0

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float/2addr v4, v3

    add-float/2addr v1, v4

    mul-int/lit8 v6, v0, 0x1a

    int-to-float v6, v6

    add-float/2addr v1, v6

    iput v1, p1, Landroid/graphics/RectF;->top:F

    .line 852
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget v1, p1, Landroid/graphics/RectF;->top:F

    mul-int/lit8 v7, v0, 0x3

    int-to-float v7, v7

    add-float/2addr v1, v7

    iput v1, p1, Landroid/graphics/RectF;->bottom:F

    .line 855
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    const/high16 v8, 0x40400000    # 3.0f

    div-float v8, v3, v8

    add-float/2addr v1, v8

    iput v1, p1, Landroid/graphics/RectF;->left:F

    .line 856
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v8

    add-float/2addr v1, v7

    iput v1, p1, Landroid/graphics/RectF;->right:F

    .line 857
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 859
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 861
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->drawWcText(Landroid/graphics/RectF;Landroid/graphics/Canvas;)V

    .line 864
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    .line 866
    iget-object v1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v1, v4

    add-float/2addr v1, v6

    iput v1, p1, Landroid/graphics/RectF;->top:F

    .line 870
    iget v1, p1, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v7

    iput v1, p1, Landroid/graphics/RectF;->bottom:F

    .line 873
    iget-object v1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v10, 0x40000000    # 2.0f

    div-float v11, v3, v10

    add-float/2addr v1, v11

    iput v1, p1, Landroid/graphics/RectF;->left:F

    .line 875
    iget-object v1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    mul-int/2addr v9, v0

    int-to-float v0, v9

    add-float/2addr v1, v0

    mul-float/2addr v3, v10

    add-float/2addr v1, v3

    sub-float/2addr v1, v8

    sub-float/2addr v1, v7

    sub-float/2addr v1, v11

    iput v1, p1, Landroid/graphics/RectF;->right:F

    .line 879
    iget-object v1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 882
    invoke-direct {p0, p1, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->drawWifiLogo(Landroid/graphics/RectF;Landroid/graphics/Canvas;)V

    .line 885
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v1, v4

    add-float/2addr v1, v6

    iput v1, p1, Landroid/graphics/RectF;->top:F

    .line 889
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget v1, p1, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v7

    iput v1, p1, Landroid/graphics/RectF;->bottom:F

    .line 892
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v0

    add-float/2addr v1, v3

    sub-float/2addr v1, v8

    sub-float/2addr v1, v7

    iput v1, p1, Landroid/graphics/RectF;->left:F

    .line 894
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v0

    add-float/2addr v1, v3

    sub-float/2addr v1, v8

    iput v1, p1, Landroid/graphics/RectF;->right:F

    .line 896
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 898
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget-object v0, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 901
    iget-object p1, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->drawWcText(Landroid/graphics/RectF;Landroid/graphics/Canvas;)V

    return-void
.end method

.method private drawWcText(Landroid/graphics/RectF;Landroid/graphics/Canvas;)V
    .locals 4

    .line 1288
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1289
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    const/16 v1, 0x96

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1291
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    .line 1292
    const-string v2, "WC"

    invoke-virtual {p0, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getFontlength(Landroid/graphics/Paint;Ljava/lang/String;)F

    move-result v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v1, v3

    sub-float/2addr v0, v1

    .line 1294
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getFontHeight(Landroid/graphics/Paint;Ljava/lang/String;)F

    move-result v1

    const/high16 v3, 0x40400000    # 3.0f

    div-float/2addr v1, v3

    add-float/2addr p1, v1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    .line 1290
    invoke-virtual {p2, v2, v0, p1, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1297
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method private drawWifiLogo(Landroid/graphics/RectF;Landroid/graphics/Canvas;)V
    .locals 11

    .line 1302
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/high16 v2, 0x40800000    # 4.0f

    div-float/2addr v0, v2

    .line 1304
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    div-float v2, v0, v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1305
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    const/16 v3, 0x96

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    const/high16 v2, 0x40600000    # 3.5f

    mul-float/2addr v2, v0

    div-float/2addr v2, v1

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x4

    if-ge v3, v4, :cond_2

    int-to-float v4, v3

    const/high16 v5, 0x3f000000    # 0.5f

    add-float/2addr v4, v5

    mul-float/2addr v4, v0

    if-nez v3, :cond_0

    div-float v4, v0, v1

    .line 1314
    :cond_0
    new-instance v6, Landroid/graphics/RectF;

    .line 1315
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    sub-float/2addr v5, v4

    .line 1316
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result v7

    sub-float/2addr v7, v4

    add-float/2addr v7, v2

    .line 1317
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v8

    add-float/2addr v8, v4

    .line 1318
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    add-float/2addr v9, v4

    add-float/2addr v9, v2

    invoke-direct {v6, v5, v7, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-eqz v3, :cond_1

    .line 1320
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v9, 0x0

    .line 1321
    iget-object v10, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    const/high16 v7, -0x3cf90000    # -135.0f

    const/high16 v8, 0x42b40000    # 90.0f

    move-object v5, p2

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_1
    move-object v5, p2

    .line 1324
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v9, 0x1

    .line 1325
    iget-object v10, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    const/high16 v7, -0x3cf90000    # -135.0f

    const/high16 v8, 0x42b40000    # 90.0f

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    :goto_1
    add-int/lit8 v3, v3, 0x1

    move-object p2, v5

    goto :goto_0

    .line 1330
    :cond_2
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1331
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    const/16 p2, 0xff

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method private getBitmapCabin()Landroid/graphics/Bitmap;
    .locals 6

    .line 1061
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapCabin:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 1062
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapCabin:Landroid/graphics/Bitmap;

    .line 1063
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapCabin:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1064
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1065
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->top:F

    .line 1066
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v3, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    .line 1067
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41000000    # 8.0f

    div-float/2addr v2, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v2, v4

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v3

    div-float/2addr v5, v4

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2, v5, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1071
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapCabin:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private getBitmapTail()Landroid/graphics/Bitmap;
    .locals 9

    .line 1244
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapTail:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 1245
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapTail:Landroid/graphics/Bitmap;

    .line 1246
    new-instance v0, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapTail:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1247
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 1248
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v3, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    .line 1249
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1250
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 1249
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1252
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1253
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    mul-float/2addr v6, v4

    add-float/2addr v3, v6

    .line 1252
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1254
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1255
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    mul-float/2addr v6, v5

    add-float/2addr v3, v6

    .line 1254
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1256
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1257
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    mul-float/2addr v6, v4

    add-float/2addr v3, v6

    .line 1256
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1258
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1259
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    mul-float/2addr v6, v5

    add-float/2addr v3, v6

    .line 1258
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1260
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1261
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    mul-float/2addr v6, v4

    add-float/2addr v3, v6

    .line 1260
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1262
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 1264
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1266
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 1267
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v3, v5

    const v6, 0x3dcccccd    # 0.1f

    mul-float/2addr v3, v6

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1268
    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    mul-float/2addr v7, v4

    add-float/2addr v3, v7

    .line 1267
    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1269
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1270
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1271
    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    const/high16 v8, 0x40400000    # 3.0f

    mul-float/2addr v7, v8

    add-float/2addr v3, v7

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1272
    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v8

    div-float/2addr v8, v5

    mul-float/2addr v8, v6

    add-float/2addr v7, v8

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1273
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    .line 1269
    invoke-virtual {v1, v2, v3, v7, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1275
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 1276
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1277
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    const/16 v2, 0x96

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1278
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1281
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapTail:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private getSeat(FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;)Landroid/graphics/Bitmap;
    .locals 2

    .line 937
    sget-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->Normal:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    const/high16 v1, 0x3f800000    # 1.0f

    if-ne p2, v0, :cond_2

    .line 938
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatNormal:Landroid/graphics/Bitmap;

    if-nez p2, :cond_0

    .line 939
    sget p2, Lcom/tamsiree/rxui/R$drawable;->seat_gray:I

    invoke-direct {p0, p2, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setBitmapSize(IF)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatNormal:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 941
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpl-float p2, p2, v1

    if-lez p2, :cond_1

    .line 942
    sget p2, Lcom/tamsiree/rxui/R$drawable;->seat_gray:I

    invoke-direct {p0, p2, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setBitmapSize(IF)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatNormal:Landroid/graphics/Bitmap;

    .line 946
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatNormal:Landroid/graphics/Bitmap;

    return-object p1

    .line 948
    :cond_2
    sget-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->Selected:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    if-ne p2, v0, :cond_5

    .line 949
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatSelected:Landroid/graphics/Bitmap;

    if-nez p2, :cond_3

    .line 950
    sget p2, Lcom/tamsiree/rxui/R$drawable;->seat_sold:I

    invoke-direct {p0, p2, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setBitmapSize(IF)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatSelected:Landroid/graphics/Bitmap;

    goto :goto_1

    .line 951
    :cond_3
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpl-float p2, p2, v1

    if-lez p2, :cond_4

    .line 952
    sget p2, Lcom/tamsiree/rxui/R$drawable;->seat_sold:I

    invoke-direct {p0, p2, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setBitmapSize(IF)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatSelected:Landroid/graphics/Bitmap;

    .line 957
    :cond_4
    :goto_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatSelected:Landroid/graphics/Bitmap;

    return-object p1

    .line 960
    :cond_5
    sget-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->Selecting:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    if-ne p2, v0, :cond_8

    .line 961
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatSelecting:Landroid/graphics/Bitmap;

    if-nez p2, :cond_6

    .line 962
    sget p2, Lcom/tamsiree/rxui/R$drawable;->seat_green:I

    invoke-direct {p0, p2, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setBitmapSize(IF)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatSelecting:Landroid/graphics/Bitmap;

    goto :goto_2

    .line 963
    :cond_6
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float p2, p2

    sub-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpl-float p2, p2, v1

    if-lez p2, :cond_7

    .line 964
    sget p2, Lcom/tamsiree/rxui/R$drawable;->seat_green:I

    invoke-direct {p0, p2, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setBitmapSize(IF)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatSelecting:Landroid/graphics/Bitmap;

    .line 967
    :cond_7
    :goto_2
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapSeatSelecting:Landroid/graphics/Bitmap;

    return-object p1

    :cond_8
    const/4 p1, 0x0

    return-object p1
.end method

.method private getSeatKeyName(II)Ljava/lang/String;
    .locals 1

    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "#"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private initPaint()V
    .locals 4

    .line 170
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 171
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 172
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 173
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 175
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    .line 176
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 177
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    const/16 v2, 0x8a

    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 178
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 179
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    .line 180
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 181
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 182
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintMap:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 184
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 185
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    .line 186
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    .line 188
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    .line 189
    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 190
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    .line 191
    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 192
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathTail:Landroid/graphics/Path;

    .line 193
    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 195
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 198
    :cond_0
    new-instance v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxui/view/RxSeatAirplane$2;-><init>(Lcom/tamsiree/rxui/view/RxSeatAirplane;Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private setBitmap(Landroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;FF)V
    .locals 8

    .line 1346
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->fixedThreadPool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;

    move-object v2, p0

    move-object v7, p1

    move v3, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v7}, Lcom/tamsiree/rxui/view/RxSeatAirplane$5;-><init>(Lcom/tamsiree/rxui/view/RxSeatAirplane;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;FFLandroid/graphics/Canvas;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private setBitmapSize(IF)Landroid/graphics/Bitmap;
    .locals 2

    .line 974
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    mul-float/2addr p2, v0

    .line 978
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p2, v0

    .line 979
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p2

    float-to-int v0, v0

    .line 980
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    float-to-int p2, v1

    const/4 v1, 0x1

    .line 979
    invoke-static {p1, v0, p2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private setSeat(IILandroid/graphics/Canvas;FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;)V
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    .line 373
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Frist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    const/high16 v8, 0x40400000    # 3.0f

    const/high16 v9, 0x3f800000    # 1.0f

    const/high16 v10, 0x40000000    # 2.0f

    const/4 v11, 0x0

    if-ne v6, v7, :cond_2

    .line 374
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Left:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v7, :cond_0

    .line 375
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v12, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v12

    div-float/2addr v12, v10

    add-float/2addr v7, v12

    add-float/2addr v7, v4

    int-to-float v12, v1

    mul-float/2addr v12, v4

    add-float/2addr v7, v12

    div-float v12, v4, v10

    add-float/2addr v7, v12

    .line 378
    iget-object v12, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v12, v13

    div-float v13, v4, v8

    :goto_0
    add-float/2addr v12, v13

    goto/16 :goto_4

    .line 379
    :cond_0
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v7, :cond_1

    .line 380
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v12, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v12

    div-float/2addr v12, v10

    add-float/2addr v7, v12

    add-float/2addr v7, v4

    int-to-float v12, v1

    mul-float/2addr v12, v4

    add-float/2addr v7, v12

    div-float v12, v4, v10

    add-float/2addr v7, v12

    add-float/2addr v7, v12

    .line 382
    iget-object v12, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v12, v13

    mul-float v13, v4, v9

    goto :goto_0

    .line 383
    :cond_1
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Right:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v7, :cond_b

    .line 384
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v12, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v12

    div-float/2addr v12, v10

    add-float/2addr v7, v12

    add-float/2addr v7, v4

    int-to-float v12, v1

    mul-float/2addr v12, v4

    add-float/2addr v7, v12

    div-float v12, v4, v10

    add-float/2addr v7, v12

    .line 386
    iget-object v12, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v12, v13

    mul-float v13, v4, v10

    add-float/2addr v12, v13

    div-float v13, v4, v8

    sub-float/2addr v12, v13

    goto/16 :goto_4

    .line 389
    :cond_2
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Second:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    if-ne v6, v7, :cond_5

    .line 390
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Left:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    const/high16 v12, 0x41600000    # 14.0f

    if-ne v5, v7, :cond_3

    .line 392
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v7, v13

    div-float v13, v4, v8

    add-float/2addr v7, v13

    .line 393
    iget-object v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->top:F

    mul-float/2addr v12, v4

    add-float/2addr v13, v12

    iget-object v12, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 394
    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v12

    :goto_1
    div-float/2addr v12, v10

    add-float/2addr v13, v12

    add-float/2addr v13, v4

    int-to-float v12, v1

    mul-float/2addr v12, v4

    add-float/2addr v13, v12

    div-float v12, v4, v10

    :goto_2
    add-float/2addr v12, v13

    move/from16 v16, v12

    move v12, v7

    move/from16 v7, v16

    goto/16 :goto_4

    .line 398
    :cond_3
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v7, :cond_4

    .line 401
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v7, v13

    div-float v13, v4, v9

    add-float/2addr v7, v13

    .line 402
    iget-object v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->top:F

    iget-object v14, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v14}, Landroid/graphics/RectF;->width()F

    move-result v14

    div-float/2addr v14, v10

    add-float/2addr v13, v14

    mul-float/2addr v12, v4

    add-float/2addr v13, v12

    add-float/2addr v13, v4

    int-to-float v12, v1

    mul-float/2addr v12, v4

    add-float/2addr v13, v12

    div-float v12, v4, v10

    add-float/2addr v13, v12

    goto :goto_2

    .line 405
    :cond_4
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Right:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v7, :cond_b

    .line 408
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v7, v13

    mul-float v13, v4, v10

    add-float/2addr v7, v13

    div-float v13, v4, v8

    sub-float/2addr v7, v13

    .line 410
    iget-object v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->top:F

    mul-float/2addr v12, v4

    add-float/2addr v13, v12

    iget-object v12, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 412
    invoke-virtual {v12}, Landroid/graphics/RectF;->width()F

    move-result v12

    goto :goto_1

    .line 417
    :cond_5
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Tourist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    const/high16 v12, 0x3fc00000    # 1.5f

    if-ne v6, v7, :cond_8

    .line 418
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Left:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v7, :cond_6

    .line 419
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v7, v13

    div-float v13, v4, v8

    add-float/2addr v7, v13

    .line 421
    iget-object v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->bottom:F

    :goto_3
    mul-float/2addr v12, v4

    add-float/2addr v13, v12

    int-to-float v12, v1

    mul-float/2addr v12, v4

    goto :goto_2

    .line 427
    :cond_6
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v7, :cond_7

    .line 428
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v7, v13

    mul-float v13, v4, v9

    add-float/2addr v7, v13

    .line 431
    iget-object v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->bottom:F

    goto :goto_3

    .line 437
    :cond_7
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Right:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v7, :cond_b

    .line 438
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v7, v13

    mul-float v13, v4, v10

    add-float/2addr v7, v13

    div-float v13, v4, v8

    sub-float/2addr v7, v13

    .line 442
    iget-object v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWall:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->bottom:F

    goto :goto_3

    .line 449
    :cond_8
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Last:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    if-ne v6, v7, :cond_b

    .line 450
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Left:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v7, :cond_9

    .line 453
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v7, v13

    div-float v13, v4, v8

    add-float/2addr v7, v13

    .line 456
    iget-object v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->bottom:F

    goto :goto_3

    .line 462
    :cond_9
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v7, :cond_a

    .line 464
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v7, v13

    mul-float v13, v4, v9

    add-float/2addr v7, v13

    .line 467
    iget-object v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->bottom:F

    goto :goto_3

    .line 473
    :cond_a
    sget-object v7, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Right:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v7, :cond_b

    .line 475
    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    int-to-float v13, v2

    mul-float/2addr v13, v4

    add-float/2addr v7, v13

    mul-float v13, v4, v10

    add-float/2addr v7, v13

    div-float v13, v4, v8

    sub-float/2addr v7, v13

    .line 479
    iget-object v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFWC:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->bottom:F

    goto :goto_3

    :cond_b
    move v7, v11

    move v12, v7

    .line 489
    :goto_4
    new-instance v13, Landroid/graphics/RectF;

    add-float v14, v12, v4

    add-float v15, v7, v4

    invoke-direct {v13, v12, v7, v14, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 492
    sget-object v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Frist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    if-ne v6, v14, :cond_c

    .line 493
    new-instance v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;

    invoke-direct {v14, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;-><init>(II)V

    goto :goto_5

    .line 494
    :cond_c
    sget-object v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Second:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    if-ne v6, v14, :cond_d

    .line 495
    new-instance v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;

    add-int/lit8 v1, v1, 0x7

    invoke-direct {v14, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;-><init>(II)V

    goto :goto_5

    .line 497
    :cond_d
    sget-object v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Tourist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    if-ne v6, v14, :cond_e

    .line 498
    new-instance v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;

    add-int/lit8 v1, v1, 0xa

    invoke-direct {v14, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;-><init>(II)V

    goto :goto_5

    .line 500
    :cond_e
    sget-object v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Last:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    if-ne v6, v14, :cond_f

    .line 501
    new-instance v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;

    add-int/lit8 v1, v1, 0x23

    invoke-direct {v14, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;-><init>(II)V

    goto :goto_5

    :cond_f
    const/4 v14, 0x0

    .line 506
    :goto_5
    iget v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    cmpl-float v1, v1, v9

    if-nez v1, :cond_18

    .line 507
    sget-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Frist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    if-ne v6, v1, :cond_12

    .line 509
    sget-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Left:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-eq v5, v1, :cond_10

    sget-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Right:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v1, :cond_11

    .line 511
    :cond_10
    iget v1, v13, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v10

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    const v6, 0x3fc147ae    # 1.51f

    sub-float/2addr v2, v6

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v2

    iput v1, v13, Landroid/graphics/RectF;->top:F

    .line 513
    iget v1, v13, Landroid/graphics/RectF;->bottom:F

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v10

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    sub-float/2addr v2, v6

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v2

    iput v1, v13, Landroid/graphics/RectF;->bottom:F

    .line 517
    :cond_11
    sget-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v1, :cond_17

    .line 519
    iget v1, v13, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v10

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    const v5, 0x3fe66666    # 1.8f

    sub-float/2addr v2, v5

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    div-float v2, v4, v10

    sub-float/2addr v1, v2

    iget v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v6

    iput v1, v13, Landroid/graphics/RectF;->top:F

    .line 521
    iget v1, v13, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v6

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v6, v10

    sub-float/2addr v1, v6

    iget v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    sub-float/2addr v6, v5

    mul-float v5, v4, v6

    sub-float/2addr v1, v5

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v2

    iput v1, v13, Landroid/graphics/RectF;->bottom:F

    goto/16 :goto_6

    .line 527
    :cond_12
    sget-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Second:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    if-ne v6, v1, :cond_15

    .line 530
    sget-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Left:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-eq v5, v1, :cond_13

    sget-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Right:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v1, :cond_14

    .line 532
    :cond_13
    iget v1, v13, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v10

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    const/high16 v6, 0x3fa00000    # 1.25f

    sub-float/2addr v2, v6

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v2

    iput v1, v13, Landroid/graphics/RectF;->top:F

    .line 534
    iget v1, v13, Landroid/graphics/RectF;->bottom:F

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v10

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    sub-float/2addr v2, v6

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v2

    iput v1, v13, Landroid/graphics/RectF;->bottom:F

    .line 538
    :cond_14
    sget-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatType;

    if-ne v5, v1, :cond_17

    .line 540
    iget v1, v13, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v10

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    const/high16 v5, 0x3fe00000    # 1.75f

    sub-float/2addr v2, v5

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    div-float v2, v4, v10

    sub-float/2addr v1, v2

    iget v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v6

    iput v1, v13, Landroid/graphics/RectF;->top:F

    .line 542
    iget v1, v13, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v6

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v6, v10

    sub-float/2addr v1, v6

    iget v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    sub-float/2addr v6, v5

    mul-float v5, v4, v6

    sub-float/2addr v1, v5

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v2

    iput v1, v13, Landroid/graphics/RectF;->bottom:F

    goto :goto_6

    .line 550
    :cond_15
    sget-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Tourist:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    if-ne v6, v1, :cond_16

    .line 551
    iget v1, v13, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v10

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    sub-float/2addr v2, v9

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v2

    iput v1, v13, Landroid/graphics/RectF;->top:F

    .line 552
    iget v1, v13, Landroid/graphics/RectF;->bottom:F

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v10

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    sub-float/2addr v2, v9

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v2

    iput v1, v13, Landroid/graphics/RectF;->bottom:F

    goto :goto_6

    .line 554
    :cond_16
    sget-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;->Last:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinType;

    if-ne v6, v1, :cond_17

    .line 555
    iget v1, v13, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v10

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    sub-float/2addr v2, v9

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v2

    iput v1, v13, Landroid/graphics/RectF;->top:F

    .line 556
    iget v1, v13, Landroid/graphics/RectF;->bottom:F

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v10

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    sub-float/2addr v2, v9

    mul-float/2addr v2, v4

    sub-float/2addr v1, v2

    iget v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v1, v2

    iput v1, v13, Landroid/graphics/RectF;->bottom:F

    .line 560
    :cond_17
    :goto_6
    iget v1, v13, Landroid/graphics/RectF;->top:F

    cmpl-float v1, v1, v11

    if-lez v1, :cond_18

    iget v1, v13, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_18

    .line 561
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeats:Ljava/util/HashMap;

    invoke-static {v14}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;

    iget v2, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->row:I

    iget v5, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->column:I

    invoke-direct {v0, v2, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getSeatKeyName(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 568
    :cond_18
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelected:Ljava/util/HashMap;

    invoke-static {v14}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;

    iget v2, v2, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->row:I

    iget v5, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->column:I

    invoke-direct {v0, v2, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getSeatKeyName(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_19

    .line 571
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelected:Ljava/util/HashMap;

    iget v2, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->row:I

    iget v5, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->column:I

    invoke-direct {v0, v2, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getSeatKeyName(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    invoke-direct {v0, v4, v1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getSeat(FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, v12, v7, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void

    .line 578
    :cond_19
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelecting:Ljava/util/HashMap;

    iget v2, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->row:I

    iget v5, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->column:I

    invoke-direct {v0, v2, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getSeatKeyName(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 581
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelecting:Ljava/util/HashMap;

    iget v2, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->row:I

    iget v5, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->column:I

    invoke-direct {v0, v2, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getSeatKeyName(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    invoke-direct {v0, v4, v1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getSeat(FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, v12, v7, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 591
    iget v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    cmpl-float v1, v1, v9

    if-nez v1, :cond_1b

    .line 592
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelecting:Ljava/util/HashMap;

    iget v2, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->row:I

    iget v5, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->column:I

    invoke-direct {v0, v2, v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getSeatKeyName(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->Selecting:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    if-ne v1, v2, :cond_1b

    .line 593
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->row:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v14, Lcom/tamsiree/rxui/view/RxSeatAirplane$PointSeat;->column:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 594
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 595
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    const/high16 v5, 0x40800000    # 4.0f

    div-float v5, v4, v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    div-float v2, v4, v10

    add-float/2addr v12, v2

    .line 596
    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    .line 597
    invoke-virtual {v0, v4, v1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getFontlength(Landroid/graphics/Paint;Ljava/lang/String;)F

    move-result v4

    div-float/2addr v4, v10

    sub-float/2addr v12, v4

    add-float/2addr v7, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    .line 598
    invoke-virtual {v0, v2, v1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getFontHeight(Landroid/graphics/Paint;Ljava/lang/String;)F

    move-result v2

    div-float/2addr v2, v8

    add-float/2addr v7, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    .line 596
    invoke-virtual {v3, v1, v12, v7, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 601
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaintOther:Landroid/graphics/Paint;

    const/16 v2, 0x8a

    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    return-void

    .line 606
    :cond_1a
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->isInEditMode()Z

    move-result v1

    if-eqz v1, :cond_1c

    :cond_1b
    return-void

    .line 609
    :cond_1c
    sget-object v1, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->Normal:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    invoke-direct {v0, v4, v1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getSeat(FLcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, v12, v7, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private startViewAnim(FFJZ)Landroid/animation/ValueAnimator;
    .locals 2

    if-eqz p5, :cond_0

    .line 1178
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 1179
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    .line 1180
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->invalidate()V

    :cond_0
    const/4 v0, 0x2

    .line 1184
    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    .line 1185
    invoke-virtual {p2, p3, p4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1186
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance p3, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p3}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p2, p3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1187
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p2, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 1188
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p2, p1}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 1189
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/tamsiree/rxui/view/RxSeatAirplane$3;

    invoke-direct {p2, p0, p5}, Lcom/tamsiree/rxui/view/RxSeatAirplane$3;-><init>(Lcom/tamsiree/rxui/view/RxSeatAirplane;Z)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1202
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/tamsiree/rxui/view/RxSeatAirplane$4;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane$4;-><init>(Lcom/tamsiree/rxui/view/RxSeatAirplane;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 1219
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result p1

    if-nez p1, :cond_1

    .line 1220
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    .line 1224
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    return-object p1
.end method


# virtual methods
.method public getBitmapArrow()Landroid/graphics/Bitmap;
    .locals 17

    move-object/from16 v0, p0

    .line 1078
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapArrow:Landroid/graphics/Bitmap;

    if-nez v1, :cond_0

    .line 1079
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapArrow:Landroid/graphics/Bitmap;

    .line 1080
    new-instance v1, Landroid/graphics/Canvas;

    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapArrow:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1083
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1085
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    const v6, 0x3f99999a    # 1.2f

    mul-float/2addr v4, v6

    add-float/2addr v3, v4

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1086
    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    div-float/2addr v7, v5

    add-float/2addr v4, v7

    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    const/high16 v8, 0x40c00000    # 6.0f

    div-float/2addr v7, v8

    div-float/2addr v7, v5

    add-float/2addr v4, v7

    .line 1085
    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1089
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1090
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v4, v5

    const v7, 0x3fa66666    # 1.3f

    mul-float/2addr v4, v7

    add-float/2addr v3, v4

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1091
    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    div-float/2addr v9, v5

    add-float/2addr v4, v9

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    const/high16 v10, 0x40a00000    # 5.0f

    div-float/2addr v9, v10

    add-float/2addr v4, v9

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    iget-object v11, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1093
    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v11

    div-float/2addr v11, v5

    const v12, 0x3fb33333    # 1.4f

    mul-float/2addr v11, v12

    add-float/2addr v9, v11

    iget-object v11, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    iget-object v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1094
    invoke-virtual {v13}, Landroid/graphics/RectF;->height()F

    move-result v13

    div-float/2addr v13, v5

    add-float/2addr v11, v13

    iget-object v13, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v13}, Landroid/graphics/RectF;->height()F

    move-result v13

    div-float/2addr v13, v8

    div-float/2addr v13, v5

    add-float/2addr v11, v13

    .line 1089
    invoke-virtual {v2, v3, v4, v9, v11}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1096
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 1097
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1098
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1099
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v4, v5

    mul-float/2addr v4, v6

    sub-float/2addr v3, v4

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1100
    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v5

    add-float/2addr v4, v6

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v8

    div-float/2addr v6, v5

    add-float/2addr v4, v6

    .line 1099
    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1101
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1102
    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v4, v5

    mul-float/2addr v4, v7

    sub-float/2addr v3, v4

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1103
    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v5

    add-float/2addr v4, v6

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v10

    add-float/2addr v4, v6

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1105
    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    div-float/2addr v7, v5

    mul-float/2addr v7, v12

    sub-float/2addr v6, v7

    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1106
    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    div-float/2addr v9, v5

    add-float/2addr v7, v9

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    div-float/2addr v9, v8

    div-float/2addr v9, v5

    add-float/2addr v7, v9

    .line 1101
    invoke-virtual {v2, v3, v4, v6, v7}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1108
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 1109
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1112
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1115
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    .line 1116
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    const v6, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v6

    add-float/2addr v3, v4

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v4, v7

    add-float/2addr v3, v4

    .line 1117
    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v9

    div-float/2addr v9, v5

    const/high16 v10, 0x3fc00000    # 1.5f

    mul-float/2addr v9, v10

    add-float/2addr v4, v9

    .line 1118
    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->top:F

    iget-object v11, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    div-float/2addr v11, v5

    add-float/2addr v9, v11

    iget-object v11, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    div-float/2addr v11, v8

    div-float/2addr v11, v5

    add-float/2addr v9, v11

    .line 1119
    iget-object v11, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    add-float/2addr v2, v4

    div-float/2addr v2, v5

    add-float/2addr v3, v9

    div-float/2addr v3, v5

    invoke-virtual {v11, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1122
    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1123
    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v9

    div-float/2addr v9, v5

    const v11, 0x3dcccccd    # 0.1f

    mul-float/2addr v9, v11

    add-float/2addr v9, v2

    iget-object v12, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1124
    invoke-virtual {v12}, Landroid/graphics/RectF;->height()F

    move-result v12

    const/high16 v13, 0x42700000    # 60.0f

    div-float/2addr v12, v13

    const/high16 v14, 0x40e00000    # 7.0f

    mul-float/2addr v12, v14

    add-float/2addr v12, v3

    iget-object v15, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1125
    invoke-virtual {v15}, Landroid/graphics/RectF;->width()F

    move-result v15

    div-float/2addr v15, v5

    const v16, 0x3e4ccccd    # 0.2f

    mul-float v15, v15, v16

    add-float/2addr v2, v15

    .line 1122
    invoke-virtual {v4, v9, v12, v2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1128
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1131
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 1134
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v3, v6

    add-float/2addr v2, v3

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    mul-float/2addr v3, v7

    add-float/2addr v2, v3

    .line 1135
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    div-float/2addr v4, v5

    mul-float/2addr v4, v10

    sub-float/2addr v3, v4

    .line 1136
    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v5

    add-float/2addr v4, v6

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v8

    div-float/2addr v6, v5

    add-float/2addr v4, v6

    .line 1137
    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    const/4 v7, 0x0

    add-float/2addr v3, v7

    div-float/2addr v3, v5

    add-float/2addr v2, v4

    div-float/2addr v2, v5

    invoke-virtual {v6, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 1140
    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1141
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v6, v5

    mul-float/2addr v6, v11

    sub-float v6, v3, v6

    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1142
    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    div-float/2addr v7, v13

    mul-float/2addr v7, v14

    add-float/2addr v7, v2

    iget-object v8, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1143
    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v8

    div-float/2addr v8, v5

    mul-float v8, v8, v16

    sub-float/2addr v3, v8

    .line 1140
    invoke-virtual {v4, v6, v7, v3, v2}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 1146
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1147
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    const/16 v3, 0x96

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1148
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathArrow:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1153
    :cond_0
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapArrow:Landroid/graphics/Bitmap;

    return-object v1
.end method

.method public getBitmapFuselage(F)Landroid/graphics/Bitmap;
    .locals 21

    move-object/from16 v0, p0

    .line 987
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v1

    .line 988
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v2

    .line 991
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapFuselage:Landroid/graphics/Bitmap;

    if-nez v3, :cond_0

    .line 992
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapFuselage:Landroid/graphics/Bitmap;

    .line 993
    new-instance v2, Landroid/graphics/Canvas;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapFuselage:Landroid/graphics/Bitmap;

    invoke-direct {v2, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 994
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    int-to-float v1, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float v5, v1, v4

    div-float v6, p1, v4

    sub-float v7, v5, v6

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    sub-float v8, v7, v8

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->top:F

    add-float/2addr v9, v6

    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 996
    iget-object v10, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    const/high16 v3, 0x40800000    # 4.0f

    div-float v3, p1, v3

    sub-float v14, v5, v3

    iget-object v8, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    const v9, 0x3f99999a    # 1.2f

    mul-float v9, v9, p1

    sub-float v12, v8, v9

    add-float v13, v5, v3

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v3, v9

    add-float/2addr v5, v6

    .line 1002
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    add-float v15, v5, v8

    iget-object v8, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    add-float v16, v8, v6

    move v11, v14

    move v14, v3

    .line 996
    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v14, v11

    move v12, v13

    .line 1007
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v8, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {v9, v10}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    add-float/2addr v8, v9

    iput v8, v3, Landroid/graphics/RectF;->top:F

    .line 1008
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v8, v5

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->top:F

    iget-object v10, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1009
    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v10

    const/high16 v18, 0x40400000    # 3.0f

    div-float v10, v10, v18

    add-float/2addr v9, v10

    .line 1008
    invoke-virtual {v3, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1011
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    iget-object v8, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1012
    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    const v10, 0x3f0ccccd    # 0.55f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    .line 1011
    invoke-virtual {v3, v1, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1014
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    iget-object v8, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1015
    invoke-virtual {v9}, Landroid/graphics/RectF;->height()F

    move-result v9

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    iget-object v9, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->width()F

    move-result v9

    const v19, 0x3f4ccccd    # 0.8f

    mul-float v9, v9, v19

    add-float/2addr v8, v9

    .line 1014
    invoke-virtual {v3, v1, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1017
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget-object v8, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v8

    div-float/2addr v8, v4

    const/high16 v9, 0x3fc00000    # 1.5f

    mul-float/2addr v8, v9

    add-float/2addr v3, v8

    iget-object v8, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    iget-object v11, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1018
    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    div-float/2addr v11, v4

    add-float/2addr v8, v11

    iget-object v11, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    const/high16 v20, 0x40c00000    # 6.0f

    div-float v11, v11, v20

    div-float/2addr v11, v4

    add-float/2addr v8, v11

    .line 1017
    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1020
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v3, v5

    iget-object v8, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    iget-object v11, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1021
    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    div-float/2addr v11, v4

    add-float/2addr v8, v11

    iget-object v11, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    div-float v11, v11, v20

    div-float/2addr v11, v4

    add-float/2addr v8, v11

    .line 1020
    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1023
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v5, v3

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v6

    invoke-virtual {v1, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1027
    iget-object v11, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    const/high16 v3, 0x40200000    # 2.5f

    mul-float v3, v3, p1

    add-float v13, v1, v3

    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    add-float v15, v1, v3

    .line 1033
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    sub-float v16, v7, v1

    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    sub-float v17, v1, v6

    .line 1027
    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 1037
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    sub-float v3, v7, v3

    iget-object v5, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1038
    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v4

    add-float/2addr v5, v6

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float v6, v6, v20

    div-float/2addr v6, v4

    add-float/2addr v5, v6

    .line 1037
    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1039
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v5, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    div-float/2addr v5, v4

    mul-float/2addr v5, v9

    sub-float/2addr v3, v5

    iget-object v5, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1040
    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float/2addr v6, v4

    add-float/2addr v5, v6

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    div-float v6, v6, v20

    div-float/2addr v6, v4

    add-float/2addr v5, v6

    .line 1039
    invoke-virtual {v1, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1041
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v5, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1042
    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    mul-float/2addr v5, v10

    add-float/2addr v3, v5

    iget-object v5, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    mul-float v5, v5, v19

    add-float/2addr v3, v5

    const/4 v5, 0x0

    .line 1041
    invoke-virtual {v1, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1044
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1045
    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float/2addr v6, v10

    add-float/2addr v3, v6

    .line 1044
    invoke-virtual {v1, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1047
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v7, v3

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    .line 1048
    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    div-float v4, v4, v18

    add-float/2addr v3, v4

    .line 1047
    invoke-virtual {v1, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 1049
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 1050
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1051
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    const/16 v3, 0x96

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1052
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->pathFuselage:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 1055
    :cond_0
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mBitmapFuselage:Landroid/graphics/Bitmap;

    return-object v1
.end method

.method public getFontHeight(Landroid/graphics/Paint;Ljava/lang/String;)F
    .locals 3

    .line 1234
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    const/4 v1, 0x0

    .line 1235
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, p2, v1, v2, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1236
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    return p1
.end method

.method public getFontlength(Landroid/graphics/Paint;Ljava/lang/String;)F
    .locals 3

    .line 1228
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    const/4 v1, 0x0

    .line 1229
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, p2, v1, v2, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 1230
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    return p1
.end method

.method public goCabinPosition(Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;)V
    .locals 2

    .line 94
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_3

    .line 95
    sget-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;->Top:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    if-ne p1, v0, :cond_0

    .line 96
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    goto :goto_0

    .line 97
    :cond_0
    sget-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;->Last:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    const/high16 v1, 0x40200000    # 2.5f

    if-ne p1, v0, :cond_1

    .line 98
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    mul-float/2addr v0, v1

    sub-float/2addr p1, v0

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    goto :goto_0

    .line 99
    :cond_1
    sget-object v0, Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;->Middle:Lcom/tamsiree/rxui/view/RxSeatAirplane$CabinPosition;

    if-ne p1, v0, :cond_2

    .line 100
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    mul-float/2addr v0, v1

    sub-float/2addr p1, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p1, v0

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    .line 102
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->invalidate()V

    :cond_3
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 1337
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 1338
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->stopAnim()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 331
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 333
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 335
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleValue:F

    .line 339
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    .line 341
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleValue:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v3, v1, v2

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    mul-float/2addr v1, v2

    add-float/2addr v1, v4

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 342
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v1

    mul-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleValue:F

    mul-float/2addr v1, v3

    mul-float/2addr v3, v2

    .line 343
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40400000    # 3.0f

    div-float/2addr v5, v6

    div-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x41000000    # 8.0f

    div-float/2addr v7, v8

    add-float/2addr v5, v7

    mul-float/2addr v3, v5

    const/high16 v5, -0x40800000    # -1.0f

    mul-float/2addr v3, v5

    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v3, v7

    .line 342
    invoke-virtual {v0, v1, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 344
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v8

    .line 345
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v6

    div-float/2addr v7, v6

    iput v7, v3, Landroid/graphics/RectF;->top:F

    .line 346
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v2

    div-float v9, v1, v2

    sub-float/2addr v7, v9

    iput v7, v3, Landroid/graphics/RectF;->left:F

    .line 347
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v2

    add-float/2addr v7, v9

    iput v7, v3, Landroid/graphics/RectF;->right:F

    .line 348
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v6

    div-float/2addr v7, v6

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v9, v6

    mul-float/2addr v9, v2

    add-float/2addr v7, v9

    iput v7, v3, Landroid/graphics/RectF;->bottom:F

    .line 349
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getBitmapFuselage(F)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 350
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getBitmapArrow()Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 351
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getBitmapTail()Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 352
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getBitmapCabin()Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 353
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v8

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleValue:F

    mul-float/2addr v1, v2

    add-float/2addr v1, v4

    mul-float/2addr v0, v1

    .line 354
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v6

    div-float/2addr v3, v6

    iput v3, v1, Landroid/graphics/RectF;->top:F

    .line 355
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    div-float/2addr v0, v2

    sub-float/2addr v3, v0

    iput v3, v1, Landroid/graphics/RectF;->left:F

    .line 356
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    add-float/2addr v3, v0

    iput v3, v1, Landroid/graphics/RectF;->right:F

    .line 357
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->rectFCabin:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v6

    div-float/2addr v1, v6

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v6

    mul-float/2addr v3, v2

    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleValue:F

    mul-float/2addr v7, v2

    add-float/2addr v7, v4

    mul-float/2addr v3, v7

    add-float/2addr v1, v3

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 358
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleValue:F

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->scaleMaxValue:F

    sub-float/2addr v1, v2

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, v2

    sub-float/2addr v4, v1

    mul-float/2addr v0, v4

    .line 360
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v6

    div-float/2addr v1, v6

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v8

    add-float/2addr v1, v2

    mul-float/2addr v0, v1

    mul-float/2addr v0, v5

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->moveY:F

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    .line 358
    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    .line 361
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->drawSeatFirst(Landroid/graphics/Canvas;)V

    .line 362
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->drawSeatTourist(Landroid/graphics/Canvas;)V

    .line 363
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->drawSeatLast(Landroid/graphics/Canvas;)V

    .line 364
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->drawSeatMap(Landroid/graphics/Canvas;)V

    .line 365
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 154
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 155
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 156
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 157
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v1

    .line 158
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v2, -0x80000000

    if-ne v0, v2, :cond_0

    if-ne v1, v2, :cond_0

    .line 161
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x43160000    # 150.0f

    invoke-static {p1, p2}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getContext()Landroid/content/Context;

    move-result-object p2

    const/high16 v0, 0x43480000    # 200.0f

    invoke-static {p2, v0}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setMeasuredDimension(II)V

    return-void

    :cond_0
    const/high16 v3, 0x3f400000    # 0.75f

    if-ne v0, v2, :cond_1

    int-to-float p1, p2

    mul-float/2addr p1, v3

    float-to-int p1, p1

    .line 163
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setMeasuredDimension(II)V

    return-void

    :cond_1
    if-ne v1, v2, :cond_2

    int-to-float p2, p1

    div-float/2addr p2, v3

    float-to-int p2, p2

    .line 165
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->setMeasuredDimension(II)V

    :cond_2
    return-void
.end method

.method public setEmptySelecting()V
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelecting:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 108
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelectingRectF:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 109
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->invalidate()V

    return-void
.end method

.method public setMaxSelectStates(I)V
    .locals 0

    .line 113
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->maxSelectStates:I

    return-void
.end method

.method public setSeatSelected(II)V
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mSeatSelected:Ljava/util/HashMap;

    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->getSeatKeyName(II)Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;->Selected:Lcom/tamsiree/rxui/view/RxSeatAirplane$SeatState;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public startAnim(Z)V
    .locals 6

    .line 1157
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->stopAnim()V

    const/high16 v2, 0x3f800000    # 1.0f

    const-wide/16 v3, 0x118

    const/4 v1, 0x0

    move-object v0, p0

    move v5, p1

    .line 1158
    invoke-direct/range {v0 .. v5}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->startViewAnim(FFJZ)Landroid/animation/ValueAnimator;

    return-void
.end method

.method public stopAnim()V
    .locals 2

    .line 1165
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 1166
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->clearAnimation()V

    .line 1167
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 1168
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 1169
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    const/4 v0, 0x0

    .line 1170
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane;->mAnimatedValue:F

    .line 1171
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane;->postInvalidate()V

    :cond_0
    return-void
.end method
