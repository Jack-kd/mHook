.class public final Lcn/mhook/overlay/LineDetector;
.super Ljava/lang/Object;
.source "LineDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcn/mhook/overlay/LineDetector$Spec;,
        Lcn/mhook/overlay/LineDetector$Ball;
    }
.end annotation


# static fields
.field private static H:I = 0x0

.field private static final TAG:Ljava/lang/String; = "LineDetector"

.field private static W:I = 0x0

.field private static X0:I = 0x0

.field private static X1:I = 0x0

.field private static Y0:I = 0x0

.field private static Y1:I = 0x0

.field public static volatile lastDebug:Ljava/lang/String; = ""

.field public static volatile maxLen:I = 0x578

.field public static volatile roiB:F = 0.86f

.field public static volatile roiL:F = 0.1f

.field public static volatile roiR:F = 0.9f

.field public static volatile roiT:F = 0.18f

.field private static sBr:[F = null

.field private static sClothBr:F = 0.0f

.field private static sMask:[Z = null

.field private static sNotCloth:[Z = null

.field private static sPx:[I = null

.field private static sRBall:I = 0x14

.field public static volatile threshold:I = 0x1e


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adjustRoi(F)V
    .locals 1

    .line 36
    sget v0, Lcn/mhook/overlay/LineDetector;->roiL:F

    add-float/2addr v0, p0

    const p0, 0x3ed70a3d    # 0.42f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    .line 37
    sput p0, Lcn/mhook/overlay/LineDetector;->roiL:F

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p0

    .line 38
    sput v0, Lcn/mhook/overlay/LineDetector;->roiR:F

    return-void
.end method

.method private static buildCueLine(Lcn/mhook/overlay/LineDetector$Spec;FF)V
    .locals 30

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    .line 472
    iget-object v3, v0, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget v3, v3, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    iget v4, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    sub-float/2addr v3, v4

    iget-object v4, v0, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget v4, v4, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    iget v5, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    sub-float/2addr v4, v5

    float-to-double v5, v3

    float-to-double v7, v4

    .line 473
    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    double-to-float v5, v5

    const/high16 v6, 0x3f800000    # 1.0f

    cmpg-float v7, v5, v6

    if-gez v7, :cond_0

    neg-float v3, v1

    neg-float v4, v2

    move v5, v6

    :cond_0
    div-float/2addr v3, v5

    div-float/2addr v4, v5

    const-wide/high16 v5, 0x403c000000000000L    # 28.0

    .line 481
    invoke-static {v5, v6}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v5, v5

    const v8, -0x319194d8    # -1.0E9f

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_0
    const/16 v12, 0x168

    if-ge v9, v12, :cond_d

    int-to-double v14, v9

    .line 485
    invoke-static {v14, v15}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v14

    const/4 v12, 0x0

    const/16 v16, 0x0

    .line 486
    invoke-static {v14, v15}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v14

    double-to-float v7, v14

    mul-float v14, v6, v3

    mul-float v15, v7, v4

    add-float/2addr v14, v15

    .line 488
    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    cmpl-float v14, v14, v5

    if-lez v14, :cond_1

    :goto_1
    move/from16 v19, v3

    move/from16 v20, v4

    move/from16 v21, v5

    move/from16 v24, v8

    move/from16 v17, v12

    goto/16 :goto_6

    :cond_1
    mul-float v14, v6, v1

    mul-float v15, v7, v2

    add-float/2addr v14, v15

    .line 491
    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    cmpl-float v14, v14, v5

    if-lez v14, :cond_2

    goto :goto_1

    .line 495
    :cond_2
    sget v14, Lcn/mhook/overlay/LineDetector;->sRBall:I

    add-int/lit8 v15, v14, 0x4

    int-to-float v14, v14

    const/high16 v17, 0x3f000000    # 0.5f

    mul-float v14, v14, v17

    move/from16 v17, v12

    const/high16 v12, 0x40800000    # 4.0f

    .line 497
    invoke-static {v12, v14}, Ljava/lang/Math;->max(FF)F

    move-result v12

    neg-float v14, v7

    move/from16 v19, v3

    move/from16 v20, v4

    move/from16 v21, v5

    move/from16 v22, v6

    move/from16 v3, v16

    move v4, v3

    move v5, v4

    move v13, v5

    const/16 v18, 0x1

    .line 499
    :goto_2
    sget v6, Lcn/mhook/overlay/LineDetector;->maxLen:I

    if-ge v15, v6, :cond_8

    .line 500
    iget v6, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    move/from16 v23, v6

    int-to-float v6, v15

    mul-float v24, v22, v6

    move/from16 v25, v6

    add-float v6, v23, v24

    float-to-int v6, v6

    move/from16 v23, v7

    iget v7, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    mul-float v24, v23, v25

    add-float v7, v7, v24

    float-to-int v7, v7

    move/from16 v24, v8

    .line 501
    sget v8, Lcn/mhook/overlay/LineDetector;->X0:I

    if-lt v6, v8, :cond_9

    sget v8, Lcn/mhook/overlay/LineDetector;->Y0:I

    if-lt v7, v8, :cond_9

    sget v8, Lcn/mhook/overlay/LineDetector;->X1:I

    if-gt v6, v8, :cond_9

    sget v8, Lcn/mhook/overlay/LineDetector;->Y1:I

    if-le v7, v8, :cond_3

    goto/16 :goto_5

    :cond_3
    add-int/lit8 v13, v13, 0x1

    .line 505
    sget-object v8, Lcn/mhook/overlay/LineDetector;->sMask:[Z

    move-object/from16 v25, v8

    sget v8, Lcn/mhook/overlay/LineDetector;->W:I

    mul-int v26, v7, v8

    add-int v26, v26, v6

    aget-boolean v26, v25, v26

    if-eqz v26, :cond_7

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v5, v5, 0x1

    int-to-float v6, v6

    mul-float v26, v14, v12

    move/from16 v27, v3

    add-float v3, v6, v26

    float-to-int v3, v3

    int-to-float v7, v7

    mul-float v28, v22, v12

    move/from16 v29, v5

    add-float v5, v7, v28

    float-to-int v5, v5

    sub-float v6, v6, v26

    float-to-int v6, v6

    sub-float v7, v7, v28

    float-to-int v7, v7

    if-ltz v3, :cond_4

    if-ltz v5, :cond_4

    if-ge v3, v8, :cond_4

    move/from16 v26, v3

    .line 510
    sget v3, Lcn/mhook/overlay/LineDetector;->H:I

    if-ge v5, v3, :cond_4

    mul-int/2addr v5, v8

    add-int v5, v5, v26

    aget-boolean v3, v25, v5

    if-eqz v3, :cond_4

    move/from16 v3, v18

    goto :goto_3

    :cond_4
    move/from16 v3, v16

    :goto_3
    if-ltz v6, :cond_5

    if-ltz v7, :cond_5

    if-ge v6, v8, :cond_5

    .line 511
    sget v5, Lcn/mhook/overlay/LineDetector;->H:I

    if-ge v7, v5, :cond_5

    mul-int/2addr v7, v8

    add-int/2addr v7, v6

    aget-boolean v5, v25, v7

    if-eqz v5, :cond_5

    move/from16 v5, v18

    goto :goto_4

    :cond_5
    move/from16 v5, v16

    :goto_4
    if-nez v3, :cond_6

    if-nez v5, :cond_6

    add-int/lit8 v4, v4, 0x1

    :cond_6
    move/from16 v3, v27

    move/from16 v5, v29

    :cond_7
    add-int/lit8 v15, v15, 0x4

    move/from16 v7, v23

    move/from16 v8, v24

    goto/16 :goto_2

    :cond_8
    move/from16 v23, v7

    move/from16 v24, v8

    :cond_9
    :goto_5
    const/16 v6, 0xc

    if-lt v13, v6, :cond_c

    const/16 v6, 0x8

    if-ge v5, v6, :cond_a

    goto :goto_6

    :cond_a
    int-to-float v3, v3

    int-to-float v6, v13

    div-float/2addr v3, v6

    int-to-float v4, v4

    int-to-float v5, v5

    div-float/2addr v4, v5

    const v5, 0x3f19999a    # 0.6f

    cmpg-float v5, v3, v5

    if-ltz v5, :cond_c

    const v5, 0x3f333333    # 0.7f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_b

    goto :goto_6

    :cond_b
    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    const/16 v4, 0xf0

    .line 525
    invoke-static {v13, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3e4ccccd    # 0.2f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    cmpl-float v4, v3, v24

    if-lez v4, :cond_c

    move v8, v3

    move/from16 v10, v22

    move/from16 v11, v23

    goto :goto_7

    :cond_c
    :goto_6
    move/from16 v8, v24

    :goto_7
    add-int/lit8 v9, v9, 0x3

    move/from16 v3, v19

    move/from16 v4, v20

    move/from16 v5, v21

    goto/16 :goto_0

    :cond_d
    move/from16 v24, v8

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    const v3, -0x334143e0    # -1.0E8f

    cmpl-float v3, v24, v3

    const/4 v4, 0x2

    const/4 v5, 0x3

    const/4 v6, 0x4

    if-lez v3, :cond_e

    .line 533
    iget v1, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    iget v2, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    invoke-static {v1, v2, v10, v11}, Lcn/mhook/overlay/LineDetector;->reachToRoi(FFFF)F

    move-result v1

    .line 534
    iget v2, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    iget v3, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    iget v7, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    mul-float/2addr v10, v1

    add-float/2addr v7, v10

    iget v8, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    mul-float/2addr v11, v1

    add-float/2addr v8, v11

    new-array v1, v6, [F

    aput v2, v1, v16

    aput v3, v1, v18

    aput v7, v1, v4

    aput v8, v1, v5

    iput-object v1, v0, Lcn/mhook/overlay/LineDetector$Spec;->cueLine:[F

    move/from16 v1, v18

    .line 535
    iput-boolean v1, v0, Lcn/mhook/overlay/LineDetector$Spec;->cueLineDetected:Z

    return-void

    :cond_e
    neg-float v2, v2

    .line 539
    iget-object v3, v0, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget v3, v3, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    iget v7, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    sub-float/2addr v3, v7

    mul-float/2addr v3, v2

    iget-object v7, v0, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget v7, v7, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    iget v8, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    sub-float/2addr v7, v8

    mul-float/2addr v7, v1

    add-float/2addr v3, v7

    cmpg-float v3, v3, v17

    if-gez v3, :cond_f

    neg-float v2, v2

    neg-float v1, v1

    .line 544
    :cond_f
    iget v3, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    iget v7, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    invoke-static {v3, v7, v2, v1}, Lcn/mhook/overlay/LineDetector;->reachToRoi(FFFF)F

    move-result v3

    .line 545
    iget v7, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    iget v8, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    iget v9, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    mul-float/2addr v2, v3

    add-float/2addr v9, v2

    iget v2, v0, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    mul-float/2addr v1, v3

    add-float/2addr v2, v1

    new-array v1, v6, [F

    aput v7, v1, v16

    const/16 v18, 0x1

    aput v8, v1, v18

    aput v9, v1, v4

    aput v2, v1, v5

    iput-object v1, v0, Lcn/mhook/overlay/LineDetector$Spec;->cueLine:[F

    move/from16 v1, v16

    .line 546
    iput-boolean v1, v0, Lcn/mhook/overlay/LineDetector$Spec;->cueLineDetected:Z

    return-void
.end method

.method private static buildMasks()V
    .locals 14

    const/16 v0, 0x1000

    .line 228
    new-array v1, v0, [I

    .line 229
    sget v2, Lcn/mhook/overlay/LineDetector;->Y0:I

    :goto_0
    sget v3, Lcn/mhook/overlay/LineDetector;->Y1:I

    const/4 v4, 0x1

    if-ge v2, v3, :cond_1

    .line 230
    sget v3, Lcn/mhook/overlay/LineDetector;->X0:I

    :goto_1
    sget v5, Lcn/mhook/overlay/LineDetector;->X1:I

    if-ge v3, v5, :cond_0

    .line 231
    sget-object v5, Lcn/mhook/overlay/LineDetector;->sPx:[I

    sget v6, Lcn/mhook/overlay/LineDetector;->W:I

    mul-int/2addr v6, v2

    add-int/2addr v6, v3

    aget v5, v5, v6

    shr-int/lit8 v6, v5, 0x10

    and-int/lit16 v6, v6, 0xf0

    shl-int/lit8 v6, v6, 0x4

    shr-int/lit8 v7, v5, 0x8

    and-int/lit16 v7, v7, 0xf0

    or-int/2addr v6, v7

    and-int/lit16 v5, v5, 0xf0

    shr-int/lit8 v5, v5, 0x4

    or-int/2addr v5, v6

    .line 233
    aget v6, v1, v5

    add-int/2addr v6, v4

    aput v6, v1, v5

    add-int/lit8 v3, v3, 0x5

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x5

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    move v3, v2

    move v5, v3

    :goto_2
    if-ge v3, v0, :cond_3

    .line 238
    aget v6, v1, v3

    aget v7, v1, v5

    if-le v6, v7, :cond_2

    move v5, v3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_3
    shr-int/lit8 v0, v5, 0x8

    and-int/lit8 v0, v0, 0xf

    shl-int/lit8 v0, v0, 0x4

    or-int/lit8 v0, v0, 0x8

    shr-int/lit8 v1, v5, 0x4

    and-int/lit8 v1, v1, 0xf

    shl-int/lit8 v1, v1, 0x4

    or-int/lit8 v1, v1, 0x8

    and-int/lit8 v3, v5, 0xf

    shl-int/lit8 v3, v3, 0x4

    or-int/lit8 v3, v3, 0x8

    .line 245
    invoke-static {v0, v1, v3}, Lcn/mhook/overlay/LineDetector;->luma(III)F

    move-result v5

    sput v5, Lcn/mhook/overlay/LineDetector;->sClothBr:F

    .line 246
    sget v5, Lcn/mhook/overlay/LineDetector;->threshold:I

    int-to-float v5, v5

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    move v6, v2

    .line 248
    :goto_3
    sget v7, Lcn/mhook/overlay/LineDetector;->H:I

    if-ge v6, v7, :cond_9

    .line 249
    sget v7, Lcn/mhook/overlay/LineDetector;->W:I

    mul-int/2addr v7, v6

    move v8, v2

    .line 250
    :goto_4
    sget v9, Lcn/mhook/overlay/LineDetector;->W:I

    if-ge v8, v9, :cond_8

    add-int v9, v7, v8

    .line 252
    sget-object v10, Lcn/mhook/overlay/LineDetector;->sPx:[I

    aget v10, v10, v9

    .line 253
    invoke-static {v10}, Lcn/mhook/overlay/LineDetector;->luma(I)F

    move-result v11

    .line 254
    sget-object v12, Lcn/mhook/overlay/LineDetector;->sBr:[F

    aput v11, v12, v9

    shr-int/lit8 v12, v10, 0x10

    and-int/lit16 v12, v12, 0xff

    sub-int/2addr v12, v0

    shr-int/lit8 v13, v10, 0x8

    and-int/lit16 v13, v13, 0xff

    sub-int/2addr v13, v1

    and-int/lit16 v10, v10, 0xff

    sub-int/2addr v10, v3

    mul-int/2addr v12, v12

    mul-int/2addr v13, v13

    add-int/2addr v12, v13

    mul-int/2addr v10, v10

    add-int/2addr v12, v10

    const/16 v10, 0x2341

    if-le v12, v10, :cond_4

    move v10, v4

    goto :goto_5

    :cond_4
    move v10, v2

    .line 259
    :goto_5
    sget v12, Lcn/mhook/overlay/LineDetector;->X0:I

    if-lt v8, v12, :cond_5

    sget v12, Lcn/mhook/overlay/LineDetector;->X1:I

    if-gt v8, v12, :cond_5

    sget v12, Lcn/mhook/overlay/LineDetector;->Y0:I

    if-lt v6, v12, :cond_5

    sget v12, Lcn/mhook/overlay/LineDetector;->Y1:I

    if-gt v6, v12, :cond_5

    move v12, v4

    goto :goto_6

    :cond_5
    move v12, v2

    .line 260
    :goto_6
    sget-object v13, Lcn/mhook/overlay/LineDetector;->sNotCloth:[Z

    if-eqz v12, :cond_6

    if-eqz v10, :cond_6

    move v10, v4

    goto :goto_7

    :cond_6
    move v10, v2

    :goto_7
    aput-boolean v10, v13, v9

    .line 261
    sget-object v10, Lcn/mhook/overlay/LineDetector;->sMask:[Z

    if-eqz v12, :cond_7

    sget v12, Lcn/mhook/overlay/LineDetector;->sClothBr:F

    sub-float/2addr v11, v12

    cmpl-float v11, v11, v5

    if-ltz v11, :cond_7

    move v11, v4

    goto :goto_8

    :cond_7
    move v11, v2

    :goto_8
    aput-boolean v11, v10, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_9
    return-void
.end method

.method private static c01(F)F
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p0, v0

    if-gez v1, :cond_0

    return v0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p0, v0

    if-lez v1, :cond_1

    return v0

    :cond_1
    return p0
.end method

.method public static detect(Landroid/graphics/Bitmap;)Lcn/mhook/overlay/LineDetector$Spec;
    .locals 21

    .line 106
    const-string v0, ","

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return-object v1

    .line 109
    :cond_0
    new-instance v2, Lcn/mhook/overlay/LineDetector$Spec;

    invoke-direct {v2}, Lcn/mhook/overlay/LineDetector$Spec;-><init>()V

    .line 111
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    sput v3, Lcn/mhook/overlay/LineDetector;->W:I

    .line 112
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    sput v11, Lcn/mhook/overlay/LineDetector;->H:I

    .line 113
    sget v7, Lcn/mhook/overlay/LineDetector;->W:I

    mul-int v3, v7, v11

    .line 114
    sget-object v4, Lcn/mhook/overlay/LineDetector;->sPx:[I

    if-eqz v4, :cond_1

    array-length v4, v4

    if-eq v4, v3, :cond_2

    .line 115
    :cond_1
    new-array v4, v3, [I

    sput-object v4, Lcn/mhook/overlay/LineDetector;->sPx:[I

    .line 116
    new-array v4, v3, [F

    sput-object v4, Lcn/mhook/overlay/LineDetector;->sBr:[F

    .line 117
    new-array v4, v3, [Z

    sput-object v4, Lcn/mhook/overlay/LineDetector;->sMask:[Z

    .line 118
    new-array v4, v3, [Z

    sput-object v4, Lcn/mhook/overlay/LineDetector;->sNotCloth:[Z

    .line 120
    :cond_2
    sget-object v5, Lcn/mhook/overlay/LineDetector;->sPx:[I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    move v10, v7

    move-object/from16 v4, p0

    invoke-virtual/range {v4 .. v11}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 122
    sget v4, Lcn/mhook/overlay/LineDetector;->W:I

    int-to-float v4, v4

    sget v5, Lcn/mhook/overlay/LineDetector;->roiL:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    sput v4, Lcn/mhook/overlay/LineDetector;->X0:I

    .line 123
    sget v4, Lcn/mhook/overlay/LineDetector;->W:I

    int-to-float v4, v4

    sget v5, Lcn/mhook/overlay/LineDetector;->roiR:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    sput v4, Lcn/mhook/overlay/LineDetector;->X1:I

    .line 124
    sget v4, Lcn/mhook/overlay/LineDetector;->H:I

    int-to-float v4, v4

    sget v5, Lcn/mhook/overlay/LineDetector;->roiT:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    sput v4, Lcn/mhook/overlay/LineDetector;->Y0:I

    .line 125
    sget v4, Lcn/mhook/overlay/LineDetector;->H:I

    int-to-float v4, v4

    sget v5, Lcn/mhook/overlay/LineDetector;->roiB:F

    mul-float/2addr v4, v5

    float-to-int v4, v4

    sput v4, Lcn/mhook/overlay/LineDetector;->Y1:I

    .line 127
    invoke-static {}, Lcn/mhook/overlay/LineDetector;->buildMasks()V

    .line 129
    sget v4, Lcn/mhook/overlay/LineDetector;->W:I

    int-to-float v4, v4

    const v5, 0x3c9374bc    # 0.018f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    sput v4, Lcn/mhook/overlay/LineDetector;->sRBall:I

    const/16 v5, 0xc

    if-ge v4, v5, :cond_3

    .line 130
    sput v5, Lcn/mhook/overlay/LineDetector;->sRBall:I

    .line 131
    :cond_3
    sget v4, Lcn/mhook/overlay/LineDetector;->sRBall:I

    const/16 v5, 0x22

    if-le v4, v5, :cond_4

    sput v5, Lcn/mhook/overlay/LineDetector;->sRBall:I

    .line 133
    :cond_4
    invoke-static {}, Lcn/mhook/overlay/LineDetector;->findBalls()Ljava/util/List;

    move-result-object v4

    .line 134
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcn/mhook/overlay/LineDetector$Ball;

    .line 135
    invoke-static {v6}, Lcn/mhook/overlay/LineDetector;->refineCenter(Lcn/mhook/overlay/LineDetector$Ball;)V

    goto :goto_0

    :cond_5
    const/4 v5, 0x0

    move v6, v5

    move v7, v6

    :goto_1
    if-ge v6, v3, :cond_7

    .line 139
    sget-object v8, Lcn/mhook/overlay/LineDetector;->sMask:[Z

    aget-boolean v8, v8, v6

    if-eqz v8, :cond_6

    add-int/lit8 v7, v7, 0x1

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 143
    :cond_7
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "bmp="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v6, Lcn/mhook/overlay/LineDetector;->W:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v6, "x"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v6, Lcn/mhook/overlay/LineDetector;->H:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " roi="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v6, Lcn/mhook/overlay/LineDetector;->X0:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v6, Lcn/mhook/overlay/LineDetector;->Y0:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, "-"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v6, Lcn/mhook/overlay/LineDetector;->X1:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v6, Lcn/mhook/overlay/LineDetector;->Y1:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " rBall="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v6, Lcn/mhook/overlay/LineDetector;->sRBall:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " clothBr="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v6, Lcn/mhook/overlay/LineDetector;->sClothBr:F

    .line 144
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " maskPx="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " balls="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 146
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sput-object v3, Lcn/mhook/overlay/LineDetector;->lastDebug:Ljava/lang/String;

    .line 149
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcn/mhook/overlay/LineDetector$Ball;

    .line 150
    iget-object v7, v2, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    if-eqz v7, :cond_9

    iget v7, v6, Lcn/mhook/overlay/LineDetector$Ball;->white:I

    iget-object v8, v2, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    iget v8, v8, Lcn/mhook/overlay/LineDetector$Ball;->white:I

    if-le v7, v8, :cond_8

    .line 151
    :cond_9
    iput-object v6, v2, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    goto :goto_2

    .line 155
    :cond_a
    invoke-static {}, Lcn/mhook/overlay/LineDetector;->findGhosts()Ljava/util/List;

    move-result-object v3

    .line 156
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcn/mhook/overlay/LineDetector;->lastDebug:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " ghosts="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sput-object v6, Lcn/mhook/overlay/LineDetector;->lastDebug:Ljava/lang/String;

    .line 157
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move v7, v5

    .line 158
    :goto_3
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x3

    invoke-static {v9, v8}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-ge v7, v8, :cond_b

    .line 159
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [F

    .line 160
    const-string v12, " G"

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, "=("

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    aget v13, v8, v5

    float-to-int v13, v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    aget v11, v8, v11

    float-to-int v11, v11

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ")R"

    .line 161
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    aget v10, v8, v10

    float-to-int v10, v10

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "/"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    aget v8, v8, v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 163
    :cond_b
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcn/mhook/overlay/LineDetector$Ball;

    .line 164
    const-string v12, " b("

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget v13, v8, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    float-to-int v13, v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget v13, v8, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    float-to-int v13, v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ")w"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget v8, v8, Lcn/mhook/overlay/LineDetector$Ball;->white:I

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 166
    :cond_c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcn/mhook/overlay/LineDetector;->lastDebug:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/mhook/overlay/LineDetector;->lastDebug:Ljava/lang/String;

    .line 167
    iput-object v4, v2, Lcn/mhook/overlay/LineDetector$Spec;->balls:Ljava/util/List;

    .line 169
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const v3, 0x4e6e6b28    # 1.0E9f

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    .line 172
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const-wide v12, 0x41cdcd6500000000L    # 1.0E9

    move-object v8, v1

    :goto_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_10

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcn/mhook/overlay/LineDetector$Ball;

    .line 173
    iget-object v15, v2, Lcn/mhook/overlay/LineDetector$Spec;->cue:Lcn/mhook/overlay/LineDetector$Ball;

    if-ne v14, v15, :cond_d

    move-object v15, v2

    move/from16 p0, v5

    move-object/from16 v16, v6

    move/from16 v18, v9

    move/from16 v17, v10

    goto :goto_7

    .line 176
    :cond_d
    iget v15, v14, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    aget v16, v6, v5

    sub-float v15, v15, v16

    move/from16 p0, v5

    move-object/from16 v16, v6

    float-to-double v5, v15

    iget v15, v14, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    aget v17, v16, v11

    sub-float v15, v15, v17

    move/from16 v18, v9

    move/from16 v17, v10

    float-to-double v9, v15

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v5

    .line 177
    aget v9, v16, v17

    move-object v15, v2

    float-to-double v1, v9

    const-wide v19, 0x3ff4cccccccccccdL    # 1.3

    mul-double v1, v1, v19

    cmpg-double v1, v5, v1

    if-ltz v1, :cond_f

    const-wide v19, 0x4008cccccccccccdL    # 3.1

    float-to-double v1, v9

    mul-double v1, v1, v19

    cmpl-double v1, v5, v1

    if-lez v1, :cond_e

    goto :goto_7

    .line 180
    :cond_e
    iget v1, v14, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    aget v2, v16, v17

    add-float/2addr v1, v2

    float-to-double v1, v1

    sub-double/2addr v5, v1

    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v1

    cmpg-double v5, v1, v12

    if-gez v5, :cond_f

    move-wide v12, v1

    move-object v8, v14

    :cond_f
    :goto_7
    move/from16 v5, p0

    move-object v2, v15

    move-object/from16 v6, v16

    move/from16 v10, v17

    move/from16 v9, v18

    const/4 v1, 0x0

    goto :goto_6

    :cond_10
    move-object v15, v2

    move/from16 p0, v5

    move-object/from16 v16, v6

    move/from16 v18, v9

    move/from16 v17, v10

    if-eqz v8, :cond_12

    const-wide/high16 v1, 0x4028000000000000L    # 12.0

    cmpl-double v1, v12, v1

    if-lez v1, :cond_11

    goto :goto_8

    :cond_11
    double-to-float v1, v12

    .line 189
    aget v2, v16, v18

    const v5, 0x3ca3d70a    # 0.02f

    mul-float/2addr v2, v5

    sub-float/2addr v1, v2

    cmpg-float v2, v1, v3

    if-gez v2, :cond_12

    .line 192
    iput-object v8, v15, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    .line 193
    aget v2, v16, p0

    iput v2, v15, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    .line 194
    aget v2, v16, v11

    iput v2, v15, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    .line 195
    aget v2, v16, v17

    iput v2, v15, Lcn/mhook/overlay/LineDetector$Spec;->ghostR:F

    move v3, v1

    :cond_12
    :goto_8
    move/from16 v5, p0

    move-object v2, v15

    move/from16 v10, v17

    move/from16 v9, v18

    const/4 v1, 0x0

    goto/16 :goto_5

    :cond_13
    move-object v15, v2

    move/from16 p0, v5

    move/from16 v18, v9

    move/from16 v17, v10

    .line 199
    invoke-virtual {v15}, Lcn/mhook/overlay/LineDetector$Spec;->ok()Z

    move-result v0

    if-nez v0, :cond_14

    .line 200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcn/mhook/overlay/LineDetector;->lastDebug:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pairFail"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcn/mhook/overlay/LineDetector;->lastDebug:Ljava/lang/String;

    return-object v15

    .line 205
    :cond_14
    iget-object v0, v15, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget v0, v0, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    iget v1, v15, Lcn/mhook/overlay/LineDetector$Spec;->ghostX:F

    sub-float/2addr v0, v1

    iget-object v1, v15, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget v1, v1, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    iget v2, v15, Lcn/mhook/overlay/LineDetector$Spec;->ghostY:F

    sub-float/2addr v1, v2

    float-to-double v2, v0

    float-to-double v4, v1

    .line 206
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_15

    const/4 v10, 0x0

    .line 208
    iput-object v10, v15, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    return-object v15

    :cond_15
    div-float/2addr v0, v2

    div-float/2addr v1, v2

    .line 213
    iget-object v2, v15, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget v2, v2, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    iget-object v3, v15, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget v3, v3, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    invoke-static {v2, v3, v0, v1}, Lcn/mhook/overlay/LineDetector;->reachToRoi(FFFF)F

    move-result v2

    .line 214
    iget-object v3, v15, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget v3, v3, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    iget-object v4, v15, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget v4, v4, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    iget-object v5, v15, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget v5, v5, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    mul-float v6, v0, v2

    add-float/2addr v5, v6

    iget-object v6, v15, Lcn/mhook/overlay/LineDetector$Spec;->target:Lcn/mhook/overlay/LineDetector$Ball;

    iget v6, v6, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    mul-float/2addr v2, v1

    add-float/2addr v6, v2

    const/4 v2, 0x4

    new-array v2, v2, [F

    aput v3, v2, p0

    aput v4, v2, v11

    aput v5, v2, v17

    aput v6, v2, v18

    iput-object v2, v15, Lcn/mhook/overlay/LineDetector$Spec;->targetLine:[F

    .line 217
    invoke-static {v15, v0, v1}, Lcn/mhook/overlay/LineDetector;->buildCueLine(Lcn/mhook/overlay/LineDetector$Spec;FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v15

    :catchall_0
    move-exception v0

    .line 220
    const-string v1, "LineDetector"

    const-string v2, "detect failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v10, 0x0

    return-object v10
.end method

.method private static findBalls()Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcn/mhook/overlay/LineDetector$Ball;",
            ">;"
        }
    .end annotation

    .line 274
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 275
    sget v1, Lcn/mhook/overlay/LineDetector;->sRBall:I

    mul-int v2, v1, v1

    .line 277
    sget v3, Lcn/mhook/overlay/LineDetector;->Y0:I

    add-int/2addr v3, v1

    :goto_0
    sget v4, Lcn/mhook/overlay/LineDetector;->Y1:I

    sub-int/2addr v4, v1

    if-gt v3, v4, :cond_7

    .line 278
    sget v4, Lcn/mhook/overlay/LineDetector;->X0:I

    add-int/2addr v4, v1

    :goto_1
    sget v5, Lcn/mhook/overlay/LineDetector;->X1:I

    sub-int/2addr v5, v1

    if-gt v4, v5, :cond_6

    .line 279
    sget-object v5, Lcn/mhook/overlay/LineDetector;->sNotCloth:[Z

    sget v6, Lcn/mhook/overlay/LineDetector;->W:I

    mul-int/2addr v6, v3

    add-int/2addr v6, v4

    aget-boolean v5, v5, v6

    if-nez v5, :cond_0

    goto :goto_5

    :cond_0
    neg-int v5, v1

    const/4 v6, 0x0

    move v9, v5

    move v7, v6

    move v8, v7

    :goto_2
    if-gt v9, v1, :cond_4

    move v10, v5

    :goto_3
    if-gt v10, v1, :cond_3

    mul-int v11, v10, v10

    mul-int v12, v9, v9

    add-int/2addr v11, v12

    if-le v11, v2, :cond_1

    goto :goto_4

    :cond_1
    add-int v11, v3, v9

    .line 288
    sget v12, Lcn/mhook/overlay/LineDetector;->W:I

    mul-int/2addr v11, v12

    add-int v12, v4, v10

    add-int/2addr v11, v12

    add-int/lit8 v6, v6, 0x1

    .line 290
    sget-object v12, Lcn/mhook/overlay/LineDetector;->sNotCloth:[Z

    aget-boolean v12, v12, v11

    if-eqz v12, :cond_2

    sget-object v12, Lcn/mhook/overlay/LineDetector;->sBr:[F

    aget v12, v12, v11

    const/high16 v13, 0x42480000    # 50.0f

    cmpl-float v12, v12, v13

    if-lez v12, :cond_2

    add-int/lit8 v7, v7, 0x1

    .line 292
    sget-object v12, Lcn/mhook/overlay/LineDetector;->sPx:[I

    aget v11, v12, v11

    invoke-static {v11}, Lcn/mhook/overlay/LineDetector;->isWhitish(I)Z

    move-result v11

    if-eqz v11, :cond_2

    add-int/lit8 v8, v8, 0x1

    :cond_2
    :goto_4
    add-int/lit8 v10, v10, 0x2

    goto :goto_3

    :cond_3
    add-int/lit8 v9, v9, 0x2

    goto :goto_2

    :cond_4
    if-lez v6, :cond_5

    mul-int/lit8 v7, v7, 0x64

    .line 298
    div-int/2addr v7, v6

    const/16 v5, 0x48

    if-lt v7, v5, :cond_5

    .line 299
    new-instance v5, Lcn/mhook/overlay/LineDetector$Ball;

    invoke-direct {v5}, Lcn/mhook/overlay/LineDetector$Ball;-><init>()V

    int-to-float v7, v4

    .line 300
    iput v7, v5, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    int-to-float v7, v3

    .line 301
    iput v7, v5, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    int-to-float v7, v1

    .line 302
    iput v7, v5, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    mul-int/lit8 v8, v8, 0x64

    .line 303
    div-int/2addr v8, v6

    iput v8, v5, Lcn/mhook/overlay/LineDetector$Ball;->white:I

    .line 304
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_5
    add-int/lit8 v4, v4, 0x3

    goto :goto_1

    :cond_6
    add-int/lit8 v3, v3, 0x3

    goto :goto_0

    .line 309
    :cond_7
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 310
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcn/mhook/overlay/LineDetector$Ball;

    .line 312
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcn/mhook/overlay/LineDetector$Ball;

    .line 313
    iget v6, v3, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    iget v7, v5, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    sub-float/2addr v6, v7

    float-to-double v6, v6

    iget v8, v3, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    iget v9, v5, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    int-to-double v8, v1

    const-wide v10, 0x3ff199999999999aL    # 1.1

    mul-double/2addr v8, v10

    cmpg-double v6, v6, v8

    if-gez v6, :cond_9

    goto :goto_7

    :cond_a
    const/4 v5, 0x0

    :goto_7
    if-nez v5, :cond_b

    .line 319
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 320
    :cond_b
    iget v4, v3, Lcn/mhook/overlay/LineDetector$Ball;->white:I

    iget v6, v5, Lcn/mhook/overlay/LineDetector$Ball;->white:I

    if-le v4, v6, :cond_8

    .line 321
    iget v4, v3, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    iput v4, v5, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    .line 322
    iget v4, v3, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    iput v4, v5, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    .line 323
    iget v3, v3, Lcn/mhook/overlay/LineDetector$Ball;->white:I

    iput v3, v5, Lcn/mhook/overlay/LineDetector$Ball;->white:I

    goto :goto_6

    :cond_c
    return-object v2
.end method

.method private static findGhosts()Ljava/util/List;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation

    .line 370
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 371
    sget v1, Lcn/mhook/overlay/LineDetector;->sRBall:I

    .line 373
    sget v2, Lcn/mhook/overlay/LineDetector;->Y0:I

    add-int/2addr v2, v1

    :goto_0
    sget v3, Lcn/mhook/overlay/LineDetector;->Y1:I

    sub-int/2addr v3, v1

    const/16 v4, 0xa

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-gt v2, v3, :cond_4

    .line 374
    sget v3, Lcn/mhook/overlay/LineDetector;->X0:I

    add-int/2addr v3, v1

    :goto_1
    sget v7, Lcn/mhook/overlay/LineDetector;->X1:I

    sub-int/2addr v7, v1

    if-gt v3, v7, :cond_3

    const/4 v7, -0x1

    :goto_2
    if-gt v7, v6, :cond_2

    mul-int/lit8 v8, v7, 0x2

    add-int/2addr v8, v1

    if-ge v8, v4, :cond_0

    goto :goto_3

    .line 380
    :cond_0
    invoke-static {v3, v2, v8}, Lcn/mhook/overlay/LineDetector;->ringScore(III)[F

    move-result-object v9

    .line 381
    aget v10, v9, v5

    const v11, 0x3f147ae1    # 0.58f

    cmpl-float v11, v10, v11

    if-ltz v11, :cond_1

    aget v9, v9, v6

    const v11, 0x3ed70a3d    # 0.42f

    cmpg-float v11, v9, v11

    if-gtz v11, :cond_1

    int-to-float v11, v3

    int-to-float v12, v2

    int-to-float v8, v8

    const/high16 v13, 0x42c80000    # 100.0f

    mul-float/2addr v10, v13

    const/high16 v13, 0x42200000    # 40.0f

    mul-float/2addr v9, v13

    sub-float/2addr v10, v9

    const/4 v9, 0x4

    .line 382
    new-array v9, v9, [F

    aput v11, v9, v5

    aput v12, v9, v6

    const/4 v11, 0x2

    aput v8, v9, v11

    const/4 v8, 0x3

    aput v10, v9, v8

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_3
    add-int/lit8 v7, v7, 0x2

    goto :goto_2

    :cond_2
    add-int/lit8 v3, v3, 0x6

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x6

    goto :goto_0

    .line 388
    :cond_4
    new-instance v2, Lcn/mhook/overlay/LineDetector$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcn/mhook/overlay/LineDetector$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v2}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 389
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 390
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [F

    .line 392
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [F

    .line 393
    aget v9, v3, v5

    aget v10, v8, v5

    sub-float/2addr v9, v10

    float-to-double v9, v9

    aget v11, v3, v6

    aget v8, v8, v6

    sub-float/2addr v11, v8

    float-to-double v11, v11

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    int-to-double v10, v1

    const-wide v12, 0x3ff999999999999aL    # 1.6

    mul-double/2addr v10, v12

    cmpg-double v8, v8, v10

    if-gez v8, :cond_6

    goto :goto_4

    .line 399
    :cond_7
    invoke-static {v3}, Lcn/mhook/overlay/LineDetector;->refineGhost([F)[F

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 401
    :goto_4
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lt v3, v4, :cond_5

    .line 405
    :cond_8
    new-instance v0, Lcn/mhook/overlay/LineDetector$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcn/mhook/overlay/LineDetector$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v2, v0}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    return-object v2
.end method

.method private static isWhitish(I)Z
    .locals 3

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    .line 268
    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    sub-int p0, v2, p0

    const/16 v0, 0x2d

    if-ge p0, v0, :cond_0

    const/16 p0, 0x96

    if-le v2, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$findGhosts$0([F[F)I
    .locals 1

    const/4 v0, 0x3

    .line 388
    aget p1, p1, v0

    aget p0, p0, v0

    invoke-static {p1, p0}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$findGhosts$1([F)Z
    .locals 1

    const/4 v0, 0x3

    .line 405
    aget p0, p0, v0

    const/high16 v0, 0x41f00000    # 30.0f

    cmpg-float p0, p0, v0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static luma(I)F
    .locals 2

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    mul-int/lit8 v0, v0, 0x1e

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    mul-int/lit8 v1, v1, 0x3b

    add-int/2addr v0, v1

    and-int/lit16 p0, p0, 0xff

    mul-int/lit8 p0, p0, 0xb

    add-int/2addr v0, p0

    int-to-float p0, v0

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p0, v0

    return p0
.end method

.method private static luma(III)F
    .locals 0

    mul-int/lit8 p0, p0, 0x1e

    mul-int/lit8 p1, p1, 0x3b

    add-int/2addr p0, p1

    mul-int/lit8 p2, p2, 0xb

    add-int/2addr p0, p2

    int-to-float p0, p0

    const/high16 p1, 0x42c80000    # 100.0f

    div-float/2addr p0, p1

    return p0
.end method

.method private static reachToRoi(FFFF)F
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 552
    :goto_0
    sget v2, Lcn/mhook/overlay/LineDetector;->maxLen:I

    add-int/lit16 v2, v2, 0x258

    if-ge v1, v2, :cond_1

    int-to-float v2, v1

    mul-float v3, p2, v2

    add-float/2addr v3, p0

    mul-float v4, p3, v2

    add-float/2addr v4, p1

    .line 554
    sget v5, Lcn/mhook/overlay/LineDetector;->X0:I

    int-to-float v5, v5

    cmpg-float v5, v3, v5

    if-ltz v5, :cond_1

    sget v5, Lcn/mhook/overlay/LineDetector;->Y0:I

    int-to-float v5, v5

    cmpg-float v5, v4, v5

    if-ltz v5, :cond_1

    sget v5, Lcn/mhook/overlay/LineDetector;->X1:I

    int-to-float v5, v5

    cmpl-float v3, v3, v5

    if-gtz v3, :cond_1

    sget v3, Lcn/mhook/overlay/LineDetector;->Y1:I

    int-to-float v3, v3

    cmpl-float v3, v4, v3

    if-lez v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x4

    move v0, v2

    goto :goto_0

    :cond_1
    :goto_1
    const/high16 p0, 0x42a00000    # 80.0f

    .line 559
    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private static refineCenter(Lcn/mhook/overlay/LineDetector$Ball;)V
    .locals 28

    move-object/from16 v0, p0

    .line 331
    iget v1, v0, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    const/high16 v2, 0x40a00000    # 5.0f

    sub-float/2addr v1, v2

    iget v2, v0, Lcn/mhook/overlay/LineDetector$Ball;->r:F

    const/high16 v3, 0x41100000    # 9.0f

    add-float/2addr v2, v3

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x5

    if-ge v4, v5, :cond_7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    :goto_1
    const/16 v13, 0x48

    if-ge v7, v13, :cond_4

    int-to-double v13, v7

    const-wide v15, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v13, v15

    const-wide/high16 v15, 0x4042000000000000L    # 36.0

    div-double/2addr v13, v15

    .line 336
    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    move/from16 v17, v4

    float-to-double v3, v1

    const-wide/high16 v18, -0x4010000000000000L    # -1.0

    move-wide/from16 v20, v18

    const-wide/16 v22, 0x0

    :goto_2
    float-to-double v5, v2

    cmpg-double v5, v3, v5

    if-gtz v5, :cond_2

    .line 339
    iget v5, v0, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    float-to-double v5, v5

    mul-double v24, v15, v3

    add-double v5, v5, v24

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    iget v6, v0, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    move/from16 v24, v1

    move/from16 v25, v2

    float-to-double v1, v6

    mul-double v26, v13, v3

    add-double v1, v1, v26

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    const/4 v2, 0x1

    if-lt v5, v2, :cond_1

    if-lt v1, v2, :cond_1

    .line 340
    sget v6, Lcn/mhook/overlay/LineDetector;->W:I

    move/from16 v26, v2

    add-int/lit8 v2, v6, -0x1

    if-ge v5, v2, :cond_1

    sget v2, Lcn/mhook/overlay/LineDetector;->H:I

    add-int/lit8 v2, v2, -0x1

    if-lt v1, v2, :cond_0

    goto :goto_3

    .line 343
    :cond_0
    sget-object v2, Lcn/mhook/overlay/LineDetector;->sBr:[F

    mul-int v27, v1, v6

    add-int v27, v27, v5

    add-int/lit8 v27, v27, 0x1

    aget v27, v2, v27

    mul-int/2addr v6, v1

    add-int/2addr v6, v5

    add-int/lit8 v6, v6, -0x1

    aget v2, v2, v6

    sub-float v27, v27, v2

    invoke-static/range {v27 .. v27}, Ljava/lang/Math;->abs(F)F

    move-result v2

    sget-object v6, Lcn/mhook/overlay/LineDetector;->sBr:[F

    add-int/lit8 v26, v1, 0x1

    sget v27, Lcn/mhook/overlay/LineDetector;->W:I

    mul-int v26, v26, v27

    add-int v26, v26, v5

    aget v26, v6, v26

    add-int/lit8 v1, v1, -0x1

    mul-int v1, v1, v27

    add-int/2addr v1, v5

    aget v1, v6, v1

    sub-float v26, v26, v1

    .line 344
    invoke-static/range {v26 .. v26}, Ljava/lang/Math;->abs(F)F

    move-result v1

    add-float/2addr v2, v1

    float-to-double v1, v2

    cmpl-double v5, v1, v20

    if-lez v5, :cond_1

    move-wide/from16 v20, v1

    move-wide/from16 v18, v3

    :cond_1
    :goto_3
    const-wide/high16 v1, 0x3fe8000000000000L    # 0.75

    add-double/2addr v3, v1

    move/from16 v1, v24

    move/from16 v2, v25

    goto :goto_2

    :cond_2
    move/from16 v24, v1

    move/from16 v25, v2

    cmpl-double v1, v18, v22

    if-lez v1, :cond_3

    const-wide/high16 v1, 0x4034000000000000L    # 20.0

    cmpl-double v1, v20, v1

    if-lez v1, :cond_3

    .line 351
    iget v1, v0, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    float-to-double v1, v1

    mul-double v15, v15, v18

    add-double/2addr v1, v15

    add-double/2addr v9, v1

    .line 352
    iget v1, v0, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    float-to-double v1, v1

    mul-double v13, v13, v18

    add-double/2addr v1, v13

    add-double/2addr v11, v1

    add-int/lit8 v8, v8, 0x1

    :cond_3
    add-int/lit8 v7, v7, 0x1

    move/from16 v4, v17

    move/from16 v1, v24

    move/from16 v2, v25

    goto/16 :goto_1

    :cond_4
    move/from16 v24, v1

    move/from16 v25, v2

    move/from16 v17, v4

    const/16 v1, 0x1e

    if-ge v8, v1, :cond_5

    goto :goto_4

    :cond_5
    int-to-double v1, v8

    div-double/2addr v9, v1

    .line 359
    invoke-static {v9, v10}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v3, v3

    div-double/2addr v11, v1

    invoke-static {v11, v12}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    int-to-float v2, v3

    .line 360
    iget v3, v0, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    cmpl-float v3, v2, v3

    if-nez v3, :cond_6

    int-to-float v3, v1

    iget v4, v0, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    cmpl-float v3, v3, v4

    if-nez v3, :cond_6

    goto :goto_4

    .line 363
    :cond_6
    iput v2, v0, Lcn/mhook/overlay/LineDetector$Ball;->x:F

    int-to-float v1, v1

    .line 364
    iput v1, v0, Lcn/mhook/overlay/LineDetector$Ball;->y:F

    add-int/lit8 v4, v17, 0x1

    move/from16 v1, v24

    move/from16 v2, v25

    goto/16 :goto_0

    :cond_7
    :goto_4
    return-void
.end method

.method private static refineGhost([F)[F
    .locals 18

    const/4 v0, 0x0

    .line 411
    aget v1, p0, v0

    const/4 v2, 0x1

    aget v3, p0, v2

    const/4 v4, 0x2

    aget v5, p0, v4

    const/4 v6, 0x3

    aget v7, p0, v6

    const/4 v8, -0x4

    move v9, v8

    :goto_0
    const/4 v10, 0x4

    if-gt v9, v10, :cond_4

    move v11, v8

    :goto_1
    if-gt v11, v10, :cond_3

    const/4 v12, -0x3

    :goto_2
    if-gt v12, v10, :cond_2

    .line 415
    aget v13, p0, v4

    float-to-int v13, v13

    add-int/2addr v13, v12

    const/16 v14, 0xa

    if-ge v13, v14, :cond_0

    goto :goto_3

    .line 419
    :cond_0
    aget v14, p0, v0

    float-to-int v14, v14

    add-int/2addr v14, v11

    aget v15, p0, v2

    float-to-int v15, v15

    add-int/2addr v15, v9

    invoke-static {v14, v15, v13}, Lcn/mhook/overlay/LineDetector;->ringScore(III)[F

    move-result-object v14

    .line 420
    aget v15, v14, v0

    const/high16 v16, 0x42c80000    # 100.0f

    mul-float v16, v16, v15

    aget v14, v14, v2

    const/high16 v17, 0x42200000    # 40.0f

    mul-float v17, v17, v14

    sub-float v16, v16, v17

    const v17, 0x3f0ccccd    # 0.55f

    cmpl-float v15, v15, v17

    if-ltz v15, :cond_1

    const v15, 0x3ee66666    # 0.45f

    cmpg-float v14, v14, v15

    if-gtz v14, :cond_1

    cmpl-float v14, v16, v7

    if-lez v14, :cond_1

    .line 423
    aget v1, p0, v0

    int-to-float v3, v11

    add-float/2addr v1, v3

    .line 424
    aget v3, p0, v2

    int-to-float v5, v9

    add-float/2addr v3, v5

    int-to-float v5, v13

    move/from16 v7, v16

    :cond_1
    :goto_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v11, v11, 0x2

    goto :goto_1

    :cond_3
    add-int/lit8 v9, v9, 0x2

    goto :goto_0

    .line 430
    :cond_4
    new-array v8, v10, [F

    aput v1, v8, v0

    aput v3, v8, v2

    aput v5, v8, v4

    aput v7, v8, v6

    return-object v8
.end method

.method public static release()V
    .locals 1

    const/4 v0, 0x0

    .line 97
    sput-object v0, Lcn/mhook/overlay/LineDetector;->sPx:[I

    .line 98
    sput-object v0, Lcn/mhook/overlay/LineDetector;->sBr:[F

    .line 99
    sput-object v0, Lcn/mhook/overlay/LineDetector;->sMask:[Z

    .line 100
    sput-object v0, Lcn/mhook/overlay/LineDetector;->sNotCloth:[Z

    return-void
.end method

.method private static ringScore(III)[F
    .locals 18

    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_0
    const/16 v7, 0x48

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    if-ge v4, v7, :cond_2

    int-to-double v10, v4

    mul-double/2addr v10, v8

    const-wide/high16 v7, 0x4042000000000000L    # 36.0

    div-double/2addr v10, v7

    int-to-double v7, v0

    int-to-double v12, v2

    .line 438
    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    mul-double/2addr v14, v12

    add-double/2addr v7, v14

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide v7

    long-to-int v7, v7

    int-to-double v8, v1

    .line 439
    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v12, v10

    add-double/2addr v8, v12

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v8

    long-to-int v8, v8

    if-ltz v7, :cond_1

    if-ltz v8, :cond_1

    .line 440
    sget v9, Lcn/mhook/overlay/LineDetector;->W:I

    if-ge v7, v9, :cond_1

    sget v10, Lcn/mhook/overlay/LineDetector;->H:I

    if-lt v8, v10, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 444
    sget-object v10, Lcn/mhook/overlay/LineDetector;->sMask:[Z

    mul-int/2addr v8, v9

    add-int/2addr v8, v7

    aget-boolean v7, v10, v8

    if-eqz v7, :cond_1

    add-int/lit8 v6, v6, 0x1

    :cond_1
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x2

    if-nez v5, :cond_3

    .line 449
    new-array v0, v4, [F

    fill-array-data v0, :array_0

    return-object v0

    :cond_3
    int-to-float v6, v6

    int-to-float v5, v5

    div-float/2addr v6, v5

    int-to-double v10, v2

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v10, v12

    double-to-int v2, v10

    const/4 v5, 0x3

    .line 453
    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    :goto_2
    const/16 v11, 0x24

    if-ge v5, v11, :cond_6

    int-to-double v11, v5

    mul-double/2addr v11, v8

    const-wide/high16 v13, 0x4032000000000000L    # 18.0

    div-double/2addr v11, v13

    int-to-double v13, v0

    int-to-double v8, v2

    .line 456
    invoke-static {v11, v12}, Ljava/lang/Math;->cos(D)D

    move-result-wide v16

    mul-double v16, v16, v8

    add-double v13, v13, v16

    invoke-static {v13, v14}, Ljava/lang/Math;->round(D)J

    move-result-wide v13

    long-to-int v13, v13

    const/4 v14, 0x0

    int-to-double v3, v1

    .line 457
    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    mul-double/2addr v8, v11

    add-double/2addr v3, v8

    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    long-to-int v3, v3

    if-ltz v13, :cond_5

    if-ltz v3, :cond_5

    .line 458
    sget v4, Lcn/mhook/overlay/LineDetector;->W:I

    if-ge v13, v4, :cond_5

    sget v8, Lcn/mhook/overlay/LineDetector;->H:I

    if-lt v3, v8, :cond_4

    goto :goto_3

    :cond_4
    add-int/lit8 v7, v7, 0x1

    .line 462
    sget-object v8, Lcn/mhook/overlay/LineDetector;->sMask:[Z

    mul-int/2addr v3, v4

    add-int/2addr v3, v13

    aget-boolean v3, v8, v3

    if-eqz v3, :cond_5

    add-int/lit8 v10, v10, 0x1

    :cond_5
    :goto_3
    add-int/lit8 v5, v5, 0x1

    const/4 v4, 0x2

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    goto :goto_2

    :cond_6
    const/4 v14, 0x0

    if-nez v7, :cond_7

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_7
    int-to-float v0, v10

    int-to-float v1, v7

    div-float/2addr v0, v1

    :goto_4
    const/4 v1, 0x2

    .line 467
    new-array v1, v1, [F

    aput v6, v1, v14

    const/4 v2, 0x1

    aput v0, v1, v2

    return-object v1

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static roiNormalized()Landroid/graphics/RectF;
    .locals 5

    .line 42
    new-instance v0, Landroid/graphics/RectF;

    sget v1, Lcn/mhook/overlay/LineDetector;->roiL:F

    sget v2, Lcn/mhook/overlay/LineDetector;->roiT:F

    sget v3, Lcn/mhook/overlay/LineDetector;->roiR:F

    sget v4, Lcn/mhook/overlay/LineDetector;->roiB:F

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public static setRoiNormalized(Landroid/graphics/RectF;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    .line 49
    :cond_0
    iget v0, p0, Landroid/graphics/RectF;->left:F

    invoke-static {v0}, Lcn/mhook/overlay/LineDetector;->c01(F)F

    move-result v0

    sput v0, Lcn/mhook/overlay/LineDetector;->roiL:F

    .line 50
    iget v0, p0, Landroid/graphics/RectF;->top:F

    invoke-static {v0}, Lcn/mhook/overlay/LineDetector;->c01(F)F

    move-result v0

    sput v0, Lcn/mhook/overlay/LineDetector;->roiT:F

    .line 51
    iget v0, p0, Landroid/graphics/RectF;->right:F

    invoke-static {v0}, Lcn/mhook/overlay/LineDetector;->c01(F)F

    move-result v0

    sput v0, Lcn/mhook/overlay/LineDetector;->roiR:F

    .line 52
    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    invoke-static {p0}, Lcn/mhook/overlay/LineDetector;->c01(F)F

    move-result p0

    sput p0, Lcn/mhook/overlay/LineDetector;->roiB:F

    .line 53
    sget p0, Lcn/mhook/overlay/LineDetector;->roiR:F

    sget v0, Lcn/mhook/overlay/LineDetector;->roiL:F

    const v1, 0x3ca3d70a    # 0.02f

    add-float/2addr v0, v1

    cmpg-float p0, p0, v0

    if-gez p0, :cond_1

    .line 54
    sget p0, Lcn/mhook/overlay/LineDetector;->roiL:F

    add-float/2addr p0, v1

    sput p0, Lcn/mhook/overlay/LineDetector;->roiR:F

    .line 56
    :cond_1
    sget p0, Lcn/mhook/overlay/LineDetector;->roiB:F

    sget v0, Lcn/mhook/overlay/LineDetector;->roiT:F

    add-float/2addr v0, v1

    cmpg-float p0, p0, v0

    if-gez p0, :cond_2

    .line 57
    sget p0, Lcn/mhook/overlay/LineDetector;->roiT:F

    add-float/2addr p0, v1

    sput p0, Lcn/mhook/overlay/LineDetector;->roiB:F

    :cond_2
    :goto_0
    return-void
.end method
