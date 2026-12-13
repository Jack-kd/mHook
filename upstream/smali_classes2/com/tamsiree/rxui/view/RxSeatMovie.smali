.class public Lcom/tamsiree/rxui/view/RxSeatMovie;
.super Landroid/view/View;
.source "RxSeatMovie.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;,
        Lcom/tamsiree/rxui/view/RxSeatMovie$ZoomAnimation;,
        Lcom/tamsiree/rxui/view/RxSeatMovie$MoveEvaluator;,
        Lcom/tamsiree/rxui/view/RxSeatMovie$MoveAnimation;
    }
.end annotation


# static fields
.field private static final SEAT_TYPE_AVAILABLE:I = 0x3

.field private static final SEAT_TYPE_NOT_AVAILABLE:I = 0x4

.field private static final SEAT_TYPE_SELECTED:I = 0x2

.field private static final SEAT_TYPE_SOLD:I = 0x1


# instance fields
.field bacColor:I

.field borderHeight:I

.field checkedSeatBitmap:Landroid/graphics/Bitmap;

.field column:I

.field private final deBug:Z

.field private defaultImgH:F

.field private defaultImgW:F

.field defaultScreenWidth:I

.field private downX:I

.field private downY:I

.field firstScale:Z

.field gestureDetector:Landroid/view/GestureDetector;

.field handler:Landroid/os/Handler;

.field headBitmap:Landroid/graphics/Bitmap;

.field headHeight:F

.field headPaint:Landroid/graphics/Paint;

.field private hideOverviewRunnable:Ljava/lang/Runnable;

.field isDrawOverview:Z

.field isDrawOverviewBitmap:Z

.field isFirstDraw:Z

.field isNeedDrawSeatBitmap:Z

.field isOnClick:Z

.field isScaling:Z

.field lastX:I

.field lastY:I

.field lineNumberPaint:Landroid/graphics/Paint;

.field lineNumberPaintFontMetrics:Landroid/graphics/Paint$FontMetrics;

.field lineNumberTxtHeight:F

.field lineNumbers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field m:[F

.field matrix:Landroid/graphics/Matrix;

.field maxSelected:I

.field numberWidth:I

.field overviewBitmap:Landroid/graphics/Bitmap;

.field overviewChecked:I

.field overviewPaint:Landroid/graphics/Paint;

.field overviewScale:F

.field overviewSold:I

.field overviewSpacing:F

.field overviewVerSpacing:F

.field paint:Landroid/graphics/Paint;

.field pathPaint:Landroid/graphics/Paint;

.field private pointer:Z

.field rectF:Landroid/graphics/RectF;

.field rectH:F

.field rectHeight:F

.field rectW:F

.field rectWidth:F

.field redBorderPaint:Landroid/graphics/Paint;

.field row:I

.field scaleGestureDetector:Landroid/view/ScaleGestureDetector;

.field scaleX:F

.field scaleY:F

.field screenHeight:F

.field private screenName:Ljava/lang/String;

.field screenWidthScale:F

.field seatAvailableResID:I

.field seatBitmap:Landroid/graphics/Bitmap;

.field seatBitmapHeight:I

.field seatBitmapWidth:I

.field seatCheckedResID:I

.field private seatChecker:Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

.field private seatHeight:I

.field seatSoldBitmap:Landroid/graphics/Bitmap;

.field seatSoldResID:I

.field private seatWidth:I

.field selects:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field spacing:I

.field tempMatrix:Landroid/graphics/Matrix;

.field txtColor:I

.field verSpacing:I

.field xScale1:F

.field yScale1:F

.field private zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 288
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->deBug:Z

    .line 46
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->paint:Landroid/graphics/Paint;

    .line 47
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    .line 64
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumbers:Ljava/util/ArrayList;

    .line 67
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    const/4 v1, 0x1

    .line 127
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isNeedDrawSeatBitmap:Z

    const v2, 0x4099999a    # 4.8f

    .line 152
    iput v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewScale:F

    const/high16 v2, 0x3f000000    # 0.5f

    .line 162
    iput v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenWidthScale:F

    .line 178
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->firstScale:Z

    const v2, 0x7fffffff

    .line 183
    iput v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->maxSelected:I

    .line 190
    const-string v2, ""

    iput-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenName:Ljava/lang/String;

    .line 208
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isFirstDraw:Z

    .line 213
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverview:Z

    .line 218
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverviewBitmap:Z

    .line 263
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->borderHeight:I

    const/high16 v0, 0x42200000    # 40.0f

    .line 269
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultImgW:F

    const/high16 v0, 0x42080000    # 34.0f

    .line 274
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultImgH:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 358
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    .line 359
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    .line 522
    new-instance v0, Lcom/tamsiree/rxui/view/RxSeatMovie$2;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$2;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->hideOverviewRunnable:Ljava/lang/Runnable;

    .line 602
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    .line 729
    const-string v0, "#7e000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->bacColor:I

    .line 940
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->handler:Landroid/os/Handler;

    .line 942
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->selects:Ljava/util/ArrayList;

    const/16 v0, 0x9

    .line 964
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    .line 1085
    new-instance v0, Landroid/view/ScaleGestureDetector;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/tamsiree/rxui/view/RxSeatMovie$3;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$3;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    invoke-direct {v0, v1, v2}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    .line 1119
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/tamsiree/rxui/view/RxSeatMovie$4;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$4;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    invoke-direct {v0, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->gestureDetector:Landroid/view/GestureDetector;

    const/4 v0, 0x0

    .line 289
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 293
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->deBug:Z

    .line 46
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->paint:Landroid/graphics/Paint;

    .line 47
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    .line 64
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumbers:Ljava/util/ArrayList;

    .line 67
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    const/4 v1, 0x1

    .line 127
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isNeedDrawSeatBitmap:Z

    const v2, 0x4099999a    # 4.8f

    .line 152
    iput v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewScale:F

    const/high16 v2, 0x3f000000    # 0.5f

    .line 162
    iput v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenWidthScale:F

    .line 178
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->firstScale:Z

    const v2, 0x7fffffff

    .line 183
    iput v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->maxSelected:I

    .line 190
    const-string v2, ""

    iput-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenName:Ljava/lang/String;

    .line 208
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isFirstDraw:Z

    .line 213
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverview:Z

    .line 218
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverviewBitmap:Z

    .line 263
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->borderHeight:I

    const/high16 v0, 0x42200000    # 40.0f

    .line 269
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultImgW:F

    const/high16 v0, 0x42080000    # 34.0f

    .line 274
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultImgH:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 358
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    .line 359
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    .line 522
    new-instance v0, Lcom/tamsiree/rxui/view/RxSeatMovie$2;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$2;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->hideOverviewRunnable:Ljava/lang/Runnable;

    .line 602
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    .line 729
    const-string v0, "#7e000000"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->bacColor:I

    .line 940
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->handler:Landroid/os/Handler;

    .line 942
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->selects:Ljava/util/ArrayList;

    const/16 v0, 0x9

    .line 964
    new-array v0, v0, [F

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    .line 1085
    new-instance v0, Landroid/view/ScaleGestureDetector;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/tamsiree/rxui/view/RxSeatMovie$3;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$3;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    invoke-direct {v0, v1, v2}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    .line 1119
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/tamsiree/rxui/view/RxSeatMovie$4;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$4;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    invoke-direct {v0, v1, v2}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->gestureDetector:Landroid/view/GestureDetector;

    .line 295
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 299
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 44
    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->deBug:Z

    .line 46
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->paint:Landroid/graphics/Paint;

    .line 47
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumbers:Ljava/util/ArrayList;

    .line 67
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    const/4 v0, 0x1

    .line 127
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isNeedDrawSeatBitmap:Z

    const v1, 0x4099999a    # 4.8f

    .line 152
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewScale:F

    const/high16 v1, 0x3f000000    # 0.5f

    .line 162
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenWidthScale:F

    .line 178
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->firstScale:Z

    const v1, 0x7fffffff

    .line 183
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->maxSelected:I

    .line 190
    const-string v1, ""

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenName:Ljava/lang/String;

    .line 208
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isFirstDraw:Z

    .line 213
    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverview:Z

    .line 218
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverviewBitmap:Z

    .line 263
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->borderHeight:I

    const/high16 p3, 0x42200000    # 40.0f

    .line 269
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultImgW:F

    const/high16 p3, 0x42080000    # 34.0f

    .line 274
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultImgH:F

    const/high16 p3, 0x3f800000    # 1.0f

    .line 358
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    .line 359
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    .line 522
    new-instance p3, Lcom/tamsiree/rxui/view/RxSeatMovie$2;

    invoke-direct {p3, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$2;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->hideOverviewRunnable:Ljava/lang/Runnable;

    .line 602
    new-instance p3, Landroid/graphics/Matrix;

    invoke-direct {p3}, Landroid/graphics/Matrix;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    .line 729
    const-string p3, "#7e000000"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->bacColor:I

    .line 940
    new-instance p3, Landroid/os/Handler;

    invoke-direct {p3}, Landroid/os/Handler;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->handler:Landroid/os/Handler;

    .line 942
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->selects:Ljava/util/ArrayList;

    const/16 p3, 0x9

    .line 964
    new-array p3, p3, [F

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    .line 1085
    new-instance p3, Landroid/view/ScaleGestureDetector;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/tamsiree/rxui/view/RxSeatMovie$3;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$3;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    invoke-direct {p3, v0, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    .line 1119
    new-instance p3, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/tamsiree/rxui/view/RxSeatMovie$4;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$4;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    invoke-direct {p3, v0, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->gestureDetector:Landroid/view/GestureDetector;

    .line 300
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 1

    .line 305
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p3, 0x0

    .line 44
    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->deBug:Z

    .line 46
    new-instance p4, Landroid/graphics/Paint;

    invoke-direct {p4}, Landroid/graphics/Paint;-><init>()V

    iput-object p4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->paint:Landroid/graphics/Paint;

    .line 47
    new-instance p4, Landroid/graphics/Paint;

    invoke-direct {p4}, Landroid/graphics/Paint;-><init>()V

    iput-object p4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    .line 64
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    iput-object p4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumbers:Ljava/util/ArrayList;

    .line 67
    new-instance p4, Landroid/graphics/Matrix;

    invoke-direct {p4}, Landroid/graphics/Matrix;-><init>()V

    iput-object p4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    const/4 p4, 0x1

    .line 127
    iput-boolean p4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isNeedDrawSeatBitmap:Z

    const v0, 0x4099999a    # 4.8f

    .line 152
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewScale:F

    const/high16 v0, 0x3f000000    # 0.5f

    .line 162
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenWidthScale:F

    .line 178
    iput-boolean p4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->firstScale:Z

    const v0, 0x7fffffff

    .line 183
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->maxSelected:I

    .line 190
    const-string v0, ""

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenName:Ljava/lang/String;

    .line 208
    iput-boolean p4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isFirstDraw:Z

    .line 213
    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverview:Z

    .line 218
    iput-boolean p4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverviewBitmap:Z

    .line 263
    iput p4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->borderHeight:I

    const/high16 p3, 0x42200000    # 40.0f

    .line 269
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultImgW:F

    const/high16 p3, 0x42080000    # 34.0f

    .line 274
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultImgH:F

    const/high16 p3, 0x3f800000    # 1.0f

    .line 358
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    .line 359
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    .line 522
    new-instance p3, Lcom/tamsiree/rxui/view/RxSeatMovie$2;

    invoke-direct {p3, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$2;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->hideOverviewRunnable:Ljava/lang/Runnable;

    .line 602
    new-instance p3, Landroid/graphics/Matrix;

    invoke-direct {p3}, Landroid/graphics/Matrix;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    .line 729
    const-string p3, "#7e000000"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->bacColor:I

    .line 940
    new-instance p3, Landroid/os/Handler;

    invoke-direct {p3}, Landroid/os/Handler;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->handler:Landroid/os/Handler;

    .line 942
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->selects:Ljava/util/ArrayList;

    const/16 p3, 0x9

    .line 964
    new-array p3, p3, [F

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    .line 1085
    new-instance p3, Landroid/view/ScaleGestureDetector;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object p4

    new-instance v0, Lcom/tamsiree/rxui/view/RxSeatMovie$3;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$3;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    invoke-direct {p3, p4, v0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    .line 1119
    new-instance p3, Landroid/view/GestureDetector;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object p4

    new-instance v0, Lcom/tamsiree/rxui/view/RxSeatMovie$4;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$4;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    invoke-direct {p3, p4, v0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->gestureDetector:Landroid/view/GestureDetector;

    .line 306
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/RxSeatMovie;Landroid/graphics/Point;)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->move(Landroid/graphics/Point;)V

    return-void
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/RxSeatMovie;)F
    .locals 0

    .line 43
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->zoom:F

    return p0
.end method

.method static synthetic access$1000(Lcom/tamsiree/rxui/view/RxSeatMovie;II)I
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getID(II)I

    move-result p0

    return p0
.end method

.method static synthetic access$102(Lcom/tamsiree/rxui/view/RxSeatMovie;F)F
    .locals 0

    .line 43
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->zoom:F

    return p1
.end method

.method static synthetic access$1100(Lcom/tamsiree/rxui/view/RxSeatMovie;Ljava/lang/Integer;)I
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->isHave(Ljava/lang/Integer;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lcom/tamsiree/rxui/view/RxSeatMovie;I)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->remove(I)V

    return-void
.end method

.method static synthetic access$1300(Lcom/tamsiree/rxui/view/RxSeatMovie;II)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->addChooseSeat(II)V

    return-void
.end method

.method static synthetic access$1400(Lcom/tamsiree/rxui/view/RxSeatMovie;FF)V
    .locals 0

    .line 43
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->zoomAnimate(FF)V

    return-void
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/RxSeatMovie;F)V
    .locals 0

    .line 43
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->zoom(F)V

    return-void
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/RxSeatMovie;)F
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleY()F

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/tamsiree/rxui/view/RxSeatMovie;)I
    .locals 0

    .line 43
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatWidth:I

    return p0
.end method

.method static synthetic access$500(Lcom/tamsiree/rxui/view/RxSeatMovie;)F
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/tamsiree/rxui/view/RxSeatMovie;)F
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/tamsiree/rxui/view/RxSeatMovie;)I
    .locals 0

    .line 43
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatHeight:I

    return p0
.end method

.method static synthetic access$800(Lcom/tamsiree/rxui/view/RxSeatMovie;)F
    .locals 0

    .line 43
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result p0

    return p0
.end method

.method static synthetic access$900(Lcom/tamsiree/rxui/view/RxSeatMovie;)Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;
    .locals 0

    .line 43
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatChecker:Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    return-object p0
.end method

.method private addChooseSeat(II)V
    .locals 1

    .line 1176
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getID(II)I

    move-result p1

    const/4 p2, 0x0

    .line 1177
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->selects:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_1

    .line 1178
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->selects:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1180
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->selects:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-void

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 1185
    :cond_1
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->selects:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private autoScale()V
    .locals 4

    .line 933
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x400199999999999aL    # 2.2

    cmpl-double v0, v0, v2

    if-lez v0, :cond_0

    .line 934
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->zoomAnimate(FF)V

    return-void

    .line 935
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v0

    float-to-double v0, v0

    const-wide v2, 0x3fef5c28f5c28f5cL    # 0.98

    cmpg-double v0, v0, v2

    if-gez v0, :cond_1

    .line 936
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->zoomAnimate(FF)V

    :cond_1
    return-void
.end method

.method private autoScroll()V
    .locals 6

    .line 861
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmapWidth:I

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v1

    mul-float/2addr v0, v1

    .line 862
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmapHeight:I

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleY()F

    move-result v2

    mul-float/2addr v1, v2

    .line 867
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getWidth()I

    move-result v2

    int-to-float v2, v2

    cmpg-float v2, v0, v2

    const/4 v3, 0x0

    if-gez v2, :cond_2

    .line 868
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v0

    cmpg-float v0, v0, v3

    if-ltz v0, :cond_0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v0

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->numberWidth:I

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->spacing:I

    add-int/2addr v2, v4

    int-to-float v2, v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_3

    .line 871
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v0

    cmpg-float v0, v0, v3

    if-gez v0, :cond_1

    .line 872
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v0

    neg-float v0, v0

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->numberWidth:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->spacing:I

    goto :goto_0

    .line 874
    :cond_1
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->numberWidth:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->spacing:I

    add-int/2addr v0, v2

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v2

    sub-float/2addr v0, v2

    goto :goto_1

    .line 880
    :cond_2
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v2

    cmpg-float v2, v2, v3

    if-gez v2, :cond_4

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v2

    add-float/2addr v2, v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getWidth()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v2, v2, v4

    if-lez v2, :cond_4

    :cond_3
    move v0, v3

    goto :goto_1

    .line 884
    :cond_4
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v2

    add-float/2addr v2, v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getWidth()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v2, v2, v4

    if-gez v2, :cond_5

    .line 885
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v4

    add-float/2addr v4, v0

    sub-float v0, v2, v4

    goto :goto_1

    .line 888
    :cond_5
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v0

    neg-float v0, v0

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->numberWidth:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->spacing:I

    :goto_0
    int-to-float v2, v2

    add-float/2addr v0, v2

    .line 894
    :goto_1
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenHeight:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleY()F

    move-result v4

    mul-float/2addr v2, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->verSpacing:I

    int-to-float v4, v4

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleY()F

    move-result v5

    mul-float/2addr v4, v5

    add-float/2addr v2, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    add-float/2addr v2, v4

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->borderHeight:I

    int-to-float v5, v5

    add-float/2addr v2, v5

    add-float/2addr v4, v1

    .line 897
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getHeight()I

    move-result v5

    int-to-float v5, v5

    cmpg-float v4, v4, v5

    if-gez v4, :cond_7

    .line 899
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_6

    .line 900
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v1

    sub-float v3, v2, v1

    goto :goto_3

    .line 902
    :cond_6
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v1

    :goto_2
    sub-float/2addr v1, v2

    neg-float v3, v1

    goto :goto_3

    .line 907
    :cond_7
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v4

    cmpg-float v4, v4, v3

    if-gez v4, :cond_8

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v4

    add-float/2addr v4, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getHeight()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_8

    goto :goto_3

    .line 911
    :cond_8
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v3

    add-float/2addr v3, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getHeight()I

    move-result v4

    int-to-float v4, v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_9

    .line 912
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v3

    add-float/2addr v3, v1

    sub-float v3, v2, v3

    goto :goto_3

    .line 914
    :cond_9
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v1

    goto :goto_2

    .line 919
    :goto_3
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 920
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v2

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Point;->x:I

    .line 921
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v2

    float-to-int v2, v2

    iput v2, v1, Landroid/graphics/Point;->y:I

    .line 923
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2}, Landroid/graphics/Point;-><init>()V

    .line 924
    iget v4, v1, Landroid/graphics/Point;->x:I

    int-to-float v4, v4

    add-float/2addr v4, v0

    float-to-int v0, v4

    iput v0, v2, Landroid/graphics/Point;->x:I

    .line 925
    iget v0, v1, Landroid/graphics/Point;->y:I

    int-to-float v0, v0

    add-float/2addr v0, v3

    float-to-int v0, v0

    iput v0, v2, Landroid/graphics/Point;->y:I

    .line 927
    invoke-direct {p0, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->moveAnimate(Landroid/graphics/Point;Landroid/graphics/Point;)V

    return-void
.end method

.method private drawText(Landroid/graphics/Canvas;IIFF)V
    .locals 6

    .line 688
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v1, p2, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u6392"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 689
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v2, p3, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\u5ea7"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 691
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatChecker:Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 692
    invoke-interface {v2, p2, p3}, Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;->checkedSeatTxt(II)[Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 693
    array-length p3, p2

    if-lez p3, :cond_1

    .line 694
    array-length p3, p2

    const/4 v0, 0x2

    const/4 v1, 0x0

    if-lt p3, v0, :cond_0

    .line 695
    aget-object v0, p2, v1

    .line 696
    aget-object v1, p2, v3

    goto :goto_0

    .line 698
    :cond_0
    aget-object v0, p2, v1

    const/4 v1, 0x0

    .line 704
    :cond_1
    :goto_0
    new-instance p2, Landroid/text/TextPaint;

    invoke-direct {p2, v3}, Landroid/text/TextPaint;-><init>(I)V

    .line 705
    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->txtColor:I

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setColor(I)V

    .line 706
    sget-object p3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 707
    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatHeight:I

    int-to-float p3, p3

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v2

    mul-float/2addr p3, v2

    .line 708
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatWidth:I

    int-to-float v2, v2

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x40400000    # 3.0f

    div-float v3, p3, v3

    .line 709
    invoke-virtual {p2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, p3, v3

    .line 713
    invoke-virtual {p2, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    div-float/2addr v2, v3

    add-float/2addr p5, v2

    div-float/2addr v5, v3

    sub-float/2addr p5, v5

    if-nez v1, :cond_2

    add-float/2addr p3, p4

    .line 718
    invoke-direct {p0, p2, p4, p3}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getBaseLine(Landroid/graphics/Paint;FF)F

    move-result p3

    invoke-virtual {p1, v0, p5, p3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_2
    add-float p3, p4, v4

    .line 720
    invoke-direct {p0, p2, p4, p3}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getBaseLine(Landroid/graphics/Paint;FF)F

    move-result p4

    invoke-virtual {p1, v0, p5, p4, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v4, p3

    .line 721
    invoke-direct {p0, p2, p3, v4}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getBaseLine(Landroid/graphics/Paint;FF)F

    move-result p3

    invoke-virtual {p1, v1, p5, p3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private getBaseLine(Landroid/graphics/Paint;FF)F
    .locals 0

    .line 987
    invoke-virtual {p1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    add-float/2addr p3, p2

    .line 988
    iget p2, p1, Landroid/graphics/Paint$FontMetrics;->bottom:F

    sub-float/2addr p3, p2

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr p3, p1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr p3, p1

    float-to-int p1, p3

    int-to-float p1, p1

    return p1
.end method

.method private getColumnNumber(II)I
    .locals 5

    .line 1260
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatChecker:Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    move v0, p1

    move v2, p2

    :goto_0
    if-gt v0, p1, :cond_4

    const/4 v3, 0x0

    :goto_1
    if-ge v3, p2, :cond_3

    .line 1267
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatChecker:Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    invoke-interface {v4, v0, v3}, Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;->isValidSeat(II)Z

    move-result v4

    if-nez v4, :cond_2

    if-ne v3, p2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v2, v2, -0x1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    return v2
.end method

.method private getID(II)I
    .locals 1

    .line 677
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    mul-int/2addr p1, v0

    add-int/lit8 p2, p2, 0x1

    add-int/2addr p1, p2

    return p1
.end method

.method private getMatrixScaleX()F
    .locals 2

    .line 982
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->getValues([F)V

    .line 983
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0
.end method

.method private getMatrixScaleY()F
    .locals 2

    .line 977
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->getValues([F)V

    .line 978
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    const/4 v1, 0x4

    aget v0, v0, v1

    return v0
.end method

.method private getRowNumber(I)I
    .locals 6

    .line 1237
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatChecker:Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v0, 0x0

    move v3, p1

    move v2, v0

    :goto_0
    if-ge v2, p1, :cond_5

    move v4, v0

    .line 1242
    :goto_1
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    if-ge v4, v5, :cond_4

    .line 1243
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatChecker:Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    invoke-interface {v5, v2, v4}, Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;->isValidSeat(II)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    .line 1247
    :cond_1
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    add-int/lit8 v5, v5, -0x1

    if-ne v4, v5, :cond_3

    if-ne v2, p1, :cond_2

    return v1

    :cond_2
    add-int/lit8 v3, v3, -0x1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return v3
.end method

.method private getSeatType(II)I
    .locals 1

    .line 661
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getID(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->isHave(Ljava/lang/Integer;)I

    move-result v0

    if-ltz v0, :cond_0

    const/4 p1, 0x2

    return p1

    .line 665
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatChecker:Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    if-eqz v0, :cond_2

    .line 666
    invoke-interface {v0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;->isValidSeat(II)Z

    move-result v0

    if-nez v0, :cond_1

    const/4 p1, 0x4

    return p1

    .line 668
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatChecker:Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    invoke-interface {v0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;->isSold(II)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x3

    return p1
.end method

.method private getTranslateX()F
    .locals 2

    .line 967
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->getValues([F)V

    .line 968
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    const/4 v1, 0x2

    aget v0, v0, v1

    return v0
.end method

.method private getTranslateY()F
    .locals 2

    .line 972
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->getValues([F)V

    .line 973
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->m:[F

    const/4 v1, 0x5

    aget v0, v0, v1

    return v0
.end method

.method private init()V
    .locals 7

    .line 362
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->spacing:I

    .line 363
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->verSpacing:I

    .line 364
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x42a00000    # 80.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultScreenWidth:I

    .line 366
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatAvailableResID:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    .line 368
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultImgW:F

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v1, v0

    .line 369
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultImgH:F

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 370
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    .line 371
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    .line 373
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatHeight:I

    .line 374
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatWidth:I

    .line 376
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatCheckedResID:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->checkedSeatBitmap:Landroid/graphics/Bitmap;

    .line 377
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatSoldResID:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatSoldBitmap:Landroid/graphics/Bitmap;

    .line 379
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    mul-int/2addr v0, v1

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->spacing:I

    mul-int/2addr v1, v3

    int-to-float v1, v1

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmapWidth:I

    .line 380
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v0, v1

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    sub-int/2addr v1, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->verSpacing:I

    mul-int/2addr v1, v3

    int-to-float v1, v1

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmapHeight:I

    .line 381
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->paint:Landroid/graphics/Paint;

    const/high16 v1, -0x10000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 382
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v0, v3}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->numberWidth:I

    .line 384
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenHeight:F

    .line 385
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-static {v0, v3}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    .line 387
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    .line 388
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 389
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 390
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 391
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 393
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pathPaint:Landroid/graphics/Paint;

    .line 394
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 395
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pathPaint:Landroid/graphics/Paint;

    const-string v3, "#e2e2e2"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 397
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->redBorderPaint:Landroid/graphics/Paint;

    .line 398
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 399
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->redBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 400
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->redBorderPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 401
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->redBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 403
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectF:Landroid/graphics/RectF;

    .line 405
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatHeight:I

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewScale:F

    div-float/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectHeight:F

    .line 406
    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatWidth:I

    int-to-float v3, v3

    div-float/2addr v3, v1

    iput v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectWidth:F

    .line 407
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->spacing:I

    int-to-float v4, v4

    div-float/2addr v4, v1

    iput v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewSpacing:F

    .line 408
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->verSpacing:I

    int-to-float v5, v5

    div-float/2addr v5, v1

    iput v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewVerSpacing:F

    .line 410
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    int-to-float v6, v1

    mul-float/2addr v6, v3

    sub-int/2addr v1, v2

    int-to-float v1, v1

    mul-float/2addr v1, v4

    add-float/2addr v6, v1

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v4, v1

    add-float/2addr v6, v4

    iput v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectW:F

    .line 411
    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    int-to-float v4, v3

    mul-float/2addr v4, v0

    sub-int/2addr v3, v2

    int-to-float v0, v3

    mul-float/2addr v0, v5

    add-float/2addr v4, v0

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    iput v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectH:F

    float-to-int v0, v6

    float-to-int v1, v4

    .line 412
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewBitmap:Landroid/graphics/Bitmap;

    .line 414
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaint:Landroid/graphics/Paint;

    .line 415
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->bacColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 416
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 417
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaint:Landroid/graphics/Paint;

    const-string v1, "4"

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberTxtHeight:F

    .line 418
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaintFontMetrics:Landroid/graphics/Paint$FontMetrics;

    .line 419
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 421
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumbers:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 422
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumbers:Ljava/util/ArrayList;

    goto :goto_1

    .line 423
    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-gtz v0, :cond_1

    const/4 v0, 0x0

    .line 424
    :goto_0
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    if-ge v0, v1, :cond_1

    .line 425
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumbers:Ljava/util/ArrayList;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 430
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->numberWidth:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->spacing:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenHeight:F

    add-float/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->borderHeight:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->verSpacing:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 311
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->RxSeatMovie:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 312
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxSeatMovie_overview_checked:I

    const-string v0, "#5A9E64"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewChecked:I

    .line 313
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxSeatMovie_overview_sold:I

    const/high16 v0, -0x10000

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewSold:I

    .line 314
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxSeatMovie_txt_color:I

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->txtColor:I

    .line 315
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxSeatMovie_seat_checked:I

    sget v0, Lcom/tamsiree/rxui/R$drawable;->seat_green:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatCheckedResID:I

    .line 316
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxSeatMovie_overview_sold:I

    sget v0, Lcom/tamsiree/rxui/R$drawable;->seat_sold:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatSoldResID:I

    .line 317
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxSeatMovie_seat_available:I

    sget v0, Lcom/tamsiree/rxui/R$drawable;->seat_gray:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatAvailableResID:I

    .line 318
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 321
    const-string p1, "3\u53f7\u5385\u8367\u5e55"

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->setScreenName(Ljava/lang/String;)V

    const/16 p1, 0x8

    .line 323
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->setMaxSelected(I)V

    .line 325
    new-instance p1, Lcom/tamsiree/rxui/view/RxSeatMovie$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$1;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->setSeatChecker(Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;)V

    const/16 p1, 0xa

    const/16 p2, 0xf

    .line 354
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->setData(II)V

    return-void
.end method

.method private isHave(Ljava/lang/Integer;)I
    .locals 1

    .line 957
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->selects:Ljava/util/ArrayList;

    invoke-static {v0, p1}, Ljava/util/Collections;->binarySearch(Ljava/util/List;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method private move(Landroid/graphics/Point;)V
    .locals 2

    .line 1020
    iget v0, p1, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v1

    sub-float/2addr v0, v1

    .line 1021
    iget p1, p1, Landroid/graphics/Point;->y:I

    int-to-float p1, p1

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v1

    sub-float/2addr p1, v1

    .line 1022
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v0, p1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1023
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->invalidate()V

    return-void
.end method

.method private moveAnimate(Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 2

    .line 993
    new-instance v0, Lcom/tamsiree/rxui/view/RxSeatMovie$MoveEvaluator;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$MoveEvaluator;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/animation/ValueAnimator;->ofObject(Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 994
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 995
    new-instance p2, Lcom/tamsiree/rxui/view/RxSeatMovie$MoveAnimation;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$MoveAnimation;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    .line 996
    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    const-wide/16 v0, 0x190

    .line 997
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 998
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private remove(I)V
    .locals 1

    .line 961
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->selects:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method private zoom(F)V
    .locals 3

    .line 1014
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v0

    div-float/2addr p1, v0

    .line 1015
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleX:F

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleY:F

    invoke-virtual {v0, p1, p1, v1, v2}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 1016
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->invalidate()V

    return-void
.end method

.method private zoomAnimate(FF)V
    .locals 2

    const/4 v0, 0x2

    .line 1002
    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 1003
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1004
    new-instance p2, Lcom/tamsiree/rxui/view/RxSeatMovie$ZoomAnimation;

    invoke-direct {p2, p0}, Lcom/tamsiree/rxui/view/RxSeatMovie$ZoomAnimation;-><init>(Lcom/tamsiree/rxui/view/RxSeatMovie;)V

    .line 1005
    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1006
    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const-wide/16 v0, 0x190

    .line 1007
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1008
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method


# virtual methods
.method drawHeadInfo()Landroid/graphics/Bitmap;
    .locals 15

    .line 532
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    invoke-direct {p0, v0, v1, v2}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getBaseLine(Landroid/graphics/Paint;FF)F

    move-result v0

    .line 533
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    const-string v2, "\u5df2\u552e"

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    float-to-int v1, v1

    .line 534
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v3, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    .line 535
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-static {v4, v5}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    .line 536
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    .line 538
    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v7, v4

    int-to-float v1, v1

    add-float/2addr v7, v1

    add-float/2addr v7, v3

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatSoldBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v7, v8

    add-float/2addr v7, v1

    add-float/2addr v7, v4

    add-float/2addr v7, v3

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->checkedSeatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v7, v8

    add-float/2addr v7, v4

    add-float/2addr v7, v1

    .line 539
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getWidth()I

    move-result v8

    iget v9, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    float-to-int v9, v9

    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v9, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 541
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 544
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getWidth()I

    move-result v10

    int-to-float v12, v10

    iget v13, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    iget-object v14, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 545
    iget-object v10, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    const/high16 v11, -0x1000000

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 547
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getWidth()I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v10, v7

    div-float/2addr v10, v6

    .line 548
    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget v11, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    iget v12, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    invoke-virtual {v7, v11, v12}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 549
    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget v11, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    iget v12, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatHeight:I

    int-to-float v12, v12

    sub-float/2addr v11, v12

    div-float/2addr v11, v6

    invoke-virtual {v7, v10, v11}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 550
    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    iget-object v11, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget-object v12, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v7, v11, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 551
    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatWidth:I

    int-to-float v7, v7

    add-float/2addr v7, v10

    add-float/2addr v7, v4

    iget-object v11, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    const-string v12, "\u53ef\u9009"

    invoke-virtual {v9, v12, v7, v0, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 553
    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v10, v7

    add-float/2addr v10, v4

    add-float/2addr v10, v1

    add-float/2addr v10, v3

    .line 554
    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget v11, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    iget v12, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    invoke-virtual {v7, v11, v12}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 555
    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget v11, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    iget v12, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatHeight:I

    int-to-float v12, v12

    sub-float/2addr v11, v12

    div-float/2addr v11, v6

    invoke-virtual {v7, v10, v11}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 556
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatSoldBitmap:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget-object v11, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v6, v7, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 557
    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatWidth:I

    int-to-float v6, v6

    add-float/2addr v6, v10

    add-float/2addr v6, v4

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v2, v6, v0, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 559
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatSoldBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v10, v2

    add-float/2addr v10, v4

    add-float/2addr v10, v1

    add-float/2addr v10, v3

    .line 560
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 561
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v10, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 562
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->checkedSeatBitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    add-float/2addr v10, v4

    .line 563
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatWidth:I

    int-to-float v1, v1

    add-float/2addr v10, v1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    const-string v2, "\u5df2\u9009"

    invoke-virtual {v9, v2, v10, v0, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 566
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 567
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    const v1, -0x777778

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 568
    iget v11, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getWidth()I

    move-result v0

    int-to-float v12, v0

    iget v13, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    iget-object v14, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headPaint:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-object v8
.end method

.method drawNumber(Landroid/graphics/Canvas;)V
    .locals 8

    .line 735
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 736
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->bacColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 737
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v0

    float-to-int v0, v0

    .line 738
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleY()F

    move-result v1

    .line 740
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectF:Landroid/graphics/RectF;

    int-to-float v0, v0

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberTxtHeight:F

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    sub-float v3, v0, v3

    iput v3, v2, Landroid/graphics/RectF;->top:F

    .line 741
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectF:Landroid/graphics/RectF;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmapHeight:I

    int-to-float v3, v3

    mul-float/2addr v3, v1

    add-float/2addr v3, v0

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberTxtHeight:F

    div-float/2addr v5, v4

    add-float/2addr v3, v5

    iput v3, v2, Landroid/graphics/RectF;->bottom:F

    .line 742
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectF:Landroid/graphics/RectF;

    const/4 v3, 0x0

    iput v3, v2, Landroid/graphics/RectF;->left:F

    .line 743
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectF:Landroid/graphics/RectF;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->numberWidth:I

    int-to-float v3, v3

    iput v3, v2, Landroid/graphics/RectF;->right:F

    .line 744
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectF:Landroid/graphics/RectF;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->numberWidth:I

    div-int/lit8 v5, v3, 0x2

    int-to-float v5, v5

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v5, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 746
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v2, 0x0

    .line 748
    :goto_0
    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    if-ge v2, v3, :cond_0

    .line 750
    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatHeight:I

    mul-int v5, v2, v3

    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->verSpacing:I

    mul-int v7, v2, v6

    add-int/2addr v5, v7

    int-to-float v5, v5

    mul-float/2addr v5, v1

    add-float/2addr v5, v0

    mul-int v7, v2, v3

    mul-int/2addr v6, v2

    add-int/2addr v7, v6

    add-int/2addr v7, v3

    int-to-float v3, v7

    mul-float/2addr v3, v1

    add-float/2addr v3, v0

    add-float/2addr v3, v5

    .line 752
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaintFontMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v5, v5, Landroid/graphics/Paint$FontMetrics;->bottom:F

    sub-float/2addr v3, v5

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaintFontMetrics:Landroid/graphics/Paint$FontMetrics;

    iget v5, v5, Landroid/graphics/Paint$FontMetrics;->top:F

    sub-float/2addr v3, v5

    div-float/2addr v3, v4

    .line 754
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumbers:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->numberWidth:I

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumberPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v3, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method drawOverview()Landroid/graphics/Bitmap;
    .locals 11

    const/4 v0, 0x0

    .line 806
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverviewBitmap:Z

    .line 808
    const-string v1, "#7e000000"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 809
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 810
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 811
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 812
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v0}, Landroid/graphics/Bitmap;->eraseColor(I)V

    .line 813
    new-instance v3, Landroid/graphics/Canvas;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewBitmap:Landroid/graphics/Bitmap;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 815
    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectW:F

    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectH:F

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 817
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    const/4 v9, -0x1

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setColor(I)V

    move v1, v0

    .line 818
    :goto_0
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    if-ge v1, v4, :cond_5

    int-to-float v4, v1

    .line 819
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectHeight:F

    mul-float/2addr v5, v4

    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewVerSpacing:F

    mul-float/2addr v4, v6

    add-float/2addr v5, v4

    add-float/2addr v5, v6

    move v10, v0

    .line 820
    :goto_1
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    if-ge v10, v4, :cond_4

    .line 822
    invoke-direct {p0, v1, v10}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getSeatType(II)I

    move-result v4

    if-eq v4, v2, :cond_2

    const/4 v6, 0x2

    if-eq v4, v6, :cond_1

    const/4 v6, 0x3

    if-eq v4, v6, :cond_0

    const/4 v6, 0x4

    if-eq v4, v6, :cond_3

    goto :goto_2

    .line 825
    :cond_0
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_2

    .line 830
    :cond_1
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewChecked:I

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_2

    .line 833
    :cond_2
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewSold:I

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    :goto_2
    int-to-float v4, v10

    .line 841
    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectWidth:F

    mul-float v7, v4, v6

    iget v8, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewSpacing:F

    mul-float/2addr v4, v8

    add-float/2addr v7, v4

    add-float v4, v7, v8

    add-float/2addr v6, v4

    .line 842
    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectHeight:F

    add-float/2addr v7, v5

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewPaint:Landroid/graphics/Paint;

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 846
    :cond_5
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method drawOverview(Landroid/graphics/Canvas;)V
    .locals 10

    .line 769
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v0

    neg-float v0, v0

    float-to-int v0, v0

    const/4 v1, 0x0

    if-gez v0, :cond_0

    move v0, v1

    :cond_0
    int-to-float v0, v0

    .line 773
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewScale:F

    div-float/2addr v0, v2

    float-to-int v0, v0

    int-to-float v0, v0

    .line 774
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v2

    div-float/2addr v0, v2

    float-to-int v0, v0

    .line 776
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v2

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatWidth:I

    mul-int/2addr v4, v3

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->spacing:I

    add-int/lit8 v3, v3, -0x1

    mul-int/2addr v5, v3

    add-int/2addr v4, v5

    int-to-float v3, v4

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    float-to-int v2, v2

    .line 777
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getWidth()I

    move-result v3

    if-le v2, v3, :cond_1

    .line 778
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    goto :goto_0

    :cond_1
    move v2, v1

    .line 782
    :goto_0
    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectW:F

    int-to-float v2, v2

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewScale:F

    div-float/2addr v2, v4

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v4

    div-float/2addr v2, v4

    sub-float/2addr v3, v2

    float-to-int v2, v3

    .line 784
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v3

    neg-float v3, v3

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    add-float/2addr v3, v4

    const/4 v4, 0x0

    cmpg-float v5, v3, v4

    if-gez v5, :cond_2

    move v3, v4

    .line 788
    :cond_2
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewScale:F

    div-float/2addr v3, v5

    .line 789
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleY()F

    move-result v5

    div-float/2addr v3, v5

    cmpl-float v4, v3, v4

    if-lez v4, :cond_3

    .line 791
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewVerSpacing:F

    add-float/2addr v3, v4

    :cond_3
    move v6, v3

    .line 794
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v3

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatHeight:I

    mul-int/2addr v5, v4

    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->verSpacing:I

    add-int/lit8 v4, v4, -0x1

    mul-int/2addr v7, v4

    add-int/2addr v5, v7

    int-to-float v4, v5

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleY()F

    move-result v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    float-to-int v3, v3

    .line 795
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getHeight()I

    move-result v4

    if-le v3, v4, :cond_4

    .line 796
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getHeight()I

    move-result v1

    sub-int v1, v3, v1

    .line 800
    :cond_4
    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->rectH:F

    int-to-float v1, v1

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewScale:F

    div-float/2addr v1, v4

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleY()F

    move-result v4

    div-float/2addr v1, v4

    sub-float/2addr v3, v1

    float-to-int v1, v3

    int-to-float v5, v0

    int-to-float v7, v2

    int-to-float v8, v1

    .line 802
    iget-object v9, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->redBorderPaint:Landroid/graphics/Paint;

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method drawScreen(Landroid/graphics/Canvas;)V
    .locals 9

    .line 577
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pathPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 578
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pathPaint:Landroid/graphics/Paint;

    const-string v1, "#e2e2e2"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 579
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headHeight:F

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->borderHeight:I

    int-to-float v1, v1

    add-float/2addr v0, v1

    .line 581
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmapWidth:I

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v3

    add-float/2addr v1, v3

    .line 582
    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmapWidth:I

    int-to-float v3, v3

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenWidthScale:F

    mul-float/2addr v3, v4

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v4

    mul-float/2addr v3, v4

    .line 583
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->defaultScreenWidth:I

    int-to-float v5, v4

    cmpg-float v5, v3, v5

    if-gez v5, :cond_0

    int-to-float v3, v4

    .line 587
    :cond_0
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 588
    invoke-virtual {v4, v1, v0}, Landroid/graphics/Path;->moveTo(FF)V

    div-float/2addr v3, v2

    sub-float v5, v1, v3

    .line 589
    invoke-virtual {v4, v5, v0}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v6, 0x41a00000    # 20.0f

    add-float/2addr v5, v6

    .line 590
    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenHeight:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleY()F

    move-result v8

    mul-float/2addr v7, v8

    add-float/2addr v7, v0

    invoke-virtual {v4, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v3, v1

    sub-float v5, v3, v6

    .line 591
    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenHeight:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleY()F

    move-result v8

    mul-float/2addr v7, v8

    add-float/2addr v7, v0

    invoke-virtual {v4, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 592
    invoke-virtual {v4, v3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 594
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pathPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 596
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pathPaint:Landroid/graphics/Paint;

    const/high16 v4, -0x1000000

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 597
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pathPaint:Landroid/graphics/Paint;

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v4

    mul-float/2addr v4, v6

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 599
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenName:Ljava/lang/String;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pathPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    div-float/2addr v4, v2

    sub-float/2addr v1, v4

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pathPaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenHeight:F

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleY()F

    move-result v5

    mul-float/2addr v4, v5

    add-float/2addr v4, v0

    invoke-direct {p0, v2, v0, v4}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getBaseLine(Landroid/graphics/Paint;FF)F

    move-result v0

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pathPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v1, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method drawSeat(Landroid/graphics/Canvas;)V
    .locals 13

    .line 605
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getMatrixScaleX()F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->zoom:F

    .line 606
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 607
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateX()F

    move-result v0

    .line 608
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getTranslateY()F

    move-result v1

    .line 609
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->zoom:F

    const/4 v3, 0x0

    move v6, v3

    .line 612
    :goto_0
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    if-ge v6, v4, :cond_7

    .line 613
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    mul-int/2addr v4, v6

    int-to-float v4, v4

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    mul-float/2addr v4, v5

    mul-float/2addr v4, v2

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->verSpacing:I

    mul-int/2addr v5, v6

    int-to-float v5, v5

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    add-float v8, v4, v1

    .line 615
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    mul-float/2addr v4, v5

    mul-float/2addr v4, v2

    add-float/2addr v4, v8

    const/4 v10, 0x0

    cmpg-float v4, v4, v10

    if-ltz v4, :cond_6

    .line 616
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getHeight()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v8, v4

    if-lez v4, :cond_0

    goto/16 :goto_4

    :cond_0
    move v7, v3

    .line 620
    :goto_1
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    if-ge v7, v4, :cond_6

    .line 621
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    mul-int/2addr v4, v7

    int-to-float v4, v4

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    mul-float/2addr v4, v5

    mul-float/2addr v4, v2

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->spacing:I

    mul-int/2addr v5, v7

    int-to-float v5, v5

    mul-float/2addr v5, v2

    add-float/2addr v4, v5

    add-float v9, v4, v0

    .line 623
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    mul-float/2addr v4, v5

    mul-float/2addr v4, v2

    add-float/2addr v4, v9

    cmpg-float v4, v4, v10

    if-ltz v4, :cond_5

    .line 624
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getWidth()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v9, v4

    if-lez v4, :cond_1

    goto :goto_2

    .line 628
    :cond_1
    invoke-direct {p0, v6, v7}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getSeatType(II)I

    move-result v4

    .line 629
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v9, v8}, Landroid/graphics/Matrix;->setTranslate(FF)V

    .line 630
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget v11, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->xScale1:F

    iget v12, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->yScale1:F

    invoke-virtual {v5, v11, v12, v9, v8}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 631
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5, v2, v2, v9, v8}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    const/4 v5, 0x1

    if-eq v4, v5, :cond_4

    const/4 v5, 0x2

    if-eq v4, v5, :cond_3

    const/4 v5, 0x3

    if-eq v4, v5, :cond_2

    goto :goto_2

    .line 635
    :cond_2
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatBitmap:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget-object v9, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    goto :goto_2

    .line 640
    :cond_3
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->checkedSeatBitmap:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget-object v11, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    move-object v4, p0

    move-object v5, p1

    .line 641
    invoke-direct/range {v4 .. v9}, Lcom/tamsiree/rxui/view/RxSeatMovie;->drawText(Landroid/graphics/Canvas;IIFF)V

    goto :goto_3

    :cond_4
    move-object v4, p0

    move-object v5, p1

    .line 644
    iget-object p1, v4, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatSoldBitmap:Landroid/graphics/Bitmap;

    iget-object v9, v4, Lcom/tamsiree/rxui/view/RxSeatMovie;->tempMatrix:Landroid/graphics/Matrix;

    iget-object v11, v4, Lcom/tamsiree/rxui/view/RxSeatMovie;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, p1, v9, v11}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    goto :goto_3

    :cond_5
    :goto_2
    move-object v4, p0

    move-object v5, p1

    :goto_3
    add-int/lit8 v7, v7, 0x1

    move-object p1, v5

    goto :goto_1

    :cond_6
    :goto_4
    move-object v4, p0

    move-object v5, p1

    add-int/lit8 v6, v6, 0x1

    move-object p1, v5

    goto/16 :goto_0

    :cond_7
    move-object v4, p0

    return-void
.end method

.method public getSelectedSeat()Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 945
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 946
    :goto_0
    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    if-ge v2, v3, :cond_2

    move v3, v1

    .line 947
    :goto_1
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    if-ge v3, v4, :cond_1

    .line 948
    invoke-direct {p0, v2, v3}, Lcom/tamsiree/rxui/view/RxSeatMovie;->getID(II)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/tamsiree/rxui/view/RxSeatMovie;->isHave(Ljava/lang/Integer;)I

    move-result v4

    if-ltz v4, :cond_0

    .line 949
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 436
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 437
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    if-lez v0, :cond_3

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    if-nez v0, :cond_0

    goto :goto_0

    .line 441
    :cond_0
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->drawSeat(Landroid/graphics/Canvas;)V

    .line 442
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->drawNumber(Landroid/graphics/Canvas;)V

    .line 444
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    .line 445
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->drawHeadInfo()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headBitmap:Landroid/graphics/Bitmap;

    .line 447
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->headBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 449
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->drawScreen(Landroid/graphics/Canvas;)V

    .line 451
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverview:Z

    if-eqz v0, :cond_3

    .line 452
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 453
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverviewBitmap:Z

    if-eqz v0, :cond_2

    .line 454
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->drawOverview()Landroid/graphics/Bitmap;

    .line 456
    :cond_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->overviewBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 457
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxSeatMovie;->drawOverview(Landroid/graphics/Canvas;)V

    .line 458
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "OverviewDrawTime:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, v3

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "drawTime"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_0
    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 1285
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 1280
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1290
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    .line 469
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    .line 470
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    .line 471
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 473
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v2, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 474
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v2, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 475
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_0

    .line 477
    iput-boolean v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pointer:Z

    .line 480
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v2, 0x0

    if-eqz p1, :cond_5

    const/16 v4, 0xa

    if-eq p1, v3, :cond_3

    const/4 v5, 0x2

    if-eq p1, v5, :cond_1

    goto :goto_0

    .line 490
    :cond_1
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isScaling:Z

    if-nez p1, :cond_6

    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isOnClick:Z

    if-nez p1, :cond_6

    .line 491
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->downX:I

    sub-int p1, v1, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    .line 492
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->downY:I

    sub-int v5, v0, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt p1, v4, :cond_2

    if-le v5, v4, :cond_6

    .line 493
    :cond_2
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pointer:Z

    if-nez p1, :cond_6

    .line 494
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lastX:I

    sub-int p1, v1, p1

    .line 495
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lastY:I

    sub-int v4, v0, v4

    .line 496
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->matrix:Landroid/graphics/Matrix;

    int-to-float p1, p1

    int-to-float v4, v4

    invoke-virtual {v5, p1, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 497
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->invalidate()V

    goto :goto_0

    .line 502
    :cond_3
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->handler:Landroid/os/Handler;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->hideOverviewRunnable:Ljava/lang/Runnable;

    const-wide/16 v6, 0x5dc

    invoke-virtual {p1, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 504
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->autoScale()V

    .line 505
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->downX:I

    sub-int p1, v1, p1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    .line 506
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->downY:I

    sub-int v5, v0, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt p1, v4, :cond_4

    if-le v5, v4, :cond_6

    .line 507
    :cond_4
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pointer:Z

    if-nez p1, :cond_6

    .line 508
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->autoScroll()V

    goto :goto_0

    .line 482
    :cond_5
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->pointer:Z

    .line 483
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->downX:I

    .line 484
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->downY:I

    .line 485
    iput-boolean v3, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isDrawOverview:Z

    .line 486
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->handler:Landroid/os/Handler;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->hideOverviewRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 487
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->invalidate()V

    .line 515
    :cond_6
    :goto_0
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->isOnClick:Z

    .line 516
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lastY:I

    .line 517
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lastX:I

    return v3
.end method

.method public setData(II)V
    .locals 0

    .line 1079
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->row:I

    .line 1080
    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->column:I

    .line 1081
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->init()V

    .line 1082
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->invalidate()V

    return-void
.end method

.method public setLineNumbers(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 57
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->lineNumbers:Ljava/util/ArrayList;

    .line 58
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->invalidate()V

    return-void
.end method

.method public setMaxSelected(I)V
    .locals 0

    .line 1227
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->maxSelected:I

    return-void
.end method

.method public setScreenName(Ljava/lang/String;)V
    .locals 0

    .line 1223
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->screenName:Ljava/lang/String;

    return-void
.end method

.method public setSeatChecker(Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;)V
    .locals 0

    .line 1231
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatMovie;->seatChecker:Lcom/tamsiree/rxui/view/RxSeatMovie$SeatChecker;

    .line 1232
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatMovie;->invalidate()V

    return-void
.end method
