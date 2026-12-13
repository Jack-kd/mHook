.class public abstract Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;
.super Ljava/lang/Object;
.source "RxSeatAirplane.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/GestureDetector$OnGestureListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeatAirplane;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "MoveListerner"
.end annotation


# static fields
.field private static final FLING_MIN_DISTANCE:I = 0x96

.field private static final FLING_MIN_VELOCITY:I = 0x32

.field public static final MOVE_TO_DOWN:I = 0x3

.field public static final MOVE_TO_LEFT:I = 0x0

.field public static final MOVE_TO_RIGHT:I = 0x1

.field public static final MOVE_TO_UP:I = 0x2


# instance fields
.field private isScorllStart:Z

.field private isUpAndDown:Z

.field mGestureDetector:Landroid/view/GestureDetector;

.field startX:F

.field startY:F

.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

.field x1:F

.field x2:F

.field y1:F

.field y2:F


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/RxSeatAirplane;Landroid/app/Activity;)V
    .locals 0

    .line 1411
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->this$0:Lcom/tamsiree/rxui/view/RxSeatAirplane;

    .line 1412
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1403
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isScorllStart:Z

    .line 1404
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isUpAndDown:Z

    const/4 p1, 0x0

    .line 1406
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->x1:F

    .line 1407
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->x2:F

    .line 1408
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->y1:F

    .line 1409
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->y2:F

    .line 1416
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->startX:F

    .line 1417
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->startY:F

    .line 1413
    new-instance p1, Landroid/view/GestureDetector;

    invoke-direct {p1, p2, p0}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->mGestureDetector:Landroid/view/GestureDetector;

    return-void
.end method

.method private endGesture()V
    .locals 1

    const/4 v0, 0x0

    .line 1450
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isScorllStart:Z

    .line 1451
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isUpAndDown:Z

    .line 1453
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->moveOver()V

    return-void
.end method


# virtual methods
.method public abstract Touch(FF)V
.end method

.method public abstract moveDirection(Landroid/view/View;IFF)V
.end method

.method public abstract moveOver()V
.end method

.method public abstract moveUpAndDownDistance(Landroid/view/MotionEvent;II)V
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 6

    .line 1524
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isUpAndDown:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    .line 1526
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sub-float/2addr v0, v2

    const/high16 v2, 0x43160000    # 150.0f

    cmpl-float v0, v0, v2

    const/high16 v3, 0x42480000    # 50.0f

    const/4 v4, 0x0

    if-lez v0, :cond_1

    .line 1527
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v3

    if-lez v0, :cond_1

    .line 1529
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p4

    sub-float/2addr p3, p4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    sub-float/2addr p1, p2

    invoke-virtual {p0, v4, v1, p3, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->moveDirection(Landroid/view/View;IFF)V

    goto :goto_0

    .line 1530
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v5

    sub-float/2addr v0, v5

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    .line 1531
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpl-float p3, p3, v3

    if-lez p3, :cond_2

    .line 1533
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p4

    sub-float/2addr p3, p4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr p2, p1

    const/4 p1, 0x1

    invoke-virtual {p0, v4, p1, p3, p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->moveDirection(Landroid/view/View;IFF)V

    goto :goto_0

    .line 1534
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    sub-float/2addr p3, v0

    cmpl-float p3, p3, v2

    const/4 v0, 0x0

    if-lez p3, :cond_3

    .line 1535
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p3

    cmpl-float p3, p3, v3

    if-lez p3, :cond_3

    .line 1537
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    sub-float/2addr p1, p2

    const/4 p2, 0x2

    invoke-virtual {p0, v4, p2, v0, p1}, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->moveDirection(Landroid/view/View;IFF)V

    goto :goto_0

    .line 1540
    :cond_3
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    sub-float/2addr p2, p1

    const/4 p1, 0x3

    invoke-virtual {p0, v4, p1, v0, p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->moveDirection(Landroid/view/View;IFF)V

    :goto_0
    return v1
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 3

    .line 1492
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 1493
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    float-to-int v0, v0

    .line 1494
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isScorllStart:Z

    const/4 v2, 0x1

    if-nez v1, :cond_2

    .line 1495
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p2

    div-float/2addr p1, p2

    const/high16 p2, 0x40000000    # 2.0f

    cmpl-float p1, p1, p2

    const/4 p2, 0x0

    if-lez p1, :cond_0

    .line 1497
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isUpAndDown:Z

    .line 1498
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isScorllStart:Z

    goto :goto_0

    .line 1499
    :cond_0
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p3

    div-float/2addr p1, p3

    const/high16 p3, 0x40400000    # 3.0f

    cmpl-float p1, p1, p3

    if-lez p1, :cond_1

    .line 1501
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isUpAndDown:Z

    .line 1502
    iput-boolean v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isScorllStart:Z

    goto :goto_0

    .line 1504
    :cond_1
    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isScorllStart:Z

    goto :goto_0

    .line 1508
    :cond_2
    iget-boolean p3, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->isUpAndDown:Z

    if-eqz p3, :cond_4

    const/high16 p3, 0x40a00000    # 5.0f

    add-float/2addr p1, p3

    int-to-float p3, v0

    cmpg-float v0, p1, p3

    if-gez v0, :cond_3

    const/4 p1, -0x3

    float-to-int p3, p4

    .line 1511
    invoke-virtual {p0, p2, p1, p3}, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->moveUpAndDownDistance(Landroid/view/MotionEvent;II)V

    goto :goto_0

    :cond_3
    cmpl-float p1, p1, p3

    if-lez p1, :cond_4

    const/4 p1, 0x3

    float-to-int p3, p4

    .line 1513
    invoke-virtual {p0, p2, p1, p3}, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->moveUpAndDownDistance(Landroid/view/MotionEvent;II)V

    :cond_4
    :goto_0
    return v2
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 1422
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 1423
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_0

    .line 1425
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->startX:F

    .line 1426
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->startY:F

    return v0

    .line 1428
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-ne v0, p1, :cond_1

    .line 1429
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->startX:F

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 v1, 0x40a00000    # 5.0f

    cmpg-float p1, p1, v1

    if-gez p1, :cond_1

    .line 1430
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->startY:F

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, v1

    if-gez p1, :cond_1

    .line 1431
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->Touch(FF)V

    return v0

    .line 1439
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    if-eq p1, v0, :cond_2

    goto :goto_0

    .line 1441
    :cond_2
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeatAirplane$MoveListerner;->endGesture()V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method
