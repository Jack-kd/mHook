.class public Lcom/tamsiree/rxui/view/RxRotateTool;
.super Ljava/lang/Object;
.source "RxRotateTool.java"


# static fields
.field public static final CIRCLE_ANGLE:D = 6.283185307179586


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getAngle(Landroid/graphics/PointF;Landroid/graphics/PointF;)D
    .locals 2

    .line 24
    iget v0, p0, Landroid/graphics/PointF;->x:F

    iget v1, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    .line 25
    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget p0, p0, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, p0

    div-float/2addr p1, v0

    float-to-double p0, p1

    .line 26
    invoke-static {p0, p1}, Ljava/lang/Math;->atan(D)D

    move-result-wide p0

    .line 27
    invoke-static {p0, p1}, Lcom/tamsiree/rxui/view/RxRotateTool;->getNormalizedAngle(D)D

    move-result-wide p0

    return-wide p0
.end method

.method public static getNormalizedAngle(D)D
    .locals 3

    :goto_0
    const-wide/16 v0, 0x0

    cmpg-double v0, p0, v0

    const-wide v1, 0x401921fb54442d18L    # 6.283185307179586

    if-gez v0, :cond_0

    add-double/2addr p0, v1

    goto :goto_0

    :cond_0
    rem-double/2addr p0, v1

    return-wide p0
.end method

.method public static getQuadrant(Landroid/graphics/PointF;Landroid/graphics/PointF;)I
    .locals 2

    .line 31
    iget v0, p0, Landroid/graphics/PointF;->x:F

    .line 32
    iget p0, p0, Landroid/graphics/PointF;->y:F

    .line 33
    iget v1, p1, Landroid/graphics/PointF;->x:F

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    .line 34
    iget v0, p1, Landroid/graphics/PointF;->y:F

    cmpl-float v0, p0, v0

    if-lez v0, :cond_0

    const/4 p0, 0x4

    return p0

    .line 36
    :cond_0
    iget p1, p1, Landroid/graphics/PointF;->y:F

    cmpg-float p0, p0, p1

    if-gez p0, :cond_3

    const/4 p0, 0x1

    return p0

    .line 39
    :cond_1
    iget v1, p1, Landroid/graphics/PointF;->x:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3

    .line 40
    iget v0, p1, Landroid/graphics/PointF;->y:F

    cmpl-float v0, p0, v0

    if-lez v0, :cond_2

    const/4 p0, 0x3

    return p0

    .line 42
    :cond_2
    iget p1, p1, Landroid/graphics/PointF;->y:F

    cmpg-float p0, p0, p1

    if-gez p0, :cond_3

    const/4 p0, 0x2

    return p0

    :cond_3
    const/4 p0, -0x1

    return p0
.end method

.method public static getRotateAngle(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)D
    .locals 4

    .line 12
    invoke-static {p0, p2}, Lcom/tamsiree/rxui/view/RxRotateTool;->getQuadrant(Landroid/graphics/PointF;Landroid/graphics/PointF;)I

    move-result v0

    .line 13
    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/RxRotateTool;->getQuadrant(Landroid/graphics/PointF;Landroid/graphics/PointF;)I

    move-result v1

    .line 14
    invoke-static {p0, p2}, Lcom/tamsiree/rxui/view/RxRotateTool;->getAngle(Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    move-result-wide v2

    .line 15
    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/RxRotateTool;->getAngle(Landroid/graphics/PointF;Landroid/graphics/PointF;)D

    move-result-wide p0

    if-ne v0, v1, :cond_0

    sub-double/2addr v2, p0

    return-wide v2

    :cond_0
    const-wide/16 p0, 0x0

    return-wide p0
.end method
