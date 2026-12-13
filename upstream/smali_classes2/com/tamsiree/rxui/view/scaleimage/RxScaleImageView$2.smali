.class Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "RxScaleImageView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->setGestureDetector(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;)V
    .locals 0

    .line 514
    iput-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDoubleTap(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 536
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1400(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 539
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->val$context:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1500(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/content/Context;)V

    .line 540
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 543
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    new-instance v2, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-static {v0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1702(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 544
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    new-instance v2, Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;

    move-result-object v3

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-static {v0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1802(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 545
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)F

    move-result v2

    invoke-static {v0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1902(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;F)F

    .line 546
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$2002(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Z)Z

    .line 547
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$902(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Z)Z

    .line 548
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$2102(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;F)F

    .line 549
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$2202(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 550
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    new-instance v1, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {v1, v2, p1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-static {v0, v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$2302(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 551
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$2200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$2200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$2402(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;)Landroid/graphics/PointF;

    .line 552
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$2502(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Z)Z

    return v0

    .line 557
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    new-instance v2, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->viewToSourceCoord(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v2

    new-instance v3, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {v3, v4, p1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-static {v0, v2, v3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$2600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    return v1

    .line 561
    :cond_1
    invoke-super {p0, p1}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onDoubleTapEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 3

    .line 518
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$600(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$700(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;

    move-result-object v0

    if-eqz v0, :cond_2

    if-eqz p1, :cond_2

    if-eqz p2, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x42480000    # 50.0f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    :cond_0
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x43fa0000    # 500.0f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_1

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    :cond_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$900(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 519
    new-instance p1, Landroid/graphics/PointF;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;

    move-result-object p2

    iget p2, p2, Landroid/graphics/PointF;->x:F

    const/high16 v0, 0x3e800000    # 0.25f

    mul-float/2addr p3, v0

    add-float/2addr p2, p3

    iget-object p3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$800(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)Landroid/graphics/PointF;

    move-result-object p3

    iget p3, p3, Landroid/graphics/PointF;->y:F

    mul-float/2addr p4, v0

    add-float/2addr p3, p4

    invoke-direct {p1, p2, p3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 520
    iget-object p2, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getWidth()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    iget p3, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr p2, p3

    iget-object p3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)F

    move-result p3

    div-float/2addr p2, p3

    .line 521
    iget-object p3, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->getHeight()I

    move-result p3

    div-int/lit8 p3, p3, 0x2

    int-to-float p3, p3

    iget p1, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr p3, p1

    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->access$1000(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;)F

    move-result p1

    div-float/2addr p3, p1

    .line 522
    new-instance p1, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    iget-object p4, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, p2, p3}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 p2, 0x0

    invoke-direct {p1, p4, v0, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;-><init>(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;Landroid/graphics/PointF;Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$1;)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->withEasing(I)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    move-result-object p1

    const/4 p3, 0x0

    invoke-static {p1, p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->access$1200(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;Z)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    move-result-object p1

    const/4 p3, 0x3

    invoke-static {p1, p3}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->access$1300(Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;I)Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$AnimationBuilder;->start()V

    return p2

    .line 525
    :cond_2
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/GestureDetector$SimpleOnGestureListener;->onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z

    move-result p1

    return p1
.end method

.method public onSingleTapConfirmed(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 530
    iget-object p1, p0, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView$2;->this$0:Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/scaleimage/RxScaleImageView;->performClick()Z

    const/4 p1, 0x1

    return p1
.end method
