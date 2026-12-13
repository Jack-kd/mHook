.class Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "RxCobwebView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxCobwebView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "GestureListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxCobwebView;


# direct methods
.method private constructor <init>(Lcom/tamsiree/rxui/view/RxCobwebView;)V
    .locals 0

    .line 499
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/tamsiree/rxui/view/RxCobwebView;Lcom/tamsiree/rxui/view/RxCobwebView$1;)V
    .locals 0

    .line 499
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;-><init>(Lcom/tamsiree/rxui/view/RxCobwebView;)V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 502
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$100(Lcom/tamsiree/rxui/view/RxCobwebView;)Landroid/widget/Scroller;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Scroller;->isFinished()Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 503
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$100(Lcom/tamsiree/rxui/view/RxCobwebView;)Landroid/widget/Scroller;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/widget/Scroller;->forceFinished(Z)V

    :cond_0
    return v0
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 11

    .line 510
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 511
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$202(Lcom/tamsiree/rxui/view/RxCobwebView;F)F

    .line 512
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$100(Lcom/tamsiree/rxui/view/RxCobwebView;)Landroid/widget/Scroller;

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v2, v0

    float-to-int v4, p3

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    .line 516
    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$300(Lcom/tamsiree/rxui/view/RxCobwebView;)D

    move-result-wide v5

    neg-double v5, v5

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-double v7, v0

    add-double/2addr v5, v7

    double-to-int v6, v5

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    .line 517
    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$300(Lcom/tamsiree/rxui/view/RxCobwebView;)D

    move-result-wide v7

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-double v9, v0

    add-double/2addr v7, v9

    double-to-int v7, v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    .line 512
    invoke-virtual/range {v1 .. v9}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    goto :goto_0

    .line 520
    :cond_0
    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 521
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$202(Lcom/tamsiree/rxui/view/RxCobwebView;F)F

    .line 522
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$100(Lcom/tamsiree/rxui/view/RxCobwebView;)Landroid/widget/Scroller;

    move-result-object v1

    .line 523
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v3, v0

    float-to-int v5, p4

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    .line 528
    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$300(Lcom/tamsiree/rxui/view/RxCobwebView;)D

    move-result-wide v6

    neg-double v6, v6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-double v8, v0

    add-double/2addr v6, v8

    double-to-int v8, v6

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    .line 529
    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$300(Lcom/tamsiree/rxui/view/RxCobwebView;)D

    move-result-wide v6

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-double v9, v0

    add-double/2addr v6, v9

    double-to-int v9, v6

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 522
    invoke-virtual/range {v1 .. v9}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    .line 531
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxCobwebView;->invalidate()V

    .line 532
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result p1

    return p1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 6

    .line 537
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$400(Lcom/tamsiree/rxui/view/RxCobwebView;)D

    move-result-wide v0

    .line 538
    new-instance v2, Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    sub-float/2addr v3, p3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    sub-float/2addr v4, p4

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v3, Landroid/graphics/PointF;

    .line 539
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$500(Lcom/tamsiree/rxui/view/RxCobwebView;)Landroid/graphics/PointF;

    move-result-object v4

    .line 538
    invoke-static {v2, v3, v4}, Lcom/tamsiree/rxui/view/RxRotateTool;->getRotateAngle(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    move-result-wide v2

    add-double/2addr v0, v2

    .line 541
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-static {v4, v0, v1}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$600(Lcom/tamsiree/rxui/view/RxCobwebView;D)V

    .line 542
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxCobwebView$GestureListener;->this$0:Lcom/tamsiree/rxui/view/RxCobwebView;

    invoke-static {v0, v2, v3}, Lcom/tamsiree/rxui/view/RxCobwebView;->access$702(Lcom/tamsiree/rxui/view/RxCobwebView;D)D

    .line 543
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result p1

    return p1
.end method
