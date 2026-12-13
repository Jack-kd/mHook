.class public Lcom/qmuiteam/qmui/util/QMUIColorHelper;
.super Ljava/lang/Object;
.source "QMUIColorHelper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static colorToString(I)Ljava/lang/String;
    .locals 1

    .line 84
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "#%08X"

    invoke-static {v0, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static computeColor(IIF)I
    .locals 4

    const/4 v0, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    .line 56
    invoke-static {p2, v0, v1}, Lcom/qmuiteam/qmui/util/QMUILangHelper;->constrain(FFF)F

    move-result p2

    .line 58
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    .line 59
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    sub-int/2addr v1, v0

    int-to-float v1, v1

    mul-float/2addr v1, p2

    float-to-int v1, v1

    add-int/2addr v1, v0

    .line 62
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    .line 63
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    sub-int/2addr v2, v0

    int-to-float v2, v2

    mul-float/2addr v2, p2

    float-to-int v2, v2

    add-int/2addr v2, v0

    .line 66
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    .line 67
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    sub-int/2addr v3, v0

    int-to-float v3, v3

    mul-float/2addr v3, p2

    float-to-int v3, v3

    add-int/2addr v3, v0

    .line 70
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    .line 71
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    sub-int/2addr p1, p0

    int-to-float p1, p1

    mul-float/2addr p1, p2

    float-to-int p1, p1

    add-int/2addr p1, p0

    .line 74
    invoke-static {v1, v2, v3, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static setColorAlpha(IF)I
    .locals 1

    const/4 v0, 0x1

    .line 30
    invoke-static {p0, p1, v0}, Lcom/qmuiteam/qmui/util/QMUIColorHelper;->setColorAlpha(IFZ)I

    move-result p0

    return p0
.end method

.method public static setColorAlpha(IFZ)I
    .locals 1

    const/16 v0, 0xff

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    shr-int/lit8 p2, p0, 0x18

    and-int/2addr v0, p2

    :goto_0
    const p2, 0xffffff

    and-int/2addr p0, p2

    int-to-float p2, v0

    mul-float/2addr p1, p2

    float-to-int p1, p1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method
