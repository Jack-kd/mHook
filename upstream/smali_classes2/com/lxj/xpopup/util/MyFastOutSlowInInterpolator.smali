.class public Lcom/lxj/xpopup/util/MyFastOutSlowInInterpolator;
.super Ljava/lang/Object;
.source "MyFastOutSlowInInterpolator.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# instance fields
.field private final VALUES:[F

.field private final mStepSize:F


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xb

    .line 7
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/lxj/xpopup/util/MyFastOutSlowInInterpolator;->VALUES:[F

    .line 24
    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v1, v0

    iput v1, p0, Lcom/lxj/xpopup/util/MyFastOutSlowInInterpolator;->mStepSize:F

    return-void

    :array_0
    .array-data 4
        0x0
        0x3e1b3d08    # 0.1516f
        0x3e6631f9    # 0.2248f
        0x3ea04ea5    # 0.3131f
        0x3ed0ff97    # 0.4082f
        0x3f000000    # 0.5f
        0x3f270a3d    # 0.6525f
        0x3f4339c1    # 0.7626f
        0x3f65dcc6    # 0.8979f
        0x3f7a0275    # 0.9766f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 3

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_1

    return v0

    .line 38
    :cond_1
    iget-object v0, p0, Lcom/lxj/xpopup/util/MyFastOutSlowInInterpolator;->VALUES:[F

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    float-to-int v1, v1

    array-length v0, v0

    add-int/lit8 v0, v0, -0x2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v1, v0

    .line 41
    iget v2, p0, Lcom/lxj/xpopup/util/MyFastOutSlowInInterpolator;->mStepSize:F

    mul-float/2addr v1, v2

    sub-float/2addr p1, v1

    div-float/2addr p1, v2

    .line 46
    iget-object v1, p0, Lcom/lxj/xpopup/util/MyFastOutSlowInInterpolator;->VALUES:[F

    aget v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    aget v0, v1, v0

    sub-float/2addr v0, v2

    mul-float/2addr p1, v0

    add-float/2addr v2, p1

    return v2
.end method
