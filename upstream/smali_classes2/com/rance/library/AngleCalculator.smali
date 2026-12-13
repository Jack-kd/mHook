.class public Lcom/rance/library/AngleCalculator;
.super Ljava/lang/Object;
.source "AngleCalculator.java"


# instance fields
.field private angleStartEqualsEnd:Z

.field private averageAngleRadians:D

.field private startAngleRadians:D


# direct methods
.method public constructor <init>(FFI)V
    .locals 4

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sub-float v0, p2, p1

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 19
    :goto_0
    iput-boolean v0, p0, Lcom/rance/library/AngleCalculator;->angleStartEqualsEnd:Z

    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p1, v0

    rem-float/2addr p2, v0

    float-to-double v2, p1

    .line 22
    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/rance/library/AngleCalculator;->startAngleRadians:D

    float-to-double p1, p2

    .line 23
    invoke-static {p1, p2}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide p1

    if-le p3, v1, :cond_1

    .line 25
    iget-wide v0, p0, Lcom/rance/library/AngleCalculator;->startAngleRadians:D

    sub-double v0, p1, v0

    add-int/lit8 v2, p3, -0x1

    int-to-double v2, v2

    div-double/2addr v0, v2

    iput-wide v0, p0, Lcom/rance/library/AngleCalculator;->averageAngleRadians:D

    .line 26
    invoke-direct {p0, p1, p2, p3}, Lcom/rance/library/AngleCalculator;->regulateAverageAngle(DI)V

    :cond_1
    return-void
.end method

.method private getCurrentAngle(I)D
    .locals 6

    .line 78
    iget-wide v0, p0, Lcom/rance/library/AngleCalculator;->startAngleRadians:D

    iget-wide v2, p0, Lcom/rance/library/AngleCalculator;->averageAngleRadians:D

    add-int/lit8 p1, p1, -0x1

    int-to-double v4, p1

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    return-wide v0
.end method

.method private regulateAverageAngle(DI)V
    .locals 4

    .line 63
    iget-boolean v0, p0, Lcom/rance/library/AngleCalculator;->angleStartEqualsEnd:Z

    if-nez v0, :cond_1

    iget-wide v0, p0, Lcom/rance/library/AngleCalculator;->startAngleRadians:D

    cmpl-double p1, v0, p1

    if-nez p1, :cond_1

    const-wide p1, 0x401921fb54442d18L    # 6.283185307179586

    int-to-double v0, p3

    div-double/2addr p1, v0

    .line 65
    iget-wide v0, p0, Lcom/rance/library/AngleCalculator;->averageAngleRadians:D

    const-wide/16 v2, 0x0

    cmpg-double p3, v0, v2

    if-gez p3, :cond_0

    neg-double p1, p1

    .line 66
    iput-wide p1, p0, Lcom/rance/library/AngleCalculator;->averageAngleRadians:D

    return-void

    .line 68
    :cond_0
    iput-wide p1, p0, Lcom/rance/library/AngleCalculator;->averageAngleRadians:D

    :cond_1
    return-void
.end method


# virtual methods
.method public getMoveX(II)I
    .locals 6

    .line 36
    invoke-direct {p0, p2}, Lcom/rance/library/AngleCalculator;->getCurrentAngle(I)D

    move-result-wide v0

    .line 38
    iget-wide v2, p0, Lcom/rance/library/AngleCalculator;->averageAngleRadians:D

    const-wide/16 v4, 0x0

    cmpl-double v2, v2, v4

    if-nez v2, :cond_0

    .line 39
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    int-to-double v2, p1

    mul-double/2addr v0, v2

    double-to-int p1, v0

    mul-int/2addr p1, p2

    return p1

    .line 41
    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    int-to-double p1, p1

    mul-double/2addr v0, p1

    double-to-int p1, v0

    return p1
.end method

.method public getMoveY(II)I
    .locals 6

    .line 47
    invoke-direct {p0, p2}, Lcom/rance/library/AngleCalculator;->getCurrentAngle(I)D

    move-result-wide v0

    .line 49
    iget-wide v2, p0, Lcom/rance/library/AngleCalculator;->averageAngleRadians:D

    const-wide/16 v4, 0x0

    cmpl-double v2, v2, v4

    if-nez v2, :cond_0

    .line 50
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    int-to-double v2, p1

    mul-double/2addr v0, v2

    double-to-int p1, v0

    mul-int/2addr p1, p2

    return p1

    .line 52
    :cond_0
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    int-to-double p1, p1

    mul-double/2addr v0, p1

    double-to-int p1, v0

    return p1
.end method
