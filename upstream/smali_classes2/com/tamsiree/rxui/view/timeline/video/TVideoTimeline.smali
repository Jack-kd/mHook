.class public Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;
.super Landroid/view/View;
.source "TVideoTimeline.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;,
        Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;,
        Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;
    }
.end annotation


# static fields
.field private static final ACTION_UP:I = 0x2

.field private static final DRAG:I = 0x1

.field private static final MOVEING:I = 0x1

.field private static final NONE:I = 0x0

.field public static final SECONDS_PER_DAY:I = 0x15180

.field private static final ZOOM:I = 0x2


# instance fields
.field private final BIG_TICK_HALF_WIDTH:I

.field private final BIG_TICK_HALF_WIDTH_IN_DP:I

.field private final BIG_TICK_HEIGHT:I

.field private final BIG_TICK_HEIGHT_IN_DP:I

.field private final KEY_TICK_TEXT_SIZE:I

.field private final KEY_TICK_TEXT_SIZE_IN_SP:I

.field private final SMALL_TICK_HALF_WIDTH:I

.field private final SMALL_TICK_HALF_WIDTH_IN_DP:I

.field private final SMALL_TICK_HEIGHT:I

.field private final SMALL_TICK_HEIGHT_IN_DP:I

.field private final TRIANGLE_LENGTH:I

.field private VIEW_HEIGHT:I

.field private VIEW_HEIGHT_IN_DP:I

.field private WHOLE_TIMEBAR_TOTAL_SECONDS:J

.field private ZOOMMAX:I

.field private ZOOMMIN:I

.field private calendar:Ljava/util/Calendar;

.field private checkVideo:Z

.field private currentTVideoTimelineTickCriterionIndex:I

.field private currentTimeInMillisecond:J

.field firstTickToSeeInSecondUTC:J

.field handler:Landroid/os/Handler;

.field private idTag:I

.field private justScaledByPressingButton:Z

.field private keyTickTextPaint:Landroid/text/TextPaint;

.field lastCheckState:Z

.field lastMmiddlecursor:I

.field lastMoveState:Z

.field lastX:F

.field lastY:F

.field lastcurrentTimeInMillisecond:J

.field private linesColor:I

.field private mDrag:Z

.field private mOnBarMoveListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

.field private mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

.field private middleCursorColor:I

.field private middleCursorVisible:Z

.field private moThread:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;

.field private mode:I

.field private mostLeftTimeInMillisecond:J

.field private mostRightTimeInMillisecond:J

.field private moveFlag:Z

.field private moveIng:Z

.field private path:Landroid/graphics/Path;

.field private pixelsPerSecond:F

.field private readyCheck:Z

.field private recordBackgroundColor:I

.field private recordDataExistTimeClipsList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;",
            ">;"
        }
    .end annotation
.end field

.field private recordDataExistTimeClipsListMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;",
            ">;>;"
        }
    .end annotation
.end field

.field private scaleGestureDetector:Landroid/view/ScaleGestureDetector;

.field private screenHeight:I

.field private screenLeftTimeInMillisecond:J

.field private screenRightTimeInMillisecond:J

.field private screenWidth:I

.field private textColor:I

.field private timebarPaint:Landroid/graphics/Paint;

.field private timebarTickCriterionCount:I

.field private timebarTickCriterionMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;",
            ">;"
        }
    .end annotation
.end field

.field private zeroTimeFormat:Ljava/text/SimpleDateFormat;

.field zoneOffsetInSeconds:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 6

    .line 147
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0xc

    .line 42
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->KEY_TICK_TEXT_SIZE_IN_SP:I

    const/16 v0, 0xf

    .line 43
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HEIGHT_IN_DP:I

    .line 44
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HEIGHT_IN_DP:I

    const/4 p1, 0x2

    .line 45
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HALF_WIDTH_IN_DP:I

    const/4 p1, 0x1

    .line 46
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HALF_WIDTH_IN_DP:I

    .line 47
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HALF_WIDTH:I

    mul-int/lit8 v0, v0, 0x4

    .line 48
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->TRIANGLE_LENGTH:I

    .line 49
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HEIGHT:I

    .line 50
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HALF_WIDTH:I

    .line 51
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HEIGHT:I

    .line 52
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->KEY_TICK_TEXT_SIZE:I

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastMmiddlecursor:I

    const-wide/16 v1, -0x1

    .line 54
    iput-wide v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->firstTickToSeeInSecondUTC:J

    const-wide/16 v1, 0x0

    .line 57
    iput-wide v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastcurrentTimeInMillisecond:J

    const/4 v1, 0x0

    .line 60
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    const/high16 v1, -0x1000000

    .line 64
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->linesColor:I

    const/16 v2, 0xb4

    const/16 v3, 0x4c

    const/16 v4, 0xc8

    const/16 v5, 0xfb

    .line 65
    invoke-static {v4, v5, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    iput v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordBackgroundColor:I

    .line 66
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->textColor:I

    const/high16 v1, -0x10000

    .line 67
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->middleCursorColor:I

    .line 68
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    .line 69
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1}, Landroid/text/TextPaint;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->keyTickTextPaint:Landroid/text/TextPaint;

    const/16 v1, 0x96

    .line 70
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->VIEW_HEIGHT_IN_DP:I

    .line 72
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->middleCursorVisible:Z

    .line 73
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    const/4 v1, 0x5

    .line 74
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionCount:I

    const/4 v1, 0x3

    .line 75
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    .line 76
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    .line 77
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsListMap:Ljava/util/Map;

    .line 84
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 88
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->zeroTimeFormat:Ljava/text/SimpleDateFormat;

    .line 97
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMAX:I

    .line 98
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMIN:I

    .line 100
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mode:I

    .line 102
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveFlag:Z

    .line 104
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveIng:Z

    .line 106
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->checkVideo:Z

    .line 108
    new-instance v1, Landroid/os/Handler;

    new-instance v2, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;-><init>(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)V

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->handler:Landroid/os/Handler;

    .line 143
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->readyCheck:Z

    .line 144
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mDrag:Z

    const/4 p1, 0x0

    .line 148
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->init(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    .line 159
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0xc

    .line 42
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->KEY_TICK_TEXT_SIZE_IN_SP:I

    const/16 v0, 0xf

    .line 43
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HEIGHT_IN_DP:I

    .line 44
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HEIGHT_IN_DP:I

    const/4 p1, 0x2

    .line 45
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HALF_WIDTH_IN_DP:I

    const/4 p1, 0x1

    .line 46
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HALF_WIDTH_IN_DP:I

    .line 47
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HALF_WIDTH:I

    mul-int/lit8 v0, v0, 0x4

    .line 48
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->TRIANGLE_LENGTH:I

    .line 49
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HEIGHT:I

    .line 50
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HALF_WIDTH:I

    .line 51
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HEIGHT:I

    .line 52
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->KEY_TICK_TEXT_SIZE:I

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastMmiddlecursor:I

    const-wide/16 v1, -0x1

    .line 54
    iput-wide v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->firstTickToSeeInSecondUTC:J

    const-wide/16 v1, 0x0

    .line 57
    iput-wide v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastcurrentTimeInMillisecond:J

    const/4 v1, 0x0

    .line 60
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    const/high16 v1, -0x1000000

    .line 64
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->linesColor:I

    const/16 v2, 0xb4

    const/16 v3, 0x4c

    const/16 v4, 0xc8

    const/16 v5, 0xfb

    .line 65
    invoke-static {v4, v5, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    iput v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordBackgroundColor:I

    .line 66
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->textColor:I

    const/high16 v1, -0x10000

    .line 67
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->middleCursorColor:I

    .line 68
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    .line 69
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1}, Landroid/text/TextPaint;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->keyTickTextPaint:Landroid/text/TextPaint;

    const/16 v1, 0x96

    .line 70
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->VIEW_HEIGHT_IN_DP:I

    .line 72
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->middleCursorVisible:Z

    .line 73
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    const/4 v1, 0x5

    .line 74
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionCount:I

    const/4 v1, 0x3

    .line 75
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    .line 76
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    .line 77
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsListMap:Ljava/util/Map;

    .line 84
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 88
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->zeroTimeFormat:Ljava/text/SimpleDateFormat;

    .line 97
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMAX:I

    .line 98
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMIN:I

    .line 100
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mode:I

    .line 102
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveFlag:Z

    .line 104
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveIng:Z

    .line 106
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->checkVideo:Z

    .line 108
    new-instance v1, Landroid/os/Handler;

    new-instance v2, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;-><init>(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)V

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->handler:Landroid/os/Handler;

    .line 143
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->readyCheck:Z

    .line 144
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mDrag:Z

    .line 160
    invoke-direct {p0, p2, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->init(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 6

    .line 153
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p1, 0xc

    .line 42
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->KEY_TICK_TEXT_SIZE_IN_SP:I

    const/16 v0, 0xf

    .line 43
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HEIGHT_IN_DP:I

    .line 44
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HEIGHT_IN_DP:I

    const/4 p1, 0x2

    .line 45
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HALF_WIDTH_IN_DP:I

    const/4 p1, 0x1

    .line 46
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HALF_WIDTH_IN_DP:I

    .line 47
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HALF_WIDTH:I

    mul-int/lit8 v0, v0, 0x4

    .line 48
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->TRIANGLE_LENGTH:I

    .line 49
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41700000    # 15.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HEIGHT:I

    .line 50
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HALF_WIDTH:I

    .line 51
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HEIGHT:I

    .line 52
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->KEY_TICK_TEXT_SIZE:I

    const/4 v0, 0x0

    .line 53
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastMmiddlecursor:I

    const-wide/16 v1, -0x1

    .line 54
    iput-wide v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->firstTickToSeeInSecondUTC:J

    const-wide/16 v1, 0x0

    .line 57
    iput-wide v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastcurrentTimeInMillisecond:J

    const/4 v1, 0x0

    .line 60
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    const/high16 v1, -0x1000000

    .line 64
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->linesColor:I

    const/16 v2, 0xb4

    const/16 v3, 0x4c

    const/16 v4, 0xc8

    const/16 v5, 0xfb

    .line 65
    invoke-static {v4, v5, v2, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    iput v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordBackgroundColor:I

    .line 66
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->textColor:I

    const/high16 v1, -0x10000

    .line 67
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->middleCursorColor:I

    .line 68
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    .line 69
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1}, Landroid/text/TextPaint;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->keyTickTextPaint:Landroid/text/TextPaint;

    const/16 v1, 0x96

    .line 70
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->VIEW_HEIGHT_IN_DP:I

    .line 72
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->middleCursorVisible:Z

    .line 73
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    const/4 v1, 0x5

    .line 74
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionCount:I

    const/4 v1, 0x3

    .line 75
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    .line 76
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    .line 77
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsListMap:Ljava/util/Map;

    .line 84
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 88
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd HH:mm:ss"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->zeroTimeFormat:Ljava/text/SimpleDateFormat;

    .line 97
    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMAX:I

    .line 98
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMIN:I

    .line 100
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mode:I

    .line 102
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveFlag:Z

    .line 104
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveIng:Z

    .line 106
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->checkVideo:Z

    .line 108
    new-instance v1, Landroid/os/Handler;

    new-instance v2, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;-><init>(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)V

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Handler$Callback;)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->handler:Landroid/os/Handler;

    .line 143
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->readyCheck:Z

    .line 144
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mDrag:Z

    .line 154
    invoke-direct {p0, p2, p3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->init(Landroid/util/AttributeSet;I)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->checkVideo:Z

    return p0
.end method

.method static synthetic access$002(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->checkVideo:Z

    return p1
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Z
    .locals 0

    .line 34
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->checkHasVideo()Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)J
    .locals 2

    .line 34
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    return-wide v0
.end method

.method static synthetic access$202(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;J)J
    .locals 0

    .line 34
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    return-wide p1
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarMoveListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    return-object p0
.end method

.method static synthetic access$402(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    return p1
.end method

.method static synthetic access$602(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveIng:Z

    return p1
.end method

.method static synthetic access$700(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)Z
    .locals 0

    .line 34
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveFlag:Z

    return p0
.end method

.method static synthetic access$702(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Z)Z
    .locals 0

    .line 34
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveFlag:Z

    return p1
.end method

.method static synthetic access$800(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)J
    .locals 2

    .line 34
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->locationVideo()J

    move-result-wide v0

    return-wide v0
.end method

.method private arrangeRecordDataExistTimeClipsIntoMap(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;",
            ">;)V"
        }
    .end annotation

    .line 200
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsListMap:Ljava/util/Map;

    if-eqz p1, :cond_2

    .line 203
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;

    .line 204
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->getCoverDateZeroOClockList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 206
    iget-object v3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsListMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-nez v3, :cond_1

    .line 207
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 208
    iget-object v4, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsListMap:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    :cond_1
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 215
    :cond_2
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->postInvalidate()V

    return-void
.end method

.method private checkHasVideo()Z
    .locals 6

    .line 1025
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1026
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;

    .line 1027
    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->getStartTimeInMillisecond()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    cmp-long v2, v2, v4

    if-gtz v2, :cond_0

    .line 1028
    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->getEndTimeInMillisecond()J

    move-result-wide v1

    cmp-long v1, v4, v1

    if-gtz v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private drawRecord(Landroid/graphics/Canvas;)V
    .locals 13

    .line 696
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->firstTickToSeeInSecondUTC:J

    iget-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getMinTickInSecond()I

    move-result v2

    mul-int/lit8 v2, v2, -0x14

    int-to-long v2, v2

    add-long/2addr v0, v2

    .line 698
    iget-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 700
    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy-MM-dd"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const-wide/16 v3, 0x3e8

    mul-long v5, v0, v3

    .line 701
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 702
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " 00:00:00"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    long-to-float v0, v0

    .line 704
    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v1, v1

    iget v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    div-float/2addr v1, v5

    add-float/2addr v1, v0

    iget-object v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v6, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v5}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getMinTickInSecond()I

    move-result v5

    mul-int/lit8 v5, v5, 0x1e

    int-to-float v5, v5

    add-float/2addr v1, v5

    float-to-long v5, v1

    mul-long/2addr v5, v3

    .line 709
    :try_start_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->zeroTimeFormat:Ljava/text/SimpleDateFormat;

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->parse(Ljava/lang/String;)Ljava/util/Date;

    move-result-object v1

    .line 710
    iget-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsListMap:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-nez v2, :cond_0

    .line 713
    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v7

    const/4 v1, 0x1

    move-wide v9, v7

    :goto_0
    if-nez v2, :cond_0

    cmp-long v9, v9, v5

    if-gez v9, :cond_0

    const-wide/32 v9, 0x5265c00

    int-to-long v11, v1

    mul-long/2addr v11, v9

    add-long v9, v7, v11

    .line 717
    iget-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsListMap:Ljava/util/Map;

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    if-eqz v2, :cond_2

    .line 722
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 723
    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    const/4 v5, 0x0

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 725
    iget v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v2, v2

    iget v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    div-float/2addr v2, v5

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    .line 727
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getMinTickInSecond()I

    move-result v2

    mul-int/lit8 v2, v2, 0x1e

    int-to-float v2, v2

    add-float/2addr v0, v2

    float-to-long v5, v0

    .line 729
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordBackgroundColor:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 730
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 732
    :goto_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    .line 733
    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    iget-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;

    invoke-virtual {v2}, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->getStartTimeInMillisecond()J

    move-result-wide v7

    iget-wide v9, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    sub-long/2addr v7, v9

    long-to-float v2, v7

    mul-float/2addr v0, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    iget v7, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v7, v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float/2addr v7, v8

    add-float/2addr v0, v7

    .line 734
    iget v7, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    iget-object v9, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    invoke-interface {v9, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;

    invoke-virtual {v9}, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->getEndTimeInMillisecond()J

    move-result-wide v9

    iget-wide v11, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    sub-long/2addr v9, v11

    long-to-float v9, v9

    mul-float/2addr v7, v9

    div-float/2addr v7, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v2, v2

    div-float/2addr v2, v8

    add-float/2addr v7, v2

    .line 735
    new-instance v2, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getHeight()I

    move-result v8

    int-to-float v8, v8

    const/4 v9, 0x0

    invoke-direct {v2, v0, v9, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 736
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 737
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->getEndTimeInMillisecond()J

    move-result-wide v7
    :try_end_0
    .catch Ljava/text/ParseException; {:try_start_0 .. :try_end_0} :catch_0

    mul-long v9, v5, v3

    cmp-long v0, v7, v9

    if-ltz v0, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 745
    invoke-virtual {p1}, Ljava/text/ParseException;->printStackTrace()V

    :cond_2
    :goto_2
    return-void
.end method

.method private drawTick(Landroid/graphics/Canvas;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 653
    iget v2, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v2, v2

    iget v3, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    div-float/2addr v2, v3

    iget-object v3, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v4, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getMinTickInSecond()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    float-to-int v2, v2

    .line 654
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    const/16 v4, -0x14

    :goto_0
    add-int/lit8 v5, v2, 0xc

    if-gt v4, v5, :cond_2

    .line 656
    iget-wide v5, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->firstTickToSeeInSecondUTC:J

    iget-object v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v7}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getMinTickInSecond()I

    move-result v7

    mul-int/2addr v7, v4

    int-to-long v7, v7

    add-long/2addr v5, v7

    .line 657
    iget v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->zoneOffsetInSeconds:I

    int-to-long v7, v7

    add-long/2addr v7, v5

    .line 659
    iget-object v9, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v10, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v9}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getKeyTickInSecond()I

    move-result v9

    int-to-long v9, v9

    rem-long v9, v7, v9

    const-wide/16 v11, 0x0

    cmp-long v9, v9, v11

    const/4 v10, 0x0

    const/high16 v13, 0x40000000    # 2.0f

    const-wide/16 v14, 0x3e8

    move-wide/from16 v16, v11

    const/4 v11, 0x1

    if-nez v9, :cond_0

    .line 661
    iget-object v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    iget v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->linesColor:I

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 662
    iget-object v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 663
    iget-object v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 664
    iget v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    iget-wide v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    div-long/2addr v8, v14

    sub-long v8, v5, v8

    long-to-float v8, v8

    mul-float/2addr v7, v8

    iget v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v8, v8

    div-float/2addr v8, v13

    add-float/2addr v7, v8

    .line 665
    new-instance v8, Landroid/graphics/RectF;

    iget v9, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HALF_WIDTH:I

    div-int/lit8 v9, v9, 0x2

    int-to-float v9, v9

    sub-float v9, v7, v9

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getHeight()I

    move-result v11

    iget v12, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HEIGHT:I

    sub-int/2addr v11, v12

    int-to-float v11, v11

    iget v12, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HALF_WIDTH:I

    div-int/lit8 v12, v12, 0x2

    int-to-float v12, v12

    add-float/2addr v12, v7

    move/from16 v18, v13

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getHeight()I

    move-result v13

    int-to-float v13, v13

    invoke-direct {v8, v9, v11, v12, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 666
    iget-object v9, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 667
    new-instance v8, Landroid/graphics/RectF;

    iget v9, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HALF_WIDTH:I

    div-int/lit8 v11, v9, 0x2

    int-to-float v11, v11

    sub-float v11, v7, v11

    div-int/lit8 v9, v9, 0x2

    int-to-float v9, v9

    add-float/2addr v9, v7

    iget v12, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->BIG_TICK_HEIGHT:I

    int-to-float v12, v12

    invoke-direct {v8, v11, v10, v9, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 668
    iget-object v9, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v9}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    mul-long/2addr v5, v14

    .line 671
    invoke-direct {v0, v5, v6}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getTimeStringFromLong(J)Ljava/lang/String;

    move-result-object v5

    .line 672
    iget-object v6, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->keyTickTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v6, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v6

    div-float v6, v6, v18

    sub-float/2addr v7, v6

    .line 674
    iget-object v6, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->keyTickTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v7, v3, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_1

    :cond_0
    move/from16 v18, v13

    .line 675
    iget-object v9, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v12, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v9, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v9}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getMinTickInSecond()I

    move-result v9

    int-to-long v12, v9

    rem-long/2addr v7, v12

    cmp-long v7, v7, v16

    if-nez v7, :cond_1

    .line 677
    iget-object v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    iget v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->linesColor:I

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 678
    iget-object v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v11}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 679
    iget-object v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 680
    iget v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    iget-wide v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    div-long/2addr v8, v14

    sub-long/2addr v5, v8

    long-to-float v5, v5

    mul-float/2addr v7, v5

    iget v5, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v5, v5

    div-float v5, v5, v18

    add-float/2addr v7, v5

    .line 681
    new-instance v5, Landroid/graphics/RectF;

    iget v6, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HALF_WIDTH:I

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    sub-float v6, v7, v6

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getHeight()I

    move-result v8

    iget v9, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HEIGHT:I

    sub-int/2addr v8, v9

    int-to-float v8, v8

    iget v9, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HALF_WIDTH:I

    div-int/lit8 v9, v9, 0x2

    int-to-float v9, v9

    add-float/2addr v9, v7

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getHeight()I

    move-result v11

    int-to-float v11, v11

    invoke-direct {v5, v6, v8, v9, v11}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 682
    iget-object v6, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 684
    new-instance v5, Landroid/graphics/RectF;

    iget v6, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HALF_WIDTH:I

    div-int/lit8 v8, v6, 0x2

    int-to-float v8, v8

    sub-float v8, v7, v8

    div-int/lit8 v6, v6, 0x2

    int-to-float v6, v6

    add-float/2addr v7, v6

    iget v6, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->SMALL_TICK_HEIGHT:I

    int-to-float v6, v6

    invoke-direct {v5, v8, v10, v7, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 685
    iget-object v6, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    .line 690
    :cond_2
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v2

    int-to-float v4, v2

    const/4 v5, 0x0

    iget-object v6, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 691
    iget v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->VIEW_HEIGHT:I

    int-to-float v3, v1

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v1

    int-to-float v4, v1

    iget v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->VIEW_HEIGHT:I

    int-to-float v5, v1

    iget-object v6, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawmiddleCursor(Landroid/graphics/Canvas;)V
    .locals 9

    .line 751
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->middleCursorVisible:Z

    if-eqz v0, :cond_0

    .line 752
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 753
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->middleCursorColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 754
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    iget-wide v4, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    div-long/2addr v4, v2

    sub-long/2addr v0, v4

    long-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->TRIANGLE_LENGTH:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    sub-float/2addr v0, v1

    float-to-int v0, v0

    .line 755
    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastMmiddlecursor:I

    .line 759
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->path:Landroid/graphics/Path;

    int-to-float v3, v0

    const/4 v4, 0x0

    .line 760
    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 761
    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->path:Landroid/graphics/Path;

    iget v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->TRIANGLE_LENGTH:I

    add-int/2addr v5, v0

    int-to-float v5, v5

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    const-wide/high16 v5, 0x4008000000000000L    # 3.0

    .line 763
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    double-to-float v1, v5

    iget v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->TRIANGLE_LENGTH:I

    int-to-float v6, v5

    mul-float/2addr v1, v6

    div-float/2addr v1, v2

    .line 764
    iget-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->path:Landroid/graphics/Path;

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v5, v0

    int-to-float v5, v5

    invoke-virtual {v2, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 765
    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 766
    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->path:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 768
    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->TRIANGLE_LENGTH:I

    div-int/lit8 v2, v1, 0x2

    add-int/2addr v2, v0

    int-to-float v4, v2

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    int-to-float v6, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->VIEW_HEIGHT:I

    int-to-float v7, v0

    iget-object v8, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private getAverageWidthForTwoCriterion(II)F
    .locals 1

    .line 441
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 442
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p2

    add-int/2addr p1, p2

    .line 443
    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    return p1
.end method

.method private getTimeStringFromLong(J)Ljava/lang/String;
    .locals 3

    .line 591
    new-instance v0, Ljava/text/SimpleDateFormat;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getDataPattern()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 592
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/SimpleDateFormat;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private init(Landroid/util/AttributeSet;I)V
    .locals 7

    .line 236
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->path:Landroid/graphics/Path;

    .line 237
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->TVideoTimeline:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v1, p2, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 238
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    move v0, v2

    :goto_0
    if-ge v0, p2, :cond_4

    .line 240
    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result v1

    .line 241
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TVideoTimeline_middleCursorColor:I

    if-ne v1, v3, :cond_0

    const/high16 v3, -0x10000

    .line 242
    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->middleCursorColor:I

    goto :goto_1

    .line 244
    :cond_0
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TVideoTimeline_recordBackgroundColor:I

    if-ne v1, v3, :cond_1

    const/16 v3, 0xb4

    const/16 v4, 0x4c

    const/16 v5, 0xc8

    const/16 v6, 0xfb

    .line 245
    invoke-static {v5, v6, v3, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordBackgroundColor:I

    goto :goto_1

    .line 247
    :cond_1
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TVideoTimeline_recordTextColor:I

    const/high16 v4, -0x1000000

    if-ne v1, v3, :cond_2

    .line 248
    invoke-virtual {p1, v1, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->textColor:I

    goto :goto_1

    .line 250
    :cond_2
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TVideoTimeline_timebarColor:I

    if-ne v1, v3, :cond_3

    .line 251
    invoke-virtual {p1, v1, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->linesColor:I

    :cond_3
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 256
    :cond_4
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 257
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxImageTool;->getScreenResolution(Landroid/content/Context;)[I

    move-result-object p1

    aget p1, p1, v2

    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    .line 258
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/tamsiree/rxkit/RxImageTool;->getScreenResolution(Landroid/content/Context;)[I

    move-result-object p1

    const/4 p2, 0x1

    aget p1, p1, p2

    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenHeight:I

    .line 261
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    .line 263
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->calendar:Ljava/util/Calendar;

    const/16 v0, 0xb

    .line 264
    invoke-virtual {p1, v0, v2}, Ljava/util/Calendar;->set(II)V

    .line 265
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->calendar:Ljava/util/Calendar;

    const/16 v1, 0xc

    invoke-virtual {p1, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 266
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->calendar:Ljava/util/Calendar;

    const/16 v3, 0xd

    invoke-virtual {p1, v3, v2}, Ljava/util/Calendar;->set(II)V

    .line 267
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->calendar:Ljava/util/Calendar;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    .line 272
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->calendar:Ljava/util/Calendar;

    .line 273
    invoke-virtual {p1, v0, v2}, Ljava/util/Calendar;->set(II)V

    .line 274
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->calendar:Ljava/util/Calendar;

    invoke-virtual {p1, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 275
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->calendar:Ljava/util/Calendar;

    invoke-virtual {p1, v3, v2}, Ljava/util/Calendar;->set(II)V

    .line 276
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->calendar:Ljava/util/Calendar;

    const/4 v0, 0x5

    invoke-virtual {p1, v0, p2}, Ljava/util/Calendar;->add(II)V

    .line 277
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->calendar:Ljava/util/Calendar;

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostRightTimeInMillisecond:J

    .line 281
    iget-wide v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    .line 283
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result p1

    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    sub-int/2addr p1, v0

    int-to-float p1, p1

    iget-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    long-to-float v0, v0

    div-float/2addr p1, v0

    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    .line 285
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->initTVideoTimelineTickCriterionMap()V

    const/4 p1, 0x3

    .line 286
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 290
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->keyTickTextPaint:Landroid/text/TextPaint;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 291
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->keyTickTextPaint:Landroid/text/TextPaint;

    iget p2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->KEY_TICK_TEXT_SIZE:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 292
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->keyTickTextPaint:Landroid/text/TextPaint;

    iget p2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->textColor:I

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 294
    new-instance p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$2;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$2;-><init>(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;)V

    .line 318
    new-instance p2, Landroid/view/ScaleGestureDetector;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object p2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    return-void
.end method

.method private initTVideoTimelineTickCriterionMap()V
    .locals 8

    .line 447
    new-instance v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;-><init>()V

    const/16 v1, 0x258

    .line 448
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setTotalSecondsInOneScreen(I)V

    const/16 v2, 0x3c

    .line 449
    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setKeyTickInSecond(I)V

    const/4 v3, 0x6

    .line 450
    invoke-virtual {v0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setMinTickInSecond(I)V

    .line 451
    const-string v4, "HH:mm"

    invoke-virtual {v0, v4}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setDataPattern(Ljava/lang/String;)V

    .line 452
    iget v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v5, v5

    iget-wide v6, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    long-to-float v6, v6

    mul-float/2addr v5, v6

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getTotalSecondsInOneScreen()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    float-to-int v5, v5

    invoke-virtual {v0, v5}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setViewLength(I)V

    .line 453
    iget-object v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 463
    new-instance v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;-><init>()V

    const/16 v5, 0x168

    .line 464
    invoke-virtual {v0, v5}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setTotalSecondsInOneScreen(I)V

    .line 465
    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setKeyTickInSecond(I)V

    .line 466
    invoke-virtual {v0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setMinTickInSecond(I)V

    .line 467
    invoke-virtual {v0, v4}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setDataPattern(Ljava/lang/String;)V

    .line 468
    iget v3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v3, v3

    iget-wide v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    long-to-float v5, v5

    mul-float/2addr v3, v5

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getTotalSecondsInOneScreen()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v3, v5

    float-to-int v3, v3

    invoke-virtual {v0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setViewLength(I)V

    .line 469
    iget-object v3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 478
    new-instance v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;-><init>()V

    const/16 v3, 0xe10

    .line 479
    invoke-virtual {v0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setTotalSecondsInOneScreen(I)V

    .line 480
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setKeyTickInSecond(I)V

    .line 481
    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setMinTickInSecond(I)V

    .line 482
    invoke-virtual {v0, v4}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setDataPattern(Ljava/lang/String;)V

    .line 483
    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v1, v1

    iget-wide v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    long-to-float v2, v5

    mul-float/2addr v1, v2

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getTotalSecondsInOneScreen()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setViewLength(I)V

    .line 484
    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 494
    new-instance v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;-><init>()V

    const v1, 0x1a5e0

    .line 495
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setTotalSecondsInOneScreen(I)V

    const/16 v1, 0x5460

    .line 496
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setKeyTickInSecond(I)V

    .line 497
    invoke-virtual {v0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setMinTickInSecond(I)V

    .line 498
    invoke-virtual {v0, v4}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setDataPattern(Ljava/lang/String;)V

    .line 499
    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v1, v1

    iget-wide v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    long-to-float v2, v2

    mul-float/2addr v1, v2

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getTotalSecondsInOneScreen()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setViewLength(I)V

    .line 500
    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    const/4 v2, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 502
    new-instance v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;-><init>()V

    const v1, 0x7e900

    .line 503
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setTotalSecondsInOneScreen(I)V

    const v1, 0x15180

    .line 504
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setKeyTickInSecond(I)V

    const/16 v1, 0x1c20

    .line 505
    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setMinTickInSecond(I)V

    .line 506
    const-string v1, "MM.dd"

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setDataPattern(Ljava/lang/String;)V

    .line 508
    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v1, v1

    iget-wide v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    long-to-float v2, v2

    mul-float/2addr v1, v2

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getTotalSecondsInOneScreen()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->setViewLength(I)V

    .line 509
    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionCount:I

    return-void
.end method

.method private locationVideo()J
    .locals 10

    .line 1010
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    const-wide/16 v1, -0x1

    if-nez v0, :cond_0

    return-wide v1

    .line 1012
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x0

    :cond_1
    add-int/lit8 v4, v0, -0x1

    if-ge v3, v4, :cond_2

    .line 1014
    iget-object v4, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;

    invoke-virtual {v4}, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->getEndTimeInMillisecond()J

    move-result-wide v4

    .line 1015
    iget-object v6, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    add-int/lit8 v3, v3, 0x1

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;

    invoke-virtual {v6}, Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;->getStartTimeInMillisecond()J

    move-result-wide v6

    .line 1016
    iget-wide v8, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    cmp-long v4, v8, v4

    if-lez v4, :cond_1

    cmp-long v4, v8, v6

    if-gez v4, :cond_1

    return-wide v6

    :cond_2
    return-wide v1
.end method

.method private measureWidth(I)I
    .locals 10

    .line 571
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 572
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 573
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getSuggestedMinimumWidth()I

    move-result v1

    const/high16 v2, -0x80000000

    if-eq v0, v2, :cond_0

    const/high16 v2, 0x40000000    # 2.0f

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 577
    :cond_0
    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    add-int/2addr v1, p1

    int-to-float v2, p1

    .line 578
    iget-wide v3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    long-to-float v3, v3

    div-float/2addr v2, v3

    iput v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    .line 579
    iget-object v3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

    if-eqz v3, :cond_1

    .line 580
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenLeftTimeInMillisecond()J

    move-result-wide v4

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenRightTimeInMillisecond()J

    move-result-wide v6

    iget-wide v8, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    invoke-interface/range {v3 .. v9}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;->onBarScaled(JJJ)V

    .line 586
    :cond_1
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "measureMode:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "measureSize:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " result"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "measureWidth"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private resetToStandardWidth()V
    .locals 3

    const/4 v0, 0x3

    .line 515
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 516
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 517
    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 518
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public checkVideo(Z)V
    .locals 0

    .line 1003
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->readyCheck:Z

    return-void
.end method

.method public closeMove()V
    .locals 1

    const/4 v0, 0x0

    .line 985
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveFlag:Z

    const/4 v0, 0x0

    .line 986
    iput-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moThread:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;

    return-void
.end method

.method public getCurrentTVideoTimelineTickCriterionIndex()I
    .locals 1

    .line 228
    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    return v0
.end method

.method public getCurrentTimeInMillisecond()J
    .locals 2

    .line 522
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    return-wide v0
.end method

.method public getIdTag()I
    .locals 1

    .line 1052
    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->idTag:I

    return v0
.end method

.method public getMostLeftTimeInMillisecond()J
    .locals 2

    .line 173
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    return-wide v0
.end method

.method public getMostRightTimeInMillisecond()J
    .locals 2

    .line 181
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostRightTimeInMillisecond:J

    return-wide v0
.end method

.method public getRecordDataExistTimeClipsList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;",
            ">;"
        }
    .end annotation

    .line 164
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    return-object v0
.end method

.method public getScreenLeftTimeInMillisecond()J
    .locals 4

    .line 189
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getCurrentTimeInMillisecond()J

    move-result-wide v0

    iget v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    div-float/2addr v2, v3

    float-to-long v2, v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenLeftTimeInMillisecond:J

    return-wide v0
.end method

.method public getScreenRightTimeInMillisecond()J
    .locals 4

    .line 195
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getCurrentTimeInMillisecond()J

    move-result-wide v0

    iget v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v2, v2

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float/2addr v2, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    div-float/2addr v2, v3

    float-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenRightTimeInMillisecond:J

    return-wide v0
.end method

.method public initTimebarLengthAndPosition(JJJ)V
    .locals 0

    .line 219
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    .line 220
    iput-wide p3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostRightTimeInMillisecond:J

    .line 221
    iput-wide p5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    sub-long/2addr p3, p1

    const-wide/16 p1, 0x3e8

    .line 222
    div-long/2addr p3, p1

    iput-wide p3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    .line 223
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->initTVideoTimelineTickCriterionMap()V

    .line 224
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->resetToStandardWidth()V

    return-void
.end method

.method public isMoveing()Z
    .locals 1

    .line 990
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveFlag:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 602
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 611
    const-string v0, "onDraw"

    invoke-static {v0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 613
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget-wide v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    long-to-float v1, v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    .line 616
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    const/16 v1, 0xf

    .line 617
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v0

    div-int/lit16 v0, v0, 0x3e8

    iput v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->zoneOffsetInSeconds:I

    .line 618
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v1, v1

    iget v4, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    div-float/2addr v1, v4

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getMinTickInSecond()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    float-to-long v0, v0

    .line 619
    iget-wide v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    div-long/2addr v5, v2

    long-to-float v5, v5

    iget v6, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    int-to-float v6, v6

    iget v7, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    div-float/2addr v6, v7

    div-float/2addr v6, v4

    add-float/2addr v5, v6

    iget-object v4, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v6, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v4}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getMinTickInSecond()I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v5, v4

    float-to-long v4, v5

    .line 621
    iget v6, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->zoneOffsetInSeconds:I

    int-to-long v7, v6

    add-long/2addr v0, v7

    int-to-long v6, v6

    add-long/2addr v4, v6

    :goto_0
    cmp-long v6, v0, v4

    if-gtz v6, :cond_1

    .line 626
    iget-object v6, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v7, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v6}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getMinTickInSecond()I

    move-result v6

    int-to-long v6, v6

    rem-long v6, v0, v6

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-nez v6, :cond_0

    .line 627
    iget v4, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->zoneOffsetInSeconds:I

    int-to-long v4, v4

    sub-long/2addr v0, v4

    iput-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->firstTickToSeeInSecondUTC:J

    goto :goto_1

    :cond_0
    const-wide/16 v6, 0x1

    add-long/2addr v0, v6

    goto :goto_0

    .line 635
    :cond_1
    :goto_1
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->drawTick(Landroid/graphics/Canvas;)V

    .line 638
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->drawRecord(Landroid/graphics/Canvas;)V

    .line 642
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->drawmiddleCursor(Landroid/graphics/Canvas;)V

    .line 644
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    iget-wide v4, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    sub-long/2addr v0, v4

    div-long/2addr v0, v2

    long-to-float p1, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    mul-float/2addr p1, v0

    const/4 v0, 0x0

    sub-float/2addr v0, p1

    float-to-int p1, v0

    .line 645
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getTop()I

    move-result v0

    .line 646
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v1

    iget-wide v4, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    iget-wide v6, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    sub-long/2addr v4, v6

    div-long/2addr v4, v2

    long-to-float v2, v4

    iget v3, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->pixelsPerSecond:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    sub-int/2addr v1, v2

    .line 647
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getTop()I

    move-result v2

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    .line 644
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->layout(IIII)V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 2

    .line 559
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "changed:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " left:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " top:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " right:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " bottom:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 566
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 7

    .line 533
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 534
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/high16 v1, -0x80000000

    if-ne v0, v1, :cond_0

    .line 536
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getContext()Landroid/content/Context;

    move-result-object p2

    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->VIEW_HEIGHT_IN_DP:I

    int-to-float v0, v0

    invoke-static {p2, v0}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->VIEW_HEIGHT:I

    goto :goto_0

    .line 538
    :cond_0
    iput p2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->VIEW_HEIGHT:I

    .line 541
    :goto_0
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->measureWidth(I)I

    move-result p1

    iget p2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->VIEW_HEIGHT:I

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setMeasuredDimension(II)V

    .line 543
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

    if-eqz v0, :cond_1

    const/4 p1, 0x0

    .line 544
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 545
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenLeftTimeInMillisecond()J

    move-result-wide v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenRightTimeInMillisecond()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    invoke-interface/range {v0 .. v6}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;->onBarScaleFinish(JJJ)V

    :cond_1
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 1

    .line 553
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 554
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, " w:"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " h:"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " oldw:"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "onSizeChanged"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 17

    move-object/from16 v0, p0

    .line 775
    iget-object v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    move-object/from16 v2, p1

    invoke-virtual {v1, v2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 777
    iget-object v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v1}, Landroid/view/ScaleGestureDetector;->isInProgress()Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    return v3

    .line 780
    :cond_0
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const/4 v4, 0x2

    if-eqz v1, :cond_b

    const-wide/16 v5, 0x3e8

    const/4 v7, 0x0

    if-eq v1, v3, :cond_8

    if-eq v1, v4, :cond_4

    const/4 v2, 0x3

    if-eq v1, v2, :cond_2

    const/4 v2, 0x5

    if-eq v1, v2, :cond_1

    goto/16 :goto_0

    .line 797
    :cond_1
    iput v4, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mode:I

    goto/16 :goto_0

    .line 836
    :cond_2
    iget-wide v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastcurrentTimeInMillisecond:J

    iput-wide v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    .line 837
    iget-boolean v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastCheckState:Z

    iput-boolean v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->checkVideo:Z

    .line 838
    iget-object v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarMoveListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    if-eqz v8, :cond_3

    .line 839
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenLeftTimeInMillisecond()J

    move-result-wide v9

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenRightTimeInMillisecond()J

    move-result-wide v11

    iget-wide v13, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    invoke-interface/range {v8 .. v14}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;->onBarMove(JJJ)V

    .line 841
    :cond_3
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->invalidate()V

    .line 847
    iput v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mode:I

    goto/16 :goto_0

    .line 800
    :cond_4
    iget v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mode:I

    if-ne v1, v3, :cond_d

    iget-boolean v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mDrag:Z

    if-eqz v1, :cond_d

    .line 801
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v4, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastX:F

    sub-float/2addr v1, v4

    float-to-int v1, v1

    if-nez v1, :cond_5

    return v7

    .line 805
    :cond_5
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getTop()I

    move-result v4

    .line 806
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "  dx"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " left"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLeft()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " right"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLeft()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "*****onTouchEvent"

    invoke-static {v9, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 807
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLeft()I

    move-result v8

    add-int/2addr v8, v1

    .line 808
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v1

    add-int/2addr v1, v8

    if-ltz v8, :cond_6

    .line 812
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v1

    move v8, v7

    .line 815
    :cond_6
    iget v9, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    if-ge v1, v9, :cond_7

    .line 817
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v1

    sub-int v8, v9, v1

    move v1, v9

    .line 819
    :cond_7
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getHeight()I

    move-result v9

    add-int/2addr v9, v4

    invoke-virtual {v0, v8, v4, v1, v9}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->layout(IIII)V

    .line 820
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->invalidate()V

    .line 822
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastX:F

    .line 823
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastY:F

    sub-int/2addr v7, v8

    .line 826
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v1

    iget v2, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    sub-int/2addr v1, v2

    .line 827
    iget-wide v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    int-to-long v10, v7

    iget-wide v12, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    mul-long/2addr v10, v12

    mul-long/2addr v10, v5

    int-to-long v1, v1

    div-long/2addr v10, v1

    add-long/2addr v8, v10

    iput-wide v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    .line 829
    iget-object v10, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarMoveListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    if-eqz v10, :cond_d

    .line 830
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenLeftTimeInMillisecond()J

    move-result-wide v11

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getScreenRightTimeInMillisecond()J

    move-result-wide v13

    iget-wide v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    move-wide v15, v1

    invoke-interface/range {v10 .. v16}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;->onBarMove(JJJ)V

    goto :goto_0

    .line 850
    :cond_8
    iget v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mode:I

    if-ne v1, v3, :cond_a

    .line 851
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLeft()I

    move-result v1

    rsub-int/lit8 v1, v1, 0x0

    .line 852
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v2

    iget v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    sub-int/2addr v2, v8

    .line 853
    iget-wide v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    int-to-long v10, v1

    iget-wide v12, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->WHOLE_TIMEBAR_TOTAL_SECONDS:J

    mul-long/2addr v10, v12

    mul-long/2addr v10, v5

    int-to-long v1, v2

    div-long/2addr v10, v1

    add-long/2addr v8, v10

    iput-wide v8, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    .line 855
    iget-object v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 856
    iget-object v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 857
    :cond_9
    iget-object v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->handler:Landroid/os/Handler;

    const-wide/16 v5, 0x44c

    invoke-virtual {v1, v4, v5, v6}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 865
    :cond_a
    iput v7, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mode:I

    goto :goto_0

    .line 783
    :cond_b
    iget-object v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 784
    iget-object v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->handler:Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 787
    :cond_c
    iget-boolean v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveFlag:Z

    iput-boolean v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastMoveState:Z

    .line 788
    iget-boolean v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->checkVideo:Z

    iput-boolean v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastCheckState:Z

    .line 789
    iget-boolean v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->readyCheck:Z

    iput-boolean v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->checkVideo:Z

    .line 790
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->closeMove()V

    .line 791
    iget-wide v4, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    iput-wide v4, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastcurrentTimeInMillisecond:J

    .line 792
    iput v3, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mode:I

    .line 793
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iput v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastX:F

    .line 794
    invoke-virtual {v2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    iput v1, v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->lastY:F

    :cond_d
    :goto_0
    return v3
.end method

.method public openMove()V
    .locals 2

    .line 976
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveIng:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    .line 977
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveFlag:Z

    const/4 v0, 0x0

    .line 978
    iput-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moThread:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;

    .line 979
    new-instance v1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;

    invoke-direct {v1, p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;-><init>(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$1;)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moThread:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;

    .line 980
    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$MoveThread;->start()V

    :cond_0
    return-void
.end method

.method public recycle()V
    .locals 2

    .line 1036
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->closeMove()V

    .line 1037
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1038
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1039
    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    .line 1041
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsListMap:Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 1042
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1043
    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsListMap:Ljava/util/Map;

    .line 1045
    :cond_1
    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarMoveListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    .line 1046
    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

    .line 1047
    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarPaint:Landroid/graphics/Paint;

    .line 1048
    iput-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->scaleGestureDetector:Landroid/view/ScaleGestureDetector;

    return-void
.end method

.method public scaleByPressingButton(Z)V
    .locals 3

    .line 876
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getCurrentTVideoTimelineTickCriterionIndex()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result v0

    .line 878
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    sub-int/2addr v1, v2

    const/4 v2, 0x1

    if-ne v1, v0, :cond_3

    if-eqz p1, :cond_1

    .line 882
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getCurrentTVideoTimelineTickCriterionIndex()I

    move-result p1

    sub-int/2addr p1, v2

    .line 883
    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMIN:I

    if-lt p1, v0, :cond_8

    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMAX:I

    if-le p1, v0, :cond_0

    goto/16 :goto_0

    .line 886
    :cond_0
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 887
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 888
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 890
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 891
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 892
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 895
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getCurrentTVideoTimelineTickCriterionIndex()I

    move-result p1

    add-int/2addr p1, v2

    .line 897
    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMAX:I

    if-gt p1, v0, :cond_8

    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionCount:I

    if-lt p1, v0, :cond_2

    goto/16 :goto_0

    .line 900
    :cond_2
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 901
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 902
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 904
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 905
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 906
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_3
    if-le v1, v0, :cond_6

    if-eqz p1, :cond_5

    .line 913
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getCurrentTVideoTimelineTickCriterionIndex()I

    move-result p1

    sub-int/2addr p1, v2

    if-gez p1, :cond_4

    goto :goto_0

    .line 917
    :cond_4
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 918
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 919
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 921
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 922
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 923
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 926
    :cond_5
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getCurrentTVideoTimelineTickCriterionIndex()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 927
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 929
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 930
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 931
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_6
    if-eqz p1, :cond_7

    .line 937
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getCurrentTVideoTimelineTickCriterionIndex()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 938
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 940
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 941
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 942
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 946
    :cond_7
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getCurrentTVideoTimelineTickCriterionIndex()I

    move-result p1

    add-int/2addr p1, v2

    .line 947
    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionCount:I

    if-lt p1, v0, :cond_9

    :cond_8
    :goto_0
    return-void

    .line 950
    :cond_9
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 952
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 953
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 955
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 956
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 957
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public scaleTimebarByFactor(FZ)V
    .locals 5

    .line 324
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getWidth()I

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->screenWidth:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int p1, v0

    .line 326
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMIN:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result v0

    if-gt p1, v0, :cond_9

    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    iget v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMAX:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result v0

    if-ge p1, v0, :cond_0

    goto/16 :goto_1

    .line 329
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result v0

    const/4 v2, 0x1

    if-le p1, v0, :cond_1

    .line 330
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 331
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 332
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

    if-eqz v0, :cond_7

    .line 333
    invoke-interface {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;->onOnBarScaledMode(I)V

    goto/16 :goto_0

    .line 336
    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result v0

    if-ge p1, v0, :cond_2

    int-to-float v0, p1

    .line 337
    invoke-direct {p0, v1, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getAverageWidthForTwoCriterion(II)F

    move-result v3

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_2

    .line 338
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 339
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

    if-eqz v0, :cond_7

    .line 340
    invoke-interface {v0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;->onOnBarScaledMode(I)V

    goto/16 :goto_0

    :cond_2
    int-to-float v0, p1

    .line 343
    invoke-direct {p0, v1, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getAverageWidthForTwoCriterion(II)F

    move-result v1

    cmpg-float v1, v0, v1

    const/4 v3, 0x2

    if-gez v1, :cond_3

    .line 344
    invoke-direct {p0, v2, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getAverageWidthForTwoCriterion(II)F

    move-result v1

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_3

    .line 345
    invoke-virtual {p0, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 346
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

    if-eqz v0, :cond_7

    .line 347
    invoke-interface {v0, v2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;->onOnBarScaledMode(I)V

    goto/16 :goto_0

    .line 350
    :cond_3
    invoke-direct {p0, v2, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getAverageWidthForTwoCriterion(II)F

    move-result v1

    cmpg-float v1, v0, v1

    const/4 v4, 0x3

    if-gez v1, :cond_4

    .line 351
    invoke-direct {p0, v3, v4}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getAverageWidthForTwoCriterion(II)F

    move-result v1

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_4

    .line 352
    invoke-virtual {p0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 353
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

    if-eqz v0, :cond_7

    .line 354
    invoke-interface {v0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;->onOnBarScaledMode(I)V

    goto :goto_0

    .line 357
    :cond_4
    invoke-direct {p0, v3, v4}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getAverageWidthForTwoCriterion(II)F

    move-result v1

    cmpg-float v1, v0, v1

    const/4 v3, 0x4

    if-gez v1, :cond_5

    .line 358
    invoke-direct {p0, v4, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getAverageWidthForTwoCriterion(II)F

    move-result v1

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_5

    .line 359
    invoke-virtual {p0, v4}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 360
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

    if-eqz v0, :cond_7

    .line 361
    invoke-interface {v0, v4}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;->onOnBarScaledMode(I)V

    goto :goto_0

    .line 364
    :cond_5
    invoke-direct {p0, v4, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getAverageWidthForTwoCriterion(II)F

    move-result v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_6

    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    .line 365
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result v0

    if-lt p1, v0, :cond_6

    .line 366
    invoke-virtual {p0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 367
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

    if-eqz v0, :cond_7

    .line 368
    invoke-interface {v0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;->onOnBarScaledMode(I)V

    goto :goto_0

    .line 371
    :cond_6
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result v0

    if-ge p1, v0, :cond_7

    .line 372
    invoke-virtual {p0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 373
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 374
    iget-object v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

    if-eqz v0, :cond_7

    .line 375
    invoke-interface {v0, v3}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;->onOnBarScaledMode(I)V

    :cond_7
    :goto_0
    if-eqz p2, :cond_8

    .line 381
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 385
    :cond_8
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    .line 386
    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 387
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9
    :goto_1
    return-void
.end method

.method public setCurrentTVideoTimelineTickCriterionIndex(I)V
    .locals 0

    .line 232
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    return-void
.end method

.method public setCurrentTimeInMillisecond(J)V
    .locals 0

    .line 526
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTimeInMillisecond:J

    .line 527
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->invalidate()V

    return-void
.end method

.method public setDrag(Z)V
    .locals 0

    .line 1061
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mDrag:Z

    return-void
.end method

.method public setIdTag(I)V
    .locals 0

    .line 1056
    iput p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->idTag:I

    return-void
.end method

.method public setMiddleCursorVisible(Z)V
    .locals 0

    .line 596
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->middleCursorVisible:Z

    .line 597
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->invalidate()V

    return-void
.end method

.method public setMode(I)V
    .locals 2

    .line 392
    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMIN:I

    if-lt p1, v0, :cond_6

    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->ZOOMMAX:I

    if-gt p1, v0, :cond_6

    iget v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->currentTVideoTimelineTickCriterionIndex:I

    if-ne p1, v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_5

    if-eq p1, v0, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_3

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    const/4 v1, 0x4

    if-eq p1, v1, :cond_1

    goto/16 :goto_0

    .line 429
    :cond_1
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 430
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 431
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 432
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 433
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 434
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 421
    :cond_2
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 422
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 423
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 424
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 425
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 426
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 413
    :cond_3
    invoke-virtual {p0, v1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 414
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 415
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 416
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 417
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 418
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    .line 405
    :cond_4
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 406
    iget-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 407
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 408
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 409
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 410
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_5
    const/4 p1, 0x0

    .line 397
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setCurrentTVideoTimelineTickCriterionIndex(I)V

    .line 398
    iget-object v1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->timebarTickCriterionMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimelineTickCriterion;->getViewLength()I

    move-result p1

    .line 399
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->justScaledByPressingButton:Z

    .line 400
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 401
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 402
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    :goto_0
    return-void
.end method

.method public setMostLeftTimeInMillisecond(J)V
    .locals 0

    .line 177
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostLeftTimeInMillisecond:J

    return-void
.end method

.method public setMostRightTimeInMillisecond(J)V
    .locals 0

    .line 185
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mostRightTimeInMillisecond:J

    return-void
.end method

.method public setMoveFlag(Z)V
    .locals 0

    .line 994
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->moveFlag:Z

    return-void
.end method

.method public setOnBarMoveListener(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;)V
    .locals 0

    .line 968
    iput-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarMoveListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarMoveListener;

    return-void
.end method

.method public setOnBarScaledListener(Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;)V
    .locals 0

    .line 972
    iput-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->mOnBarScaledListener:Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline$OnBarScaledListener;

    return-void
.end method

.method public setRecordDataExistTimeClipsList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/timeline/video/TRecordDataExistTimeSection;",
            ">;)V"
        }
    .end annotation

    .line 168
    iput-object p1, p0, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->recordDataExistTimeClipsList:Ljava/util/List;

    .line 169
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/timeline/video/TVideoTimeline;->arrangeRecordDataExistTimeClipsIntoMap(Ljava/util/List;)V

    return-void
.end method
