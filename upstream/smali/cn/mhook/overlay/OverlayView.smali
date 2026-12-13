.class public Lcn/mhook/overlay/OverlayView;
.super Landroid/view/View;
.source "OverlayView.java"


# static fields
.field private static final BL:I = 0x3

.field private static final BR:I = 0x2

.field private static final MOVE:I = 0x4

.field private static final NONE:I = -0x1

.field private static final TL:I = 0x0

.field private static final TR:I = 0x1


# instance fields
.field private final aimPaint:Landroid/graphics/Paint;

.field private volatile bg:Landroid/graphics/Bitmap;

.field private volatile bgH:I

.field private volatile bgW:I

.field private final cueBallPaint:Landroid/graphics/Paint;

.field private final dimPaint:Landroid/graphics/Paint;

.field private downX:F

.field private downY:F

.field private dragCorner:I

.field private dragPocket:I

.field private dragStart:Landroid/graphics/RectF;

.field private final ghostPaint:Landroid/graphics/Paint;

.field private final handlePaint:Landroid/graphics/Paint;

.field private volatile info:Ljava/lang/String;

.field private lastTX:F

.field private lastTY:F

.field private final lineBestPaint:Landroid/graphics/Paint;

.field private final lineBlockedPaint:Landroid/graphics/Paint;

.field private final linePaint:Landroid/graphics/Paint;

.field private final loupeBgPaint:Landroid/graphics/Paint;

.field private final loupeBmpPaint:Landroid/graphics/Paint;

.field private final loupeCrossPaint:Landroid/graphics/Paint;

.field private final loupeFramePaint:Landroid/graphics/Paint;

.field private onPocketsChanged:Ljava/lang/Runnable;

.field private onRequestExit:Ljava/lang/Runnable;

.field private onTargetPicked:Ljava/lang/Runnable;

.field private pocketEditing:Z

.field private final pocketHiPaint:Landroid/graphics/Paint;

.field private final pocketPaint:Landroid/graphics/Paint;

.field private pocketStart:[F

.field private pockets:[F

.field private roi:Landroid/graphics/RectF;

.field private roiEditing:Z

.field private final roiPaint:Landroid/graphics/Paint;

.field private showLoupe:Z

.field private volatile spec:Lcn/mhook/overlay/LineDetector$Spec;

.field private volatile targetManual:Z

.field private final targetPaint:Landroid/graphics/Paint;

.field private targetPicking:Z

.field private volatile targetR:F

.field private volatile targetX:F

.field private volatile targetY:F

.field private final textPaint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 19

    move-object/from16 v0, p0

    .line 82
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 27
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, v0, Lcn/mhook/overlay/OverlayView;->pocketPaint:Landroid/graphics/Paint;

    .line 28
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, v0, Lcn/mhook/overlay/OverlayView;->pocketHiPaint:Landroid/graphics/Paint;

    .line 29
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, v0, Lcn/mhook/overlay/OverlayView;->linePaint:Landroid/graphics/Paint;

    .line 30
    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, v0, Lcn/mhook/overlay/OverlayView;->lineBlockedPaint:Landroid/graphics/Paint;

    .line 31
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v6, v0, Lcn/mhook/overlay/OverlayView;->lineBestPaint:Landroid/graphics/Paint;

    .line 32
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, v0, Lcn/mhook/overlay/OverlayView;->targetPaint:Landroid/graphics/Paint;

    .line 33
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v8, v0, Lcn/mhook/overlay/OverlayView;->ghostPaint:Landroid/graphics/Paint;

    .line 34
    new-instance v9, Landroid/graphics/Paint;

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v9, v0, Lcn/mhook/overlay/OverlayView;->cueBallPaint:Landroid/graphics/Paint;

    .line 35
    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v10, v0, Lcn/mhook/overlay/OverlayView;->aimPaint:Landroid/graphics/Paint;

    .line 36
    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v11, v0, Lcn/mhook/overlay/OverlayView;->textPaint:Landroid/graphics/Paint;

    .line 38
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v12, v0, Lcn/mhook/overlay/OverlayView;->roiPaint:Landroid/graphics/Paint;

    .line 39
    new-instance v13, Landroid/graphics/Paint;

    invoke-direct {v13}, Landroid/graphics/Paint;-><init>()V

    iput-object v13, v0, Lcn/mhook/overlay/OverlayView;->dimPaint:Landroid/graphics/Paint;

    .line 40
    new-instance v14, Landroid/graphics/Paint;

    invoke-direct {v14, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v14, v0, Lcn/mhook/overlay/OverlayView;->handlePaint:Landroid/graphics/Paint;

    .line 43
    const-string v15, ""

    iput-object v15, v0, Lcn/mhook/overlay/OverlayView;->info:Ljava/lang/String;

    const/16 v15, 0xc

    .line 46
    new-array v15, v15, [F

    fill-array-data v15, :array_0

    iput-object v15, v0, Lcn/mhook/overlay/OverlayView;->pockets:[F

    const/high16 v15, -0x40800000    # -1.0f

    .line 52
    iput v15, v0, Lcn/mhook/overlay/OverlayView;->targetX:F

    iput v15, v0, Lcn/mhook/overlay/OverlayView;->targetY:F

    const/high16 v15, 0x41a00000    # 20.0f

    .line 53
    iput v15, v0, Lcn/mhook/overlay/OverlayView;->targetR:F

    const/4 v15, -0x1

    .line 57
    iput v15, v0, Lcn/mhook/overlay/OverlayView;->dragPocket:I

    .line 62
    new-instance v2, Landroid/graphics/RectF;

    const v15, 0x3f5c28f6    # 0.86f

    move-object/from16 v16, v14

    const v14, 0x3dcccccd    # 0.1f

    move-object/from16 v17, v13

    const v13, 0x3e3851ec    # 0.18f

    move-object/from16 v18, v12

    const v12, 0x3f666666    # 0.9f

    invoke-direct {v2, v14, v13, v12, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v2, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    const/4 v2, -0x1

    .line 64
    iput v2, v0, Lcn/mhook/overlay/OverlayView;->dragCorner:I

    .line 76
    new-instance v2, Landroid/graphics/Paint;

    const/4 v12, 0x1

    invoke-direct {v2, v12}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lcn/mhook/overlay/OverlayView;->loupeBgPaint:Landroid/graphics/Paint;

    .line 77
    new-instance v13, Landroid/graphics/Paint;

    invoke-direct {v13, v12}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v13, v0, Lcn/mhook/overlay/OverlayView;->loupeFramePaint:Landroid/graphics/Paint;

    .line 78
    new-instance v14, Landroid/graphics/Paint;

    invoke-direct {v14, v12}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v14, v0, Lcn/mhook/overlay/OverlayView;->loupeCrossPaint:Landroid/graphics/Paint;

    .line 79
    new-instance v12, Landroid/graphics/Paint;

    const/4 v15, 0x3

    invoke-direct {v12, v15}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v12, v0, Lcn/mhook/overlay/OverlayView;->loupeBmpPaint:Landroid/graphics/Paint;

    const v12, -0xff198a

    .line 84
    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v15, 0x40a00000    # 5.0f

    .line 85
    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 86
    sget-object v15, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 87
    invoke-virtual {v3, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 88
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, -0x33000001    # -1.3421772E8f

    .line 90
    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 91
    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v3, -0x6600aaab

    .line 92
    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 93
    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v3, -0xd2d3

    .line 94
    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x40e00000    # 7.0f

    .line 95
    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v4, -0x6000

    .line 97
    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 98
    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 99
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v3, -0xd68601

    .line 101
    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x40a00000    # 5.0f

    .line 102
    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 103
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 104
    new-instance v3, Landroid/graphics/DashPathEffect;

    const/4 v4, 0x2

    new-array v5, v4, [F

    fill-array-data v5, :array_1

    const/4 v6, 0x0

    invoke-direct {v3, v5, v6}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    const v3, -0xff1b

    .line 106
    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x40a00000    # 5.0f

    .line 107
    invoke-virtual {v9, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 108
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/16 v5, -0x14c5

    .line 110
    invoke-virtual {v10, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 111
    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 112
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 113
    new-instance v3, Landroid/graphics/DashPathEffect;

    new-array v7, v4, [F

    fill-array-data v7, :array_2

    invoke-direct {v3, v7, v6}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v10, v3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    const v3, -0xd000001

    .line 115
    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x42100000    # 36.0f

    .line 116
    invoke-virtual {v11, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    const v3, -0xff4f01

    move-object/from16 v7, v18

    .line 118
    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x40a00000    # 5.0f

    .line 119
    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 120
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 121
    new-instance v3, Landroid/graphics/DashPathEffect;

    new-array v8, v4, [F

    fill-array-data v8, :array_3

    invoke-direct {v3, v8, v6}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    const/high16 v3, 0x66000000

    move-object/from16 v6, v17

    .line 123
    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v3, -0x2a00

    move-object/from16 v6, v16

    .line 124
    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 125
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v3, -0x10000000

    .line 127
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 128
    invoke-virtual {v13, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 129
    invoke-virtual {v13, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 130
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v13, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 131
    invoke-virtual {v14, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40400000    # 3.0f

    .line 132
    invoke-virtual {v14, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v1, 0x0

    .line 134
    invoke-virtual {v0, v4, v1}, Lcn/mhook/overlay/OverlayView;->setLayerType(ILandroid/graphics/Paint;)V

    return-void

    :array_0
    .array-data 4
        0x3e51eb85    # 0.205f
        0x3e5a1cac    # 0.213f
        0x3f4e147b    # 0.805f
        0x3e5a1cac    # 0.213f
        0x3e48b439
        0x3ef33333    # 0.475f
        0x3f4fdf3b    # 0.812f
        0x3ef33333    # 0.475f
        0x3e51eb85    # 0.205f
        0x3f3cac08    # 0.737f
        0x3f4e147b    # 0.805f
        0x3f3cac08    # 0.737f
    .end array-data

    :array_1
    .array-data 4
        0x41400000    # 12.0f
        0x41200000    # 10.0f
    .end array-data

    :array_2
    .array-data 4
        0x41d00000    # 26.0f
        0x41800000    # 16.0f
    .end array-data

    :array_3
    .array-data 4
        0x41900000    # 18.0f
        0x41400000    # 12.0f
    .end array-data
.end method

.method private applySnap(FF)V
    .locals 10

    .line 222
    iget v0, p0, Lcn/mhook/overlay/OverlayView;->targetR:F

    .line 223
    iget-object v1, p0, Lcn/mhook/overlay/OverlayView;->spec:Lcn/mhook/overlay/LineDetector$Spec;

    if-eqz v1, :cond_2

    .line 224
    iget-object v2, v1, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    if-eqz v2, :cond_2

    .line 227
    iget-object v1, v1, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    const-wide v3, 0x41cdcd6500000000L    # 1.0E9

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/overlay/LineDetector$Ball;

    .line 228
    iget v6, v5, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    sub-float/2addr v6, p1

    float-to-double v6, v6

    iget v8, v5, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    sub-float/2addr v8, p2

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    cmpg-double v8, v6, v3

    if-gez v8, :cond_0

    move-object v2, v5

    move-wide v3, v6

    goto :goto_0

    :cond_1
    if-eqz v2, :cond_2

    .line 234
    iget v1, v2, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    float-to-double v5, v1

    const-wide/high16 v7, 0x4010000000000000L    # 4.0

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4054000000000000L    # 80.0

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    cmpg-double v1, v3, v5

    if-gez v1, :cond_2

    .line 235
    iget p1, v2, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    .line 236
    iget p2, v2, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    .line 237
    iget v0, v2, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    .line 240
    :cond_2
    iput p1, p0, Lcn/mhook/overlay/OverlayView;->targetX:F

    .line 241
    iput p2, p0, Lcn/mhook/overlay/OverlayView;->targetY:F

    .line 242
    iput v0, p0, Lcn/mhook/overlay/OverlayView;->targetR:F

    const/4 p1, 0x1

    .line 243
    iput-boolean p1, p0, Lcn/mhook/overlay/OverlayView;->targetManual:Z

    .line 244
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return-void
.end method

.method private blockedBy(FFFFFFF)Z
    .locals 19

    move/from16 v0, p1

    move/from16 v1, p2

    move-object/from16 v2, p0

    .line 571
    iget-object v3, v2, Lcn/mhook/overlay/OverlayView;->spec:Lcn/mhook/overlay/LineDetector$Spec;

    const/4 v4, 0x0

    if-eqz v3, :cond_7

    .line 572
    iget-object v5, v3, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    if-nez v5, :cond_0

    goto/16 :goto_4

    .line 575
    :cond_0
    iget-object v3, v3, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    sub-float v5, p3, v0

    float-to-double v5, v5

    sub-float v7, p4, v1

    float-to-double v7, v7

    mul-double v9, v5, v5

    mul-double v11, v7, v7

    add-double/2addr v9, v11

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    cmpg-double v13, v9, v11

    if-gez v13, :cond_1

    return v4

    .line 581
    :cond_1
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcn/mhook/overlay/LineDetector$Ball;

    .line 582
    iget v14, v13, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    sub-float v14, v14, p6

    float-to-double v14, v14

    move/from16 v16, v4

    iget v4, v13, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    sub-float v4, v4, p7

    move-wide/from16 p3, v11

    float-to-double v11, v4

    invoke-static {v14, v15, v11, v12}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    cmpg-double v4, v11, p3

    if-gez v4, :cond_2

    :goto_1
    goto :goto_2

    .line 585
    :cond_2
    iget v4, v13, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    sub-float/2addr v4, v0

    float-to-double v11, v4

    mul-double/2addr v11, v5

    iget v4, v13, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    sub-float/2addr v4, v1

    float-to-double v14, v4

    mul-double/2addr v14, v7

    add-double/2addr v11, v14

    div-double/2addr v11, v9

    const-wide v14, 0x3fa999999999999aL    # 0.05

    cmpg-double v4, v11, v14

    if-ltz v4, :cond_5

    const-wide v14, 0x3fee666666666666L    # 0.95

    cmpl-double v4, v11, v14

    if-lez v4, :cond_3

    goto :goto_1

    .line 589
    :cond_3
    iget v4, v13, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    float-to-double v14, v4

    move-object v4, v3

    float-to-double v2, v0

    mul-double v17, v11, v5

    add-double v2, v2, v17

    sub-double/2addr v14, v2

    iget v2, v13, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    float-to-double v2, v2

    move-wide/from16 v17, v2

    float-to-double v2, v1

    mul-double/2addr v11, v7

    add-double/2addr v2, v11

    sub-double v2, v17, v2

    invoke-static {v14, v15, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    .line 590
    iget v11, v13, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    add-float v11, p5, v11

    const/high16 v12, 0x40800000    # 4.0f

    sub-float/2addr v11, v12

    float-to-double v11, v11

    cmpg-double v2, v2, v11

    if-gez v2, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    move-object/from16 v2, p0

    move-wide/from16 v11, p3

    move-object v3, v4

    goto :goto_3

    :cond_5
    move-object/from16 v2, p0

    :goto_2
    move-wide/from16 v11, p3

    :goto_3
    move/from16 v4, v16

    goto :goto_0

    :cond_6
    move/from16 v16, v4

    return v16

    :cond_7
    :goto_4
    move/from16 v16, v4

    return v16
.end method

.method private drawLoupe(Landroid/graphics/Canvas;II)V
    .locals 13

    move v1, p2

    int-to-float v1, v1

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, v1

    const/high16 v3, 0x43be0000    # 380.0f

    .line 522
    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    move/from16 v3, p3

    int-to-float v3, v3

    const v4, 0x3cf5c28f    # 0.03f

    mul-float/2addr v4, v3

    .line 526
    iget v5, p0, Lcn/mhook/overlay/OverlayView;->lastTY:F

    sub-float v6, v5, v2

    const/high16 v7, 0x428c0000    # 70.0f

    sub-float/2addr v6, v7

    cmpg-float v8, v6, v4

    if-gez v8, :cond_0

    add-float v6, v5, v7

    :cond_0
    sub-float/2addr v3, v2

    sub-float/2addr v3, v4

    .line 530
    invoke-static {v3, v6}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    sub-float v4, v1, v2

    const/high16 v6, 0x42200000    # 40.0f

    sub-float/2addr v4, v6

    .line 531
    iget v5, p0, Lcn/mhook/overlay/OverlayView;->lastTX:F

    const/high16 v7, 0x40000000    # 2.0f

    div-float v8, v2, v7

    sub-float/2addr v5, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 534
    iget v5, p0, Lcn/mhook/overlay/OverlayView;->bgW:I

    int-to-float v5, v5

    div-float/2addr v5, v1

    .line 535
    iget v1, p0, Lcn/mhook/overlay/OverlayView;->lastTX:F

    mul-float/2addr v1, v5

    iget v9, p0, Lcn/mhook/overlay/OverlayView;->lastTY:F

    mul-float/2addr v9, v5

    const/high16 v10, 0x40c00000    # 6.0f

    div-float v10, v2, v10

    mul-float/2addr v10, v5

    .line 537
    iget v5, p0, Lcn/mhook/overlay/OverlayView;->bgW:I

    int-to-float v5, v5

    iget v11, p0, Lcn/mhook/overlay/OverlayView;->bgH:I

    int-to-float v11, v11

    mul-float/2addr v7, v10

    sub-float/2addr v5, v7

    sub-float/2addr v1, v10

    .line 538
    invoke-static {v5, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v5, 0x0

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float/2addr v11, v7

    sub-float/2addr v9, v10

    .line 539
    invoke-static {v11, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    invoke-static {v5, v9}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 540
    new-instance v9, Landroid/graphics/Rect;

    float-to-int v10, v1

    float-to-int v11, v5

    add-float/2addr v1, v7

    float-to-int v1, v1

    add-float/2addr v5, v7

    float-to-int v5, v5

    invoke-direct {v9, v10, v11, v1, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 541
    new-instance v1, Landroid/graphics/RectF;

    add-float v5, v4, v2

    add-float/2addr v2, v3

    invoke-direct {v1, v4, v3, v5, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 542
    new-instance v7, Landroid/graphics/RectF;

    const/high16 v10, 0x41000000    # 8.0f

    sub-float v11, v4, v10

    sub-float v12, v3, v10

    add-float/2addr v5, v10

    add-float/2addr v2, v10

    invoke-direct {v7, v11, v12, v5, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, p0, Lcn/mhook/overlay/OverlayView;->loupeBgPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x41900000    # 18.0f

    invoke-virtual {p1, v7, v5, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 544
    :try_start_0
    iget-object v2, p0, Lcn/mhook/overlay/OverlayView;->bg:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lcn/mhook/overlay/OverlayView;->loupeBmpPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v9, v1, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 548
    iget-object v2, p0, Lcn/mhook/overlay/OverlayView;->loupeFramePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    add-float v7, v4, v8

    add-float v2, v3, v8

    sub-float v1, v7, v6

    add-float v3, v7, v6

    .line 550
    iget-object v5, p0, Lcn/mhook/overlay/OverlayView;->loupeCrossPaint:Landroid/graphics/Paint;

    move v4, v2

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v0, v2, v6

    add-float v4, v2, v6

    .line 551
    iget-object v5, p0, Lcn/mhook/overlay/OverlayView;->loupeCrossPaint:Landroid/graphics/Paint;

    move v3, v7

    move v2, v0

    move v1, v7

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :catchall_0
    return-void
.end method

.method private outsideRoi(FFFFII)Z
    .locals 7

    .line 557
    iget-object v0, p0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const v1, 0x3cf5c28f    # 0.03f

    sub-float/2addr v0, v1

    int-to-float p5, p5

    mul-float/2addr v0, p5

    iget-object v2, p0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v1

    int-to-float p6, p6

    mul-float/2addr v2, p6

    .line 558
    iget-object v3, p0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, v1

    mul-float/2addr v3, p5

    iget-object p5, p0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget p5, p5, Landroid/graphics/RectF;->bottom:F

    add-float/2addr p5, v1

    mul-float/2addr p5, p6

    const/4 p6, 0x1

    move v1, p6

    :goto_0
    const/16 v4, 0xa

    if-ge v1, v4, :cond_2

    int-to-float v4, v1

    const/high16 v5, 0x41200000    # 10.0f

    div-float/2addr v4, v5

    sub-float v5, p3, p1

    mul-float/2addr v5, v4

    add-float/2addr v5, p1

    sub-float v6, p4, p2

    mul-float/2addr v6, v4

    add-float/2addr v6, p2

    cmpg-float v4, v5, v0

    if-ltz v4, :cond_1

    cmpg-float v4, v6, v2

    if-ltz v4, :cond_1

    cmpl-float v4, v5, v3

    if-gtz v4, :cond_1

    cmpl-float v4, v6, p5

    if-lez v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return p6

    :cond_2
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, 0x0

    .line 153
    iput-object v0, p0, Lcn/mhook/overlay/OverlayView;->spec:Lcn/mhook/overlay/LineDetector$Spec;

    const/high16 v0, -0x40800000    # -1.0f

    .line 154
    iput v0, p0, Lcn/mhook/overlay/OverlayView;->targetX:F

    .line 155
    iput v0, p0, Lcn/mhook/overlay/OverlayView;->targetY:F

    const/4 v0, 0x0

    .line 156
    iput-boolean v0, p0, Lcn/mhook/overlay/OverlayView;->targetManual:Z

    .line 157
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return-void
.end method

.method public hasManualTarget()Z
    .locals 2

    .line 217
    iget-boolean v0, p0, Lcn/mhook/overlay/OverlayView;->targetManual:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcn/mhook/overlay/OverlayView;->targetX:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public isPocketEditing()Z
    .locals 1

    .line 196
    iget-boolean v0, p0, Lcn/mhook/overlay/OverlayView;->pocketEditing:Z

    return v0
.end method

.method public isRoiEditing()Z
    .locals 1

    .line 266
    iget-boolean v0, p0, Lcn/mhook/overlay/OverlayView;->roiEditing:Z

    return v0
.end method

.method public isTargetPicking()Z
    .locals 1

    .line 213
    iget-boolean v0, p0, Lcn/mhook/overlay/OverlayView;->targetPicking:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    .line 424
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 425
    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->getWidth()I

    move-result v8

    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->getHeight()I

    move-result v9

    if-lez v8, :cond_15

    if-gtz v9, :cond_0

    goto/16 :goto_d

    .line 430
    :cond_0
    iget-boolean v1, v0, Lcn/mhook/overlay/OverlayView;->roiEditing:Z

    const/4 v10, 0x0

    const/4 v11, 0x6

    const/4 v12, 0x1

    if-eqz v1, :cond_1

    .line 431
    iget-object v1, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    int-to-float v4, v8

    mul-float v7, v1, v4

    iget-object v1, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    int-to-float v13, v9

    mul-float v3, v1, v13

    iget-object v1, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    mul-float v14, v1, v4

    iget-object v1, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    mul-float v15, v1, v13

    move v5, v3

    const/4 v3, 0x0

    .line 432
    iget-object v6, v0, Lcn/mhook/overlay/OverlayView;->dimPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v16, v5

    .line 433
    iget-object v6, v0, Lcn/mhook/overlay/OverlayView;->dimPaint:Landroid/graphics/Paint;

    move v5, v13

    move v3, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v5, v3

    move v13, v4

    .line 434
    iget-object v6, v0, Lcn/mhook/overlay/OverlayView;->dimPaint:Landroid/graphics/Paint;

    move v4, v7

    move/from16 v3, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 435
    iget-object v6, v0, Lcn/mhook/overlay/OverlayView;->dimPaint:Landroid/graphics/Paint;

    move v4, v13

    move v2, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 436
    iget-object v6, v0, Lcn/mhook/overlay/OverlayView;->roiPaint:Landroid/graphics/Paint;

    move v4, v2

    move v2, v7

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object v13, v1

    const/16 v1, 0x8

    .line 437
    new-array v1, v1, [F

    aput v2, v1, v10

    aput v3, v1, v12

    const/4 v6, 0x2

    aput v4, v1, v6

    const/4 v6, 0x3

    aput v3, v1, v6

    const/4 v3, 0x4

    aput v4, v1, v3

    const/4 v4, 0x5

    aput v5, v1, v4

    aput v2, v1, v11

    const/4 v2, 0x7

    aput v5, v1, v2

    move v2, v10

    :goto_0
    if-ge v2, v3, :cond_2

    mul-int/lit8 v4, v2, 0x2

    .line 439
    aget v5, v1, v4

    add-int/2addr v4, v12

    aget v4, v1, v4

    const/high16 v6, 0x41b00000    # 22.0f

    iget-object v7, v0, Lcn/mhook/overlay/OverlayView;->handlePaint:Landroid/graphics/Paint;

    invoke-virtual {v13, v5, v4, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    move-object/from16 v13, p1

    .line 444
    :cond_2
    iget-object v14, v0, Lcn/mhook/overlay/OverlayView;->spec:Lcn/mhook/overlay/LineDetector$Spec;

    .line 446
    iget-boolean v1, v0, Lcn/mhook/overlay/OverlayView;->targetManual:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    iget v1, v0, Lcn/mhook/overlay/OverlayView;->targetX:F

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_3

    .line 447
    iget v1, v0, Lcn/mhook/overlay/OverlayView;->targetX:F

    .line 448
    iget v3, v0, Lcn/mhook/overlay/OverlayView;->targetY:F

    .line 449
    iget v4, v0, Lcn/mhook/overlay/OverlayView;->targetR:F

    goto :goto_1

    :cond_3
    if-eqz v14, :cond_4

    .line 450
    iget-object v1, v14, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz v1, :cond_4

    .line 451
    iget-object v1, v14, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget v1, v1, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    .line 452
    iget-object v3, v14, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget v3, v3, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    .line 453
    iget-object v4, v14, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget v4, v4, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    goto :goto_1

    :cond_4
    const/high16 v1, -0x40800000    # -1.0f

    const/high16 v4, 0x41a00000    # 20.0f

    move v3, v1

    :goto_1
    move v5, v4

    if-eqz v14, :cond_6

    .line 456
    iget v4, v14, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    cmpl-float v4, v4, v2

    if-ltz v4, :cond_5

    .line 457
    iget v4, v14, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    iget v6, v14, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    iget v7, v14, Lcn/mhook/overlay/LineDetector$Spec;->ghostR:F

    iget-object v15, v0, Lcn/mhook/overlay/OverlayView;->ghostPaint:Landroid/graphics/Paint;

    invoke-virtual {v13, v4, v6, v7, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 459
    :cond_5
    iget-object v4, v14, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz v4, :cond_6

    .line 460
    iget-object v4, v14, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget v4, v4, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    iget-object v6, v14, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget v6, v6, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    iget-object v7, v14, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget v7, v7, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    iget-object v15, v0, Lcn/mhook/overlay/OverlayView;->cueBallPaint:Landroid/graphics/Paint;

    invoke-virtual {v13, v4, v6, v7, v15}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 467
    :cond_6
    new-array v15, v11, [Z

    .line 468
    new-array v4, v11, [F

    new-array v6, v11, [F

    move v7, v10

    :goto_2
    if-ge v7, v11, :cond_7

    move/from16 v16, v2

    .line 470
    iget-object v2, v0, Lcn/mhook/overlay/OverlayView;->pockets:[F

    mul-int/lit8 v17, v7, 0x2

    aget v18, v2, v17

    int-to-float v10, v8

    mul-float v18, v18, v10

    aput v18, v4, v7

    add-int/lit8 v17, v17, 0x1

    .line 471
    aget v2, v2, v17

    int-to-float v10, v9

    mul-float/2addr v2, v10

    aput v2, v6, v7

    .line 472
    aget v10, v4, v7

    const/high16 v12, 0x41d00000    # 26.0f

    iget-object v11, v0, Lcn/mhook/overlay/OverlayView;->pocketPaint:Landroid/graphics/Paint;

    invoke-virtual {v13, v10, v2, v12, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 473
    aget v2, v4, v7

    aget v10, v6, v7

    const/high16 v11, 0x41200000    # 10.0f

    iget-object v12, v0, Lcn/mhook/overlay/OverlayView;->pocketHiPaint:Landroid/graphics/Paint;

    invoke-virtual {v13, v2, v10, v11, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v7, v7, 0x1

    move/from16 v2, v16

    const/4 v10, 0x0

    const/4 v11, 0x6

    const/4 v12, 0x1

    goto :goto_2

    :cond_7
    move/from16 v16, v2

    cmpl-float v2, v1, v16

    if-ltz v2, :cond_10

    cmpl-float v2, v3, v16

    if-ltz v2, :cond_10

    const/4 v2, -0x1

    const v7, 0x4e6e6b28    # 1.0E9f

    move v10, v2

    move v11, v7

    const/4 v12, 0x0

    :goto_3
    const/4 v2, 0x6

    if-ge v12, v2, :cond_b

    move v2, v3

    .line 477
    aget v3, v4, v12

    move-object v7, v4

    aget v4, v6, v12

    move-object/from16 v16, v6

    move v6, v1

    move-object/from16 v19, v7

    move v7, v2

    invoke-direct/range {v0 .. v7}, Lcn/mhook/overlay/OverlayView;->blockedBy(FFFFFFF)Z

    move-result v3

    move v7, v5

    if-nez v3, :cond_9

    aget v3, v19, v12

    aget v4, v16, v12

    move-object/from16 v0, p0

    move v5, v8

    move v6, v9

    .line 478
    invoke-direct/range {v0 .. v6}, Lcn/mhook/overlay/OverlayView;->outsideRoi(FFFFII)Z

    move-result v3

    move-object v6, v0

    if-eqz v3, :cond_8

    goto :goto_4

    :cond_8
    const/4 v0, 0x0

    goto :goto_5

    :cond_9
    move-object/from16 v6, p0

    :goto_4
    const/4 v0, 0x1

    :goto_5
    aput-boolean v0, v15, v12

    .line 479
    aget v0, v19, v12

    sub-float/2addr v0, v1

    float-to-double v3, v0

    aget v0, v16, v12

    sub-float/2addr v0, v2

    move v5, v1

    float-to-double v0, v0

    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    .line 480
    aget-boolean v1, v15, v12

    if-nez v1, :cond_a

    cmpg-float v1, v0, v11

    if-gez v1, :cond_a

    move v11, v0

    move v10, v12

    :cond_a
    add-int/lit8 v12, v12, 0x1

    move v3, v2

    move v1, v5

    move-object v0, v6

    move v5, v7

    move-object/from16 v6, v16

    move-object/from16 v4, v19

    goto :goto_3

    :cond_b
    move v2, v3

    move-object/from16 v19, v4

    move v7, v5

    move-object/from16 v16, v6

    move-object v6, v0

    move v5, v1

    const/4 v11, 0x0

    const/4 v12, 0x6

    :goto_6
    if-ge v11, v12, :cond_e

    .line 486
    aget v3, v19, v11

    aget v4, v16, v11

    if-ne v11, v10, :cond_c

    .line 487
    iget-object v0, v6, Lcn/mhook/overlay/OverlayView;->lineBestPaint:Landroid/graphics/Paint;

    :goto_7
    move v1, v5

    move-object v5, v0

    move-object v0, v13

    goto :goto_8

    :cond_c
    aget-boolean v0, v15, v11

    if-eqz v0, :cond_d

    iget-object v0, v6, Lcn/mhook/overlay/OverlayView;->lineBlockedPaint:Landroid/graphics/Paint;

    goto :goto_7

    :cond_d
    iget-object v0, v6, Lcn/mhook/overlay/OverlayView;->linePaint:Landroid/graphics/Paint;

    goto :goto_7

    .line 486
    :goto_8
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v13, v1

    move-object v1, v0

    add-int/lit8 v11, v11, 0x1

    move v5, v13

    move-object v13, v1

    goto :goto_6

    :cond_e
    move-object v1, v13

    move v13, v5

    if-ltz v10, :cond_f

    .line 491
    aget v0, v19, v10

    sub-float/2addr v0, v13

    aget v3, v16, v10

    sub-float/2addr v3, v2

    float-to-double v4, v0

    float-to-double v10, v3

    .line 492
    invoke-static {v4, v5, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    double-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    cmpl-float v5, v4, v5

    if-lez v5, :cond_f

    div-float/2addr v0, v4

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v7

    mul-float/2addr v0, v5

    sub-float v0, v13, v0

    div-float/2addr v3, v4

    mul-float/2addr v3, v5

    sub-float v4, v2, v3

    .line 496
    iget-object v3, v6, Lcn/mhook/overlay/OverlayView;->ghostPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0, v4, v7, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    if-eqz v14, :cond_f

    .line 497
    iget-object v3, v14, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz v3, :cond_f

    .line 498
    iget-object v3, v14, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget v3, v3, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    iget-object v5, v14, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget v5, v5, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    move v10, v2

    move v2, v5

    iget-object v5, v6, Lcn/mhook/overlay/OverlayView;->aimPaint:Landroid/graphics/Paint;

    move/from16 v20, v3

    move v3, v0

    move-object v0, v1

    move/from16 v1, v20

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object v1, v0

    goto :goto_9

    :cond_f
    move v10, v2

    :goto_9
    const/high16 v0, 0x40800000    # 4.0f

    add-float v5, v7, v0

    .line 502
    iget-object v0, v6, Lcn/mhook/overlay/OverlayView;->targetPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v10, v5, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_a

    :cond_10
    move-object v6, v0

    move-object v1, v13

    .line 505
    :goto_a
    iget-object v0, v6, Lcn/mhook/overlay/OverlayView;->info:Ljava/lang/String;

    if-nez v0, :cond_11

    const-string v0, ""

    goto :goto_b

    :cond_11
    iget-object v0, v6, Lcn/mhook/overlay/OverlayView;->info:Ljava/lang/String;

    .line 506
    :goto_b
    iget-boolean v2, v6, Lcn/mhook/overlay/OverlayView;->pocketEditing:Z

    if-eqz v2, :cond_12

    .line 507
    const-string/jumbo v0, "\u62d6\u52a8 6 \u4e2a\u9ec4/\u7f18\u5708\u5230\u7403\u888b\u4f4d\u7f6e\uff08\u8c03\u597d\u70b9\u300c\u7403\u888b\u5b8c\u6210\u300d\uff09"

    goto :goto_c

    .line 508
    :cond_12
    iget-boolean v2, v6, Lcn/mhook/overlay/OverlayView;->targetPicking:Z

    if-eqz v2, :cond_13

    .line 509
    const-string/jumbo v0, "\u70b9\u4e00\u4e0b\u753b\u9762\u91cc\u7684\u76ee\u6807\u7403"

    :cond_13
    :goto_c
    if-eqz v0, :cond_14

    .line 511
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_14

    int-to-float v2, v9

    const v3, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v3

    const/high16 v3, 0x42700000    # 60.0f

    add-float/2addr v2, v3

    .line 512
    iget-object v4, v6, Lcn/mhook/overlay/OverlayView;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0, v3, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 515
    :cond_14
    iget-boolean v0, v6, Lcn/mhook/overlay/OverlayView;->showLoupe:Z

    if-eqz v0, :cond_16

    iget-object v0, v6, Lcn/mhook/overlay/OverlayView;->bg:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_16

    iget-object v0, v6, Lcn/mhook/overlay/OverlayView;->bg:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_16

    iget v0, v6, Lcn/mhook/overlay/OverlayView;->bgW:I

    if-lez v0, :cond_16

    .line 516
    invoke-direct {v6, v1, v8, v9}, Lcn/mhook/overlay/OverlayView;->drawLoupe(Landroid/graphics/Canvas;II)V

    return-void

    :cond_15
    :goto_d
    move-object v6, v0

    :cond_16
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 21

    move-object/from16 v0, p0

    .line 271
    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    if-lez v1, :cond_25

    if-gtz v2, :cond_0

    goto/16 :goto_4

    .line 275
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    .line 277
    iget-boolean v6, v0, Lcn/mhook/overlay/OverlayView;->targetPicking:Z

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v6, :cond_5

    .line 278
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-eqz v1, :cond_4

    if-eq v1, v9, :cond_2

    if-eq v1, v8, :cond_1

    if-eq v1, v7, :cond_2

    return v9

    .line 286
    :cond_1
    iput v4, v0, Lcn/mhook/overlay/OverlayView;->lastTX:F

    .line 287
    iput v5, v0, Lcn/mhook/overlay/OverlayView;->lastTY:F

    .line 288
    invoke-direct {v0, v4, v5}, Lcn/mhook/overlay/OverlayView;->applySnap(FF)V

    return v9

    .line 292
    :cond_2
    invoke-direct {v0, v4, v5}, Lcn/mhook/overlay/OverlayView;->applySnap(FF)V

    .line 293
    iput-boolean v3, v0, Lcn/mhook/overlay/OverlayView;->targetPicking:Z

    .line 294
    iput-boolean v3, v0, Lcn/mhook/overlay/OverlayView;->showLoupe:Z

    .line 295
    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    .line 296
    iget-object v1, v0, Lcn/mhook/overlay/OverlayView;->onTargetPicked:Ljava/lang/Runnable;

    if-eqz v1, :cond_3

    .line 297
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    :cond_3
    return v9

    .line 280
    :cond_4
    iput v4, v0, Lcn/mhook/overlay/OverlayView;->lastTX:F

    .line 281
    iput v5, v0, Lcn/mhook/overlay/OverlayView;->lastTY:F

    .line 282
    iput-boolean v9, v0, Lcn/mhook/overlay/OverlayView;->showLoupe:Z

    .line 283
    invoke-direct {v0, v4, v5}, Lcn/mhook/overlay/OverlayView;->applySnap(FF)V

    return v9

    .line 305
    :cond_5
    iget-boolean v6, v0, Lcn/mhook/overlay/OverlayView;->pocketEditing:Z

    const/4 v10, 0x6

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    const/4 v13, -0x1

    if-eqz v6, :cond_e

    .line 306
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    if-eqz v6, :cond_a

    if-eq v6, v9, :cond_9

    if-eq v6, v8, :cond_6

    if-eq v6, v7, :cond_9

    return v3

    .line 327
    :cond_6
    iput v4, v0, Lcn/mhook/overlay/OverlayView;->lastTX:F

    .line 328
    iput v5, v0, Lcn/mhook/overlay/OverlayView;->lastTY:F

    .line 329
    iget v6, v0, Lcn/mhook/overlay/OverlayView;->dragPocket:I

    if-ltz v6, :cond_7

    move v3, v9

    :cond_7
    iput-boolean v3, v0, Lcn/mhook/overlay/OverlayView;->showLoupe:Z

    if-ltz v6, :cond_8

    .line 331
    iget-object v3, v0, Lcn/mhook/overlay/OverlayView;->pockets:[F

    mul-int/2addr v6, v8

    int-to-float v1, v1

    div-float/2addr v4, v1

    invoke-static {v11, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v12, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    aput v1, v3, v6

    .line 332
    iget-object v1, v0, Lcn/mhook/overlay/OverlayView;->pockets:[F

    iget v3, v0, Lcn/mhook/overlay/OverlayView;->dragPocket:I

    mul-int/2addr v3, v8

    add-int/2addr v3, v9

    int-to-float v2, v2

    div-float/2addr v5, v2

    invoke-static {v11, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v12, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    aput v2, v1, v3

    .line 333
    iget-object v1, v0, Lcn/mhook/overlay/OverlayView;->onPocketsChanged:Ljava/lang/Runnable;

    if-eqz v1, :cond_8

    .line 334
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 337
    :cond_8
    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return v9

    .line 342
    :cond_9
    iput v13, v0, Lcn/mhook/overlay/OverlayView;->dragPocket:I

    .line 343
    iput-boolean v3, v0, Lcn/mhook/overlay/OverlayView;->showLoupe:Z

    .line 344
    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return v9

    .line 308
    :cond_a
    iput v4, v0, Lcn/mhook/overlay/OverlayView;->downX:F

    .line 309
    iput v5, v0, Lcn/mhook/overlay/OverlayView;->downY:F

    .line 310
    iget-object v6, v0, Lcn/mhook/overlay/OverlayView;->pockets:[F

    invoke-virtual {v6}, [F->clone()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    iput-object v6, v0, Lcn/mhook/overlay/OverlayView;->pocketStart:[F

    .line 311
    iput v13, v0, Lcn/mhook/overlay/OverlayView;->dragPocket:I

    int-to-float v1, v1

    const v6, 0x3d8f5c29    # 0.07f

    mul-float/2addr v6, v1

    const/high16 v7, 0x42700000    # 60.0f

    .line 312
    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    move v7, v3

    :goto_0
    if-ge v7, v10, :cond_c

    .line 314
    iget-object v8, v0, Lcn/mhook/overlay/OverlayView;->pockets:[F

    mul-int/lit8 v11, v7, 0x2

    aget v12, v8, v11

    mul-float/2addr v12, v1

    sub-float v12, v4, v12

    float-to-double v12, v12

    add-int/2addr v11, v9

    aget v8, v8, v11

    int-to-float v11, v2

    mul-float/2addr v8, v11

    sub-float v8, v5, v8

    float-to-double v14, v8

    invoke-static {v12, v13, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v11

    double-to-float v8, v11

    cmpg-float v11, v8, v6

    if-gez v11, :cond_b

    .line 317
    iput v7, v0, Lcn/mhook/overlay/OverlayView;->dragPocket:I

    move v6, v8

    :cond_b
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 320
    :cond_c
    iput v4, v0, Lcn/mhook/overlay/OverlayView;->lastTX:F

    .line 321
    iput v5, v0, Lcn/mhook/overlay/OverlayView;->lastTY:F

    .line 322
    iget v1, v0, Lcn/mhook/overlay/OverlayView;->dragPocket:I

    if-ltz v1, :cond_d

    move v3, v9

    :cond_d
    iput-boolean v3, v0, Lcn/mhook/overlay/OverlayView;->showLoupe:Z

    .line 323
    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return v9

    .line 351
    :cond_e
    iget-boolean v6, v0, Lcn/mhook/overlay/OverlayView;->roiEditing:Z

    if-nez v6, :cond_f

    return v3

    .line 354
    :cond_f
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v6

    const/4 v14, 0x4

    if-eqz v6, :cond_20

    if-eq v6, v9, :cond_1f

    if-eq v6, v8, :cond_10

    if-eq v6, v7, :cond_1f

    return v3

    .line 382
    :cond_10
    iget v6, v0, Lcn/mhook/overlay/OverlayView;->dragCorner:I

    if-eq v6, v13, :cond_1e

    iget-object v6, v0, Lcn/mhook/overlay/OverlayView;->dragStart:Landroid/graphics/RectF;

    if-nez v6, :cond_11

    goto/16 :goto_2

    .line 385
    :cond_11
    iput v4, v0, Lcn/mhook/overlay/OverlayView;->lastTX:F

    .line 386
    iput v5, v0, Lcn/mhook/overlay/OverlayView;->lastTY:F

    .line 387
    iput-boolean v9, v0, Lcn/mhook/overlay/OverlayView;->showLoupe:Z

    int-to-float v1, v1

    div-float/2addr v4, v1

    .line 388
    iget v3, v0, Lcn/mhook/overlay/OverlayView;->downX:F

    div-float/2addr v3, v1

    sub-float/2addr v4, v3

    int-to-float v1, v2

    div-float/2addr v5, v1

    iget v2, v0, Lcn/mhook/overlay/OverlayView;->downY:F

    div-float/2addr v2, v1

    sub-float/2addr v5, v2

    .line 389
    new-instance v1, Landroid/graphics/RectF;

    iget-object v2, v0, Lcn/mhook/overlay/OverlayView;->dragStart:Landroid/graphics/RectF;

    invoke-direct {v1, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 390
    iget v2, v0, Lcn/mhook/overlay/OverlayView;->dragCorner:I

    if-eqz v2, :cond_16

    if-eq v2, v9, :cond_15

    if-eq v2, v8, :cond_14

    if-eq v2, v7, :cond_13

    if-eq v2, v14, :cond_12

    goto :goto_1

    .line 395
    :cond_12
    invoke-virtual {v1, v4, v5}, Landroid/graphics/RectF;->offset(FF)V

    goto :goto_1

    .line 394
    :cond_13
    iget-object v2, v0, Lcn/mhook/overlay/OverlayView;->dragStart:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v4

    iput v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, v0, Lcn/mhook/overlay/OverlayView;->dragStart:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v2, v5

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    goto :goto_1

    .line 393
    :cond_14
    iget-object v2, v0, Lcn/mhook/overlay/OverlayView;->dragStart:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v2, v4

    iput v2, v1, Landroid/graphics/RectF;->right:F

    iget-object v2, v0, Lcn/mhook/overlay/OverlayView;->dragStart:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v2, v5

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    goto :goto_1

    .line 392
    :cond_15
    iget-object v2, v0, Lcn/mhook/overlay/OverlayView;->dragStart:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v2, v4

    iput v2, v1, Landroid/graphics/RectF;->right:F

    iget-object v2, v0, Lcn/mhook/overlay/OverlayView;->dragStart:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v5

    iput v2, v1, Landroid/graphics/RectF;->top:F

    goto :goto_1

    .line 391
    :cond_16
    iget-object v2, v0, Lcn/mhook/overlay/OverlayView;->dragStart:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v4

    iput v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, v0, Lcn/mhook/overlay/OverlayView;->dragStart:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v5

    iput v2, v1, Landroid/graphics/RectF;->top:F

    .line 398
    :goto_1
    iget v2, v1, Landroid/graphics/RectF;->left:F

    cmpg-float v2, v2, v12

    if-gez v2, :cond_17

    iput v12, v1, Landroid/graphics/RectF;->left:F

    .line 399
    :cond_17
    iget v2, v1, Landroid/graphics/RectF;->top:F

    cmpg-float v2, v2, v12

    if-gez v2, :cond_18

    iput v12, v1, Landroid/graphics/RectF;->top:F

    .line 400
    :cond_18
    iget v2, v1, Landroid/graphics/RectF;->right:F

    cmpl-float v2, v2, v11

    if-lez v2, :cond_19

    iput v11, v1, Landroid/graphics/RectF;->right:F

    .line 401
    :cond_19
    iget v2, v1, Landroid/graphics/RectF;->bottom:F

    cmpl-float v2, v2, v11

    if-lez v2, :cond_1a

    iput v11, v1, Landroid/graphics/RectF;->bottom:F

    .line 402
    :cond_1a
    iget v2, v1, Landroid/graphics/RectF;->right:F

    iget v3, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v2, v3

    const v3, 0x3d75c28f    # 0.06f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1b

    iget v2, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 403
    :cond_1b
    iget v2, v1, Landroid/graphics/RectF;->bottom:F

    iget v4, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v4

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1c

    iget v2, v1, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    .line 404
    :cond_1c
    iput-object v1, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    .line 405
    iget-object v1, v0, Lcn/mhook/overlay/OverlayView;->onPocketsChanged:Ljava/lang/Runnable;

    if-eqz v1, :cond_1d

    .line 406
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 408
    :cond_1d
    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return v9

    :cond_1e
    :goto_2
    return v3

    .line 413
    :cond_1f
    iput v13, v0, Lcn/mhook/overlay/OverlayView;->dragCorner:I

    .line 414
    iput-boolean v3, v0, Lcn/mhook/overlay/OverlayView;->showLoupe:Z

    .line 415
    invoke-virtual {v0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return v9

    .line 356
    :cond_20
    iput v4, v0, Lcn/mhook/overlay/OverlayView;->downX:F

    .line 357
    iput v5, v0, Lcn/mhook/overlay/OverlayView;->downY:F

    .line 358
    new-instance v6, Landroid/graphics/RectF;

    iget-object v11, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    invoke-direct {v6, v11}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iput-object v6, v0, Lcn/mhook/overlay/OverlayView;->dragStart:Landroid/graphics/RectF;

    int-to-float v1, v1

    const v6, 0x3d4ccccd    # 0.05f

    mul-float/2addr v6, v1

    const/high16 v11, 0x42200000    # 40.0f

    .line 359
    invoke-static {v11, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 360
    iget-object v11, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->left:F

    iget-object v12, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->top:F

    iget-object v15, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->right:F

    move/from16 v16, v3

    iget-object v3, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    move/from16 v17, v7

    iget-object v7, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    move/from16 v18, v8

    iget-object v8, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    move/from16 v19, v9

    iget-object v9, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->left:F

    move/from16 v20, v10

    iget-object v10, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    move/from16 p1, v14

    const/16 v14, 0x8

    new-array v14, v14, [F

    aput v11, v14, v16

    aput v12, v14, v19

    aput v15, v14, v18

    aput v3, v14, v17

    aput v7, v14, p1

    const/4 v3, 0x5

    aput v8, v14, v3

    aput v9, v14, v20

    const/4 v3, 0x7

    aput v10, v14, v3

    .line 361
    iput v13, v0, Lcn/mhook/overlay/OverlayView;->dragCorner:I

    move/from16 v7, p1

    move/from16 v3, v16

    :goto_3
    if-ge v3, v7, :cond_22

    mul-int/lit8 v7, v3, 0x2

    .line 364
    aget v8, v14, v7

    mul-float/2addr v8, v1

    sub-float v8, v4, v8

    float-to-double v8, v8

    add-int/lit8 v7, v7, 0x1

    aget v7, v14, v7

    int-to-float v10, v2

    mul-float/2addr v7, v10

    sub-float v7, v5, v7

    float-to-double v10, v7

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v7

    double-to-float v7, v7

    cmpg-float v8, v7, v6

    if-gez v8, :cond_21

    .line 367
    iput v3, v0, Lcn/mhook/overlay/OverlayView;->dragCorner:I

    move v6, v7

    :cond_21
    add-int/lit8 v3, v3, 0x1

    const/4 v7, 0x4

    goto :goto_3

    .line 370
    :cond_22
    iget v3, v0, Lcn/mhook/overlay/OverlayView;->dragCorner:I

    if-ne v3, v13, :cond_23

    iget-object v3, v0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    div-float/2addr v4, v1

    int-to-float v1, v2

    div-float/2addr v5, v1

    invoke-virtual {v3, v4, v5}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_23

    const/4 v7, 0x4

    .line 371
    iput v7, v0, Lcn/mhook/overlay/OverlayView;->dragCorner:I

    .line 373
    :cond_23
    iget v1, v0, Lcn/mhook/overlay/OverlayView;->dragCorner:I

    if-ne v1, v13, :cond_24

    .line 374
    iget-object v1, v0, Lcn/mhook/overlay/OverlayView;->onRequestExit:Ljava/lang/Runnable;

    if-eqz v1, :cond_24

    .line 375
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    :cond_24
    return v19

    :cond_25
    :goto_4
    move/from16 v16, v3

    return v16
.end method

.method public pockets()[F
    .locals 1

    .line 179
    iget-object v0, p0, Lcn/mhook/overlay/OverlayView;->pockets:[F

    invoke-virtual {v0}, [F->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    return-object v0
.end method

.method public roi()Landroid/graphics/RectF;
    .locals 2

    .line 249
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    return-object v0
.end method

.method public setFrame(Landroid/graphics/Bitmap;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 144
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    .line 147
    :cond_0
    iput-object p1, p0, Lcn/mhook/overlay/OverlayView;->bg:Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    if-nez p1, :cond_1

    move v1, v0

    goto :goto_0

    .line 148
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    :goto_0
    iput v1, p0, Lcn/mhook/overlay/OverlayView;->bgW:I

    if-nez p1, :cond_2

    goto :goto_1

    .line 149
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    :goto_1
    iput v0, p0, Lcn/mhook/overlay/OverlayView;->bgH:I

    return-void
.end method

.method public setInfo(Ljava/lang/String;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcn/mhook/overlay/OverlayView;->info:Ljava/lang/String;

    .line 162
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return-void
.end method

.method public setManualTarget(FF)V
    .locals 0

    .line 201
    iput p1, p0, Lcn/mhook/overlay/OverlayView;->targetX:F

    .line 202
    iput p2, p0, Lcn/mhook/overlay/OverlayView;->targetY:F

    const/4 p2, 0x0

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 203
    :goto_0
    iput-boolean p1, p0, Lcn/mhook/overlay/OverlayView;->targetManual:Z

    .line 204
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return-void
.end method

.method public setOnPocketsChanged(Ljava/lang/Runnable;)V
    .locals 0

    .line 166
    iput-object p1, p0, Lcn/mhook/overlay/OverlayView;->onPocketsChanged:Ljava/lang/Runnable;

    return-void
.end method

.method public setOnRequestExit(Ljava/lang/Runnable;)V
    .locals 0

    .line 170
    iput-object p1, p0, Lcn/mhook/overlay/OverlayView;->onRequestExit:Ljava/lang/Runnable;

    return-void
.end method

.method public setOnTargetPicked(Ljava/lang/Runnable;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcn/mhook/overlay/OverlayView;->onTargetPicked:Ljava/lang/Runnable;

    return-void
.end method

.method public setPocketEditing(Z)V
    .locals 0

    .line 190
    iput-boolean p1, p0, Lcn/mhook/overlay/OverlayView;->pocketEditing:Z

    const/4 p1, -0x1

    .line 191
    iput p1, p0, Lcn/mhook/overlay/OverlayView;->dragPocket:I

    .line 192
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return-void
.end method

.method public setPockets([F)V
    .locals 2

    if-eqz p1, :cond_0

    .line 183
    array-length v0, p1

    const/16 v1, 0xc

    if-ne v0, v1, :cond_0

    .line 184
    invoke-virtual {p1}, [F->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [F

    iput-object p1, p0, Lcn/mhook/overlay/OverlayView;->pockets:[F

    .line 185
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public setRoi(Landroid/graphics/RectF;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 254
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iput-object v0, p0, Lcn/mhook/overlay/OverlayView;->roi:Landroid/graphics/RectF;

    .line 255
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public setRoiEditing(Z)V
    .locals 0

    .line 260
    iput-boolean p1, p0, Lcn/mhook/overlay/OverlayView;->roiEditing:Z

    const/4 p1, -0x1

    .line 261
    iput p1, p0, Lcn/mhook/overlay/OverlayView;->dragCorner:I

    .line 262
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return-void
.end method

.method public setSpec(Lcn/mhook/overlay/LineDetector$Spec;)V
    .locals 0

    .line 138
    iput-object p1, p0, Lcn/mhook/overlay/OverlayView;->spec:Lcn/mhook/overlay/LineDetector$Spec;

    .line 139
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return-void
.end method

.method public setTargetPicking(Z)V
    .locals 0

    .line 208
    iput-boolean p1, p0, Lcn/mhook/overlay/OverlayView;->targetPicking:Z

    .line 209
    invoke-virtual {p0}, Lcn/mhook/overlay/OverlayView;->postInvalidate()V

    return-void
.end method
