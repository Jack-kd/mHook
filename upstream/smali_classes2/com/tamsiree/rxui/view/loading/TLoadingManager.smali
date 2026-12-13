.class Lcom/tamsiree/rxui/view/loading/TLoadingManager;
.super Ljava/lang/Object;
.source "TLoadingManager.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# static fields
.field private static final ANIMATION_CYCLE_DURATION:I = 0x2ee

.field private static final MAX_COLOR_CONSTANT_VALUE:I = 0xff


# instance fields
.field private corners:I

.field private heightWeight:F

.field private linearGradient:Landroid/graphics/LinearGradient;

.field private loaderView:Lcom/tamsiree/rxui/view/loading/TLoadingView;

.field private progress:F

.field private rectPaint:Landroid/graphics/Paint;

.field private useGradient:Z

.field private valueAnimator:Landroid/animation/ValueAnimator;

.field private widthWeight:F


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/loading/TLoadingView;)V
    .locals 1

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 21
    iput v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->widthWeight:F

    .line 22
    iput v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->heightWeight:F

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->useGradient:Z

    .line 24
    iput v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->corners:I

    .line 27
    iput-object p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->loaderView:Lcom/tamsiree/rxui/view/loading/TLoadingView;

    .line 28
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->init()V

    return-void
.end method

.method private init()V
    .locals 3

    .line 32
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->rectPaint:Landroid/graphics/Paint;

    .line 33
    iget-object v1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->loaderView:Lcom/tamsiree/rxui/view/loading/TLoadingView;

    invoke-interface {v1, v0}, Lcom/tamsiree/rxui/view/loading/TLoadingView;->setRectColor(Landroid/graphics/Paint;)V

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, -0x1

    const/high16 v2, 0x3f000000    # 0.5f

    .line 34
    invoke-direct {p0, v2, v0, v1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->setValueAnimator(FFI)V

    return-void
.end method

.method private prepareGradient(F)V
    .locals 9

    .line 61
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->linearGradient:Landroid/graphics/LinearGradient;

    if-nez v0, :cond_0

    .line 62
    new-instance v1, Landroid/graphics/LinearGradient;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->rectPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getColor()I

    move-result v6

    sget v7, Lcom/tamsiree/rxui/view/loading/TLoadingProfile;->COLOR_DEFAULT_GRADIENT:I

    sget-object v8, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    move v4, p1

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->linearGradient:Landroid/graphics/LinearGradient;

    .line 65
    :cond_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->rectPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->linearGradient:Landroid/graphics/LinearGradient;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method private setValueAnimator(FFI)V
    .locals 3

    const/4 v0, 0x2

    .line 109
    new-array v1, v0, [F

    const/4 v2, 0x0

    aput p1, v1, v2

    const/4 p1, 0x1

    aput p2, v1, p1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    .line 110
    invoke-virtual {p1, p3}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 111
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 p2, 0x2ee

    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 112
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 113
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 114
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    return-void
.end method

.method private validateWeight(F)F
    .locals 2

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_1

    return v0

    :cond_1
    return p1
.end method


# virtual methods
.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 119
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->progress:F

    .line 120
    iget-object p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->loaderView:Lcom/tamsiree/rxui/view/loading/TLoadingView;

    invoke-interface {p1}, Lcom/tamsiree/rxui/view/loading/TLoadingView;->invalidate()V

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 38
    invoke-virtual/range {v0 .. v5}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->onDraw(Landroid/graphics/Canvas;FFFF)V

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;FFFF)V
    .locals 4

    .line 42
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    iget v2, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->heightWeight:F

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    .line 43
    iget-object v1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->rectPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->progress:F

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 44
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->useGradient:Z

    if-eqz v1, :cond_0

    .line 45
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->widthWeight:F

    mul-float/2addr v1, v2

    invoke-direct {p0, v1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->prepareGradient(F)V

    .line 47
    :cond_0
    new-instance v1, Landroid/graphics/RectF;

    const/4 v2, 0x0

    add-float/2addr p2, v2

    add-float/2addr p3, v0

    .line 49
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->widthWeight:F

    mul-float/2addr v2, v3

    sub-float/2addr v2, p4

    .line 50
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result p4

    int-to-float p4, p4

    sub-float/2addr p4, v0

    sub-float/2addr p4, p5

    invoke-direct {v1, p2, p3, v2, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget p2, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->corners:I

    int-to-float p3, p2

    int-to-float p2, p2

    iget-object p4, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->rectPaint:Landroid/graphics/Paint;

    .line 47
    invoke-virtual {p1, v1, p3, p2, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onSizeChanged()V
    .locals 1

    const/4 v0, 0x0

    .line 56
    iput-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->linearGradient:Landroid/graphics/LinearGradient;

    .line 57
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->startLoading()V

    return-void
.end method

.method public removeAnimatorUpdateListener()V
    .locals 1

    .line 124
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 125
    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->removeUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 126
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 128
    iput v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->progress:F

    return-void
.end method

.method public setCorners(I)V
    .locals 0

    .line 89
    iput p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->corners:I

    return-void
.end method

.method public setHeightWeight(F)V
    .locals 0

    .line 77
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->validateWeight(F)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->heightWeight:F

    return-void
.end method

.method public setUseGradient(Z)V
    .locals 0

    .line 85
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->useGradient:Z

    return-void
.end method

.method public setWidthWeight(F)V
    .locals 0

    .line 81
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->validateWeight(F)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->widthWeight:F

    return-void
.end method

.method public startLoading()V
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->loaderView:Lcom/tamsiree/rxui/view/loading/TLoadingView;

    invoke-interface {v0}, Lcom/tamsiree/rxui/view/loading/TLoadingView;->valueSet()Z

    move-result v0

    if-nez v0, :cond_0

    .line 70
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 71
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->init()V

    .line 72
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_0
    return-void
.end method

.method public stopLoading()V
    .locals 3

    .line 101
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 102
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 103
    iget v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->progress:F

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->setValueAnimator(FFI)V

    .line 104
    iget-object v0, p0, Lcom/tamsiree/rxui/view/loading/TLoadingManager;->valueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_0
    return-void
.end method
