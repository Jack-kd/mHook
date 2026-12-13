.class Lcom/tamsiree/rxui/view/progressing/animation/interpolator/PathInterpolatorCompatBase;
.super Ljava/lang/Object;
.source "PathInterpolatorCompatBase.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static create(FF)Landroid/view/animation/Interpolator;
    .locals 1

    .line 21
    new-instance v0, Lcom/tamsiree/rxui/view/progressing/animation/interpolator/PathInterpolatorDonut;

    invoke-direct {v0, p0, p1}, Lcom/tamsiree/rxui/view/progressing/animation/interpolator/PathInterpolatorDonut;-><init>(FF)V

    return-object v0
.end method

.method public static create(FFFF)Landroid/view/animation/Interpolator;
    .locals 1

    .line 26
    new-instance v0, Lcom/tamsiree/rxui/view/progressing/animation/interpolator/PathInterpolatorDonut;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/progressing/animation/interpolator/PathInterpolatorDonut;-><init>(FFFF)V

    return-object v0
.end method

.method public static create(Landroid/graphics/Path;)Landroid/view/animation/Interpolator;
    .locals 1

    .line 17
    new-instance v0, Lcom/tamsiree/rxui/view/progressing/animation/interpolator/PathInterpolatorDonut;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/progressing/animation/interpolator/PathInterpolatorDonut;-><init>(Landroid/graphics/Path;)V

    return-object v0
.end method
