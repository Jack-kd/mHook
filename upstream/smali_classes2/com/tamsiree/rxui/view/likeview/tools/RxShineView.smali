.class public Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;
.super Landroid/view/View;
.source "RxShineView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;
    }
.end annotation


# static fields
.field private static FRAME_REFRESH_DELAY:J = 0x19L

.field private static final TAG:Ljava/lang/String; = "ShineView"

.field static colorRandom:[I


# instance fields
.field allowRandomColor:Z

.field animDuration:J

.field bigShineColor:I

.field btnHeight:I

.field btnWidth:I

.field centerAnimX:I

.field centerAnimY:I

.field clickAnimDuration:J

.field clickAnimator:Landroid/animation/ValueAnimator;

.field clickValue:F

.field colorCount:I

.field private distanceOffset:F

.field enableFlashing:Z

.field isRun:Z

.field mRxShineAnimator:Lcom/tamsiree/rxui/animation/RxShineAnimator;

.field mRxShineButton:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

.field private paint:Landroid/graphics/Paint;

.field private paint2:Landroid/graphics/Paint;

.field private paintSmall:Landroid/graphics/Paint;

.field random:Ljava/util/Random;

.field rectF:Landroid/graphics/RectF;

.field rectFSmall:Landroid/graphics/RectF;

.field shineCount:I

.field shineDistanceMultiple:F

.field shineSize:I

.field smallOffsetAngle:F

.field smallShineColor:I

.field thirdLength:D

.field turnAngle:F

.field value:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xa

    .line 26
    new-array v0, v0, [I

    sput-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 63
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0xa

    .line 32
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorCount:I

    .line 40
    sget-object p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const/4 v0, 0x0

    aget v1, p1, v0

    iput v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->smallShineColor:I

    const/4 v1, 0x1

    .line 41
    aget p1, p1, v1

    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->bigShineColor:I

    .line 42
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineSize:I

    .line 43
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->allowRandomColor:Z

    .line 44
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->enableFlashing:Z

    .line 45
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectF:Landroid/graphics/RectF;

    .line 46
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectFSmall:Landroid/graphics/RectF;

    .line 47
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->random:Ljava/util/Random;

    const/4 p1, 0x0

    .line 54
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickValue:F

    .line 55
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->isRun:Z

    const p1, 0x3e4ccccd    # 0.2f

    .line 59
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->distanceOffset:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 154
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0xa

    .line 32
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorCount:I

    .line 40
    sget-object p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const/4 p2, 0x0

    aget v0, p1, p2

    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->smallShineColor:I

    const/4 v0, 0x1

    .line 41
    aget p1, p1, v0

    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->bigShineColor:I

    .line 42
    iput p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineSize:I

    .line 43
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->allowRandomColor:Z

    .line 44
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->enableFlashing:Z

    .line 45
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectF:Landroid/graphics/RectF;

    .line 46
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectFSmall:Landroid/graphics/RectF;

    .line 47
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->random:Ljava/util/Random;

    const/4 p1, 0x0

    .line 54
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickValue:F

    .line 55
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->isRun:Z

    const p1, 0x3e4ccccd    # 0.2f

    .line 59
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->distanceOffset:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 158
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p1, 0xa

    .line 32
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorCount:I

    .line 40
    sget-object p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const/4 p2, 0x0

    aget p3, p1, p2

    iput p3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->smallShineColor:I

    const/4 p3, 0x1

    .line 41
    aget p1, p1, p3

    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->bigShineColor:I

    .line 42
    iput p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineSize:I

    .line 43
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->allowRandomColor:Z

    .line 44
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->enableFlashing:Z

    .line 45
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectF:Landroid/graphics/RectF;

    .line 46
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectFSmall:Landroid/graphics/RectF;

    .line 47
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->random:Ljava/util/Random;

    const/4 p1, 0x0

    .line 54
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickValue:F

    .line 55
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->isRun:Z

    const p1, 0x3e4ccccd    # 0.2f

    .line 59
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->distanceOffset:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/likeview/RxShineButton;Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;)V
    .locals 6

    .line 67
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0xa

    .line 32
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorCount:I

    .line 40
    sget-object p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const/4 v0, 0x0

    aget v1, p1, v0

    iput v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->smallShineColor:I

    const/4 v1, 0x1

    .line 41
    aget p1, p1, v1

    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->bigShineColor:I

    .line 42
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineSize:I

    .line 43
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->allowRandomColor:Z

    .line 44
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->enableFlashing:Z

    .line 45
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectF:Landroid/graphics/RectF;

    .line 46
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectFSmall:Landroid/graphics/RectF;

    .line 47
    new-instance p1, Ljava/util/Random;

    invoke-direct {p1}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->random:Ljava/util/Random;

    const/4 p1, 0x0

    .line 54
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickValue:F

    .line 55
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->isRun:Z

    const p1, 0x3e4ccccd    # 0.2f

    .line 59
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->distanceOffset:F

    .line 70
    invoke-direct {p0, p3, p2}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->initShineParams(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V

    .line 73
    new-instance v0, Lcom/tamsiree/rxui/animation/RxShineAnimator;

    iget-wide v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->animDuration:J

    iget v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    iget-wide v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickAnimDuration:J

    invoke-direct/range {v0 .. v5}, Lcom/tamsiree/rxui/animation/RxShineAnimator;-><init>(JFJ)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->mRxShineAnimator:Lcom/tamsiree/rxui/animation/RxShineAnimator;

    .line 74
    sget-wide v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->FRAME_REFRESH_DELAY:J

    invoke-static {v0, v1}, Landroid/animation/ValueAnimator;->setFrameDelay(J)V

    .line 75
    iput-object p2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->mRxShineButton:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    .line 78
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint:Landroid/graphics/Paint;

    .line 79
    iget p3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->bigShineColor:I

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 80
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint:Landroid/graphics/Paint;

    const/high16 p3, 0x41a00000    # 20.0f

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 81
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 82
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 84
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint2:Landroid/graphics/Paint;

    const/4 v0, -0x1

    .line 85
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 86
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint2:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 87
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint2:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 89
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paintSmall:Landroid/graphics/Paint;

    .line 90
    iget p3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->smallShineColor:I

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 91
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paintSmall:Landroid/graphics/Paint;

    const/high16 p3, 0x41200000    # 10.0f

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 92
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paintSmall:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 93
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paintSmall:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const/4 p1, 0x2

    .line 95
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickAnimator:Landroid/animation/ValueAnimator;

    .line 96
    sget-wide v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->FRAME_REFRESH_DELAY:J

    invoke-static {v0, v1}, Landroid/animation/ValueAnimator;->setFrameDelay(J)V

    .line 97
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickAnimator:Landroid/animation/ValueAnimator;

    iget-wide v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickAnimDuration:J

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 98
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickAnimator:Landroid/animation/ValueAnimator;

    new-instance p3, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEasingInterpolator;

    sget-object v0, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;->QUART_OUT:Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;

    invoke-direct {p3, v0}, Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEasingInterpolator;-><init>(Lcom/tamsiree/rxui/view/likeview/tools/ei/RxEase;)V

    invoke-virtual {p1, p3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 99
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickAnimator:Landroid/animation/ValueAnimator;

    new-instance p3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$1;

    invoke-direct {p3, p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$1;-><init>(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)V

    invoke-virtual {p1, p3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 106
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickAnimator:Landroid/animation/ValueAnimator;

    new-instance p3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$2;

    invoke-direct {p3, p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$2;-><init>(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)V

    invoke-virtual {p1, p3}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 128
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->mRxShineAnimator:Lcom/tamsiree/rxui/animation/RxShineAnimator;

    new-instance p3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$3;

    invoke-direct {p3, p0, p2}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$3;-><init>(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V

    invoke-virtual {p1, p3}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f8ccccd    # 1.1f
    .end array-data
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)Landroid/graphics/Paint;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)Landroid/graphics/Paint;
    .locals 0

    .line 24
    iget-object p0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paintSmall:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)F
    .locals 0

    .line 24
    iget p0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->distanceOffset:F

    return p0
.end method

.method private getConfigPaint(Landroid/graphics/Paint;)Landroid/graphics/Paint;
    .locals 3

    .line 225
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->enableFlashing:Z

    if-eqz v0, :cond_0

    .line 226
    sget-object v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->random:Ljava/util/Random;

    iget v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorCount:I

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    aget v0, v0, v1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    :cond_0
    return-object p1
.end method

.method private getThirdLength(II)D
    .locals 0

    mul-int/2addr p1, p1

    mul-int/2addr p2, p2

    add-int/2addr p1, p2

    int-to-double p1, p1

    .line 233
    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    return-wide p1
.end method

.method private initShineParams(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V
    .locals 2

    .line 237
    iget v0, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineCount:I

    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineCount:I

    .line 238
    iget v0, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineTurnAngle:F

    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->turnAngle:F

    .line 239
    iget v0, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->smallShineOffsetAngle:F

    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->smallOffsetAngle:F

    .line 240
    iget-boolean v0, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->enableFlashing:Z

    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->enableFlashing:Z

    .line 241
    iget-boolean v0, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->allowRandomColor:Z

    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->allowRandomColor:Z

    .line 242
    iget v0, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineDistanceMultiple:F

    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    .line 243
    iget-wide v0, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->animDuration:J

    iput-wide v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->animDuration:J

    .line 244
    iget-wide v0, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->clickAnimDuration:J

    iput-wide v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickAnimDuration:J

    .line 245
    iget v0, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->smallShineColor:I

    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->smallShineColor:I

    .line 246
    iget v0, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->bigShineColor:I

    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->bigShineColor:I

    .line 247
    iget p1, p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineSize:I

    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineSize:I

    .line 248
    iget p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->smallShineColor:I

    if-nez p1, :cond_0

    .line 249
    sget-object p1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    const/4 v0, 0x6

    aget p1, p1, v0

    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->smallShineColor:I

    .line 252
    :cond_0
    iget p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->bigShineColor:I

    if-nez p1, :cond_1

    .line 253
    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->getColor()I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->bigShineColor:I

    :cond_1
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 195
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const/4 v6, 0x0

    move v7, v6

    .line 196
    :goto_0
    iget v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineCount:I

    const/high16 v8, 0x43b40000    # 360.0f

    const/high16 v9, 0x3f800000    # 1.0f

    if-ge v7, v0, :cond_2

    .line 197
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->allowRandomColor:Z

    if-eqz v0, :cond_1

    .line 198
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    iget v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorCount:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v2, v7

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    iget v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorCount:I

    if-lt v2, v3, :cond_0

    add-int/lit8 v3, v3, -0x1

    goto :goto_1

    :cond_0
    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    :goto_1
    aget v1, v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 200
    :cond_1
    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectF:Landroid/graphics/RectF;

    iget v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineCount:I

    int-to-float v0, v0

    div-float/2addr v8, v0

    int-to-float v0, v7

    mul-float/2addr v8, v0

    add-float/2addr v8, v9

    iget v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    sub-float/2addr v0, v9

    iget v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->turnAngle:F

    mul-float/2addr v0, v2

    add-float v2, v8, v0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->getConfigPaint(Landroid/graphics/Paint;)Landroid/graphics/Paint;

    move-result-object v5

    const v3, 0x3dcccccd    # 0.1f

    const/4 v4, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 203
    :cond_2
    :goto_2
    iget v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineCount:I

    if-ge v6, v0, :cond_5

    .line 204
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->allowRandomColor:Z

    if-eqz v0, :cond_4

    .line 205
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint:Landroid/graphics/Paint;

    sget-object v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorRandom:[I

    iget v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorCount:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    iget v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->colorCount:I

    if-lt v2, v3, :cond_3

    add-int/lit8 v3, v3, -0x1

    goto :goto_3

    :cond_3
    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    :goto_3
    aget v1, v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 207
    :cond_4
    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->rectFSmall:Landroid/graphics/RectF;

    iget v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineCount:I

    int-to-float v0, v0

    div-float v0, v8, v0

    int-to-float v2, v6

    mul-float/2addr v0, v2

    add-float/2addr v0, v9

    iget v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->smallOffsetAngle:F

    sub-float/2addr v0, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->value:F

    sub-float/2addr v2, v9

    iget v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->turnAngle:F

    mul-float/2addr v2, v3

    add-float/2addr v2, v0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paintSmall:Landroid/graphics/Paint;

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->getConfigPaint(Landroid/graphics/Paint;)Landroid/graphics/Paint;

    move-result-object v5

    const v3, 0x3dcccccd    # 0.1f

    const/4 v4, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 210
    :cond_5
    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnWidth:I

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickValue:F

    mul-float/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    iget v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->distanceOffset:F

    sub-float/2addr v3, v4

    mul-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 211
    iget v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickValue:F

    const/4 v2, 0x0

    cmpl-float v3, v1, v2

    if-eqz v3, :cond_6

    .line 212
    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint2:Landroid/graphics/Paint;

    iget v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnWidth:I

    int-to-float v3, v3

    mul-float/2addr v3, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->shineDistanceMultiple:F

    iget v4, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->distanceOffset:F

    sub-float/2addr v1, v4

    mul-float/2addr v3, v1

    const/high16 v1, 0x41000000    # 8.0f

    sub-float/2addr v3, v1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    goto :goto_4

    .line 214
    :cond_6
    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint2:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 216
    :goto_4
    iget v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimX:I

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimY:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    .line 217
    iget v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimX:I

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimY:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->paint2:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    .line 218
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->mRxShineAnimator:Lcom/tamsiree/rxui/animation/RxShineAnimator;

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->isRun:Z

    if-nez v0, :cond_7

    const/4 v0, 0x1

    .line 219
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->isRun:Z

    .line 220
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->mRxShineButton:Lcom/tamsiree/rxui/view/likeview/RxShineButton;

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->showAnimation(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V

    :cond_7
    return-void
.end method

.method public showAnimation(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V
    .locals 3

    .line 163
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnWidth:I

    .line 164
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnHeight:I

    .line 165
    iget v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnWidth:I

    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->getThirdLength(II)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->thirdLength:D

    const/4 v0, 0x2

    .line 166
    new-array v1, v0, [I

    .line 167
    invoke-virtual {p1, v1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->getLocationInWindow([I)V

    const/4 v2, 0x0

    .line 168
    aget v1, v1, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnWidth:I

    div-int/2addr v2, v0

    add-int/2addr v1, v2

    iput v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimX:I

    .line 169
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->getMeasuredHeight()I

    move-result v1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->getBottomHeight()I

    move-result p1

    sub-int/2addr v1, p1

    iget p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->btnHeight:I

    div-int/2addr p1, v0

    add-int/2addr v1, p1

    iput v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimY:I

    .line 170
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->mRxShineAnimator:Lcom/tamsiree/rxui/animation/RxShineAnimator;

    new-instance v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$4;-><init>(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;)V

    invoke-virtual {p1, v0}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 189
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->mRxShineAnimator:Lcom/tamsiree/rxui/animation/RxShineAnimator;

    iget v0, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimX:I

    iget v1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->centerAnimY:I

    invoke-virtual {p1, p0, v0, v1}, Lcom/tamsiree/rxui/animation/RxShineAnimator;->startAnim(Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;II)V

    .line 190
    iget-object p1, p0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;->clickAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method
