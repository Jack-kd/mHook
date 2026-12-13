.class public Lcom/rance/library/SectorMenuButton;
.super Landroid/view/View;
.source "SectorMenuButton.java"

# interfaces
.implements Landroid/animation/ValueAnimator$AnimatorUpdateListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rance/library/SectorMenuButton$RippleInfo;,
        Lcom/rance/library/SectorMenuButton$MaskView;,
        Lcom/rance/library/SectorMenuButton$SimpleAnimatorListener;
    }
.end annotation


# static fields
.field private static final BUTTON_SHADOW_ALPHA:I = 0x20

.field private static final BUTTON_SHADOW_COLOR:I = -0x1000000

.field private static final DEFAULT_BLUR_RADIUS:I = 0xa

.field private static final DEFAULT_BUTTON_ELEVATION_DP:I = 0x4

.field private static final DEFAULT_BUTTON_GAP_DP:I = 0x19

.field private static final DEFAULT_BUTTON_MAIN_SIZE_DP:I = 0x3c

.field private static final DEFAULT_BUTTON_SUB_SIZE_DP:I = 0x3c

.field private static final DEFAULT_BUTTON_TEXT_COLOR:I = -0x1000000

.field private static final DEFAULT_BUTTON_TEXT_SIZE_SP:I = 0x14

.field private static final DEFAULT_END_ANGLE:I = 0x5a

.field private static final DEFAULT_EXPAND_ANIMATE_DURATION:I = 0xe1

.field private static final DEFAULT_MASK_BACKGROUND_COLOR:I = 0x0

.field private static final DEFAULT_ROTATE_ANIMATE_DURATION:I = 0x12c

.field private static final DEFAULT_START_ANGLE:I = 0x5a


# instance fields
.field private angleCalculator:Lcom/rance/library/AngleCalculator;

.field private animating:Z

.field private anticipateInterpolator:Landroid/view/animation/Interpolator;

.field private blur:Lcom/rance/library/Blur;

.field private blurAnimator:Landroid/animation/ObjectAnimator;

.field private blurBackground:Z

.field private blurImageView:Landroid/widget/ImageView;

.field private blurListener:Landroid/animation/Animator$AnimatorListener;

.field private blurRadius:F

.field private buttonDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/rance/library/ButtonData;",
            ">;"
        }
    .end annotation
.end field

.field private buttonElevationPx:I

.field private buttonEventListener:Lcom/rance/library/ButtonEventListener;

.field private buttonGapPx:I

.field private buttonRects:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/rance/library/ButtonData;",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private buttonSideMarginPx:I

.field private checkThreshold:I

.field private checker:Lcom/rance/library/QuickClickChecker;

.field private collapseValueAnimator:Landroid/animation/ValueAnimator;

.field private endAngle:F

.field private expandAnimDuration:I

.field private expandProgress:F

.field private expandValueAnimator:Landroid/animation/ValueAnimator;

.field private expanded:Z

.field private isSelectionMode:Z

.field private mainButtonRotateDegree:I

.field private mainButtonSizePx:I

.field private mainButtonTextColor:I

.field private mainButtonTextSize:I

.field private mainShadowBitmap:Landroid/graphics/Bitmap;

.field private maskAttached:Z

.field private maskBackgroundColor:I

.field private maskView:Lcom/rance/library/SectorMenuButton$MaskView;

.field private overshootInterpolator:Landroid/view/animation/Interpolator;

.field private paint:Landroid/graphics/Paint;

.field private pressInButton:Z

.field private pressPointF:Landroid/graphics/PointF;

.field private pressTmpColor:I

.field private rawButtonRect:Landroid/graphics/Rect;

.field private rawButtonRectF:Landroid/graphics/RectF;

.field private rippleColor:I

.field private rippleEffect:Z

.field private rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

.field private ripplePath:Landroid/graphics/Path;

.field private rotateAnimDuration:I

.field private rotateProgress:F

.field private rotateValueAnimator:Landroid/animation/ValueAnimator;

.field shadowMatrix:Landroid/graphics/Matrix;

.field private startAngle:F

.field private subButtonSizePx:I

.field private subButtonTextColor:I

.field private subButtonTextSize:I

.field private subShadowBitmap:Landroid/graphics/Bitmap;

.field private textPaint:Landroid/graphics/Paint;


# direct methods
.method static bridge synthetic -$$Nest$fgetangleCalculator(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/AngleCalculator;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->angleCalculator:Lcom/rance/library/AngleCalculator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetblurAnimator(Lcom/rance/library/SectorMenuButton;)Landroid/animation/ObjectAnimator;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->blurAnimator:Landroid/animation/ObjectAnimator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetblurImageView(Lcom/rance/library/SectorMenuButton;)Landroid/widget/ImageView;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->blurImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetblurListener(Lcom/rance/library/SectorMenuButton;)Landroid/animation/Animator$AnimatorListener;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->blurListener:Landroid/animation/Animator$AnimatorListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbuttonDatas(Lcom/rance/library/SectorMenuButton;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbuttonEventListener(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/ButtonEventListener;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->buttonEventListener:Lcom/rance/library/ButtonEventListener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbuttonGapPx(Lcom/rance/library/SectorMenuButton;)I
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton;->buttonGapPx:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetbuttonRects(Lcom/rance/library/SectorMenuButton;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->buttonRects:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbuttonSideMarginPx(Lcom/rance/library/SectorMenuButton;)I
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton;->buttonSideMarginPx:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcheckThreshold(Lcom/rance/library/SectorMenuButton;)I
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton;->checkThreshold:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetexpandAnimDuration(Lcom/rance/library/SectorMenuButton;)I
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton;->expandAnimDuration:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetexpandProgress(Lcom/rance/library/SectorMenuButton;)F
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton;->expandProgress:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetexpanded(Lcom/rance/library/SectorMenuButton;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/rance/library/SectorMenuButton;->expanded:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetisSelectionMode(Lcom/rance/library/SectorMenuButton;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/rance/library/SectorMenuButton;->isSelectionMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmainButtonRotateDegree(Lcom/rance/library/SectorMenuButton;)I
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton;->mainButtonRotateDegree:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmainButtonSizePx(Lcom/rance/library/SectorMenuButton;)I
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton;->mainButtonSizePx:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmaskBackgroundColor(Lcom/rance/library/SectorMenuButton;)I
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton;->maskBackgroundColor:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmaskView(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/SectorMenuButton$MaskView;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->maskView:Lcom/rance/library/SectorMenuButton$MaskView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpressPointF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/PointF;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->pressPointF:Landroid/graphics/PointF;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrawButtonRect(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRect:Landroid/graphics/Rect;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRectF:Landroid/graphics/RectF;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrippleInfo(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/SectorMenuButton$RippleInfo;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrotateAnimDuration(Lcom/rance/library/SectorMenuButton;)I
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton;->rotateAnimDuration:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrotateProgress(Lcom/rance/library/SectorMenuButton;)F
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton;->rotateProgress:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrotateValueAnimator(Lcom/rance/library/SectorMenuButton;)Landroid/animation/ValueAnimator;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsubButtonSizePx(Lcom/rance/library/SectorMenuButton;)I
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton;->subButtonSizePx:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputanimating(Lcom/rance/library/SectorMenuButton;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/rance/library/SectorMenuButton;->animating:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputblurAnimator(Lcom/rance/library/SectorMenuButton;Landroid/animation/ObjectAnimator;)V
    .locals 0

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->blurAnimator:Landroid/animation/ObjectAnimator;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputexpanded(Lcom/rance/library/SectorMenuButton;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/rance/library/SectorMenuButton;->expanded:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmaskAttached(Lcom/rance/library/SectorMenuButton;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/rance/library/SectorMenuButton;->maskAttached:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpressInButton(Lcom/rance/library/SectorMenuButton;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/rance/library/SectorMenuButton;->pressInButton:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mattachMask(Lcom/rance/library/SectorMenuButton;)V
    .locals 0

    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton;->attachMask()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdetachMask(Lcom/rance/library/SectorMenuButton;)V
    .locals 0

    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton;->detachMask()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdrawButton(Lcom/rance/library/SectorMenuButton;Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/rance/library/ButtonData;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/rance/library/SectorMenuButton;->drawButton(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/rance/library/ButtonData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetMainButtonData(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/ButtonData;
    .locals 0

    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton;->getMainButtonData()Lcom/rance/library/ButtonData;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhideBlur(Lcom/rance/library/SectorMenuButton;)V
    .locals 0

    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton;->hideBlur()V

    return-void
.end method

.method static bridge synthetic -$$Nest$misPointInRectF(Lcom/rance/library/SectorMenuButton;Landroid/graphics/PointF;Landroid/graphics/RectF;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/rance/library/SectorMenuButton;->isPointInRectF(Landroid/graphics/PointF;Landroid/graphics/RectF;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdatePressPosition(Lcom/rance/library/SectorMenuButton;ILandroid/graphics/RectF;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/rance/library/SectorMenuButton;->updatePressPosition(ILandroid/graphics/RectF;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdatePressState(Lcom/rance/library/SectorMenuButton;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/rance/library/SectorMenuButton;->updatePressState(IZ)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 133
    invoke-direct {p0, p1, v0}, Lcom/rance/library/SectorMenuButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 137
    invoke-direct {p0, p1, p2, v0}, Lcom/rance/library/SectorMenuButton;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 141
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x0

    .line 67
    iput-boolean p3, p0, Lcom/rance/library/SectorMenuButton;->expanded:Z

    const/high16 v0, -0x80000000

    .line 85
    iput v0, p0, Lcom/rance/library/SectorMenuButton;->rippleColor:I

    const/4 v0, 0x0

    .line 89
    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->mainShadowBitmap:Landroid/graphics/Bitmap;

    .line 90
    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->subShadowBitmap:Landroid/graphics/Bitmap;

    .line 99
    iput-boolean p3, p0, Lcom/rance/library/SectorMenuButton;->animating:Z

    .line 100
    iput-boolean p3, p0, Lcom/rance/library/SectorMenuButton;->maskAttached:Z

    .line 142
    invoke-direct {p0, p1, p2}, Lcom/rance/library/SectorMenuButton;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private attachMask()V
    .locals 2

    .line 494
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->maskView:Lcom/rance/library/SectorMenuButton$MaskView;

    if-nez v0, :cond_0

    .line 495
    new-instance v0, Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Lcom/rance/library/SectorMenuButton$MaskView;-><init>(Landroid/content/Context;Lcom/rance/library/SectorMenuButton;)V

    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->maskView:Lcom/rance/library/SectorMenuButton$MaskView;

    .line 498
    :cond_0
    iget-boolean v0, p0, Lcom/rance/library/SectorMenuButton;->maskAttached:Z

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton;->showBlur()Z

    move-result v0

    if-nez v0, :cond_1

    .line 499
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 500
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->maskView:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v0, 0x1

    .line 501
    iput-boolean v0, p0, Lcom/rance/library/SectorMenuButton;->maskAttached:Z

    .line 502
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->maskView:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton$MaskView;->-$$Nest$mreset(Lcom/rance/library/SectorMenuButton$MaskView;)V

    .line 503
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->maskView:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton$MaskView;->-$$Nest$minitButtonRect(Lcom/rance/library/SectorMenuButton$MaskView;)V

    .line 504
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->maskView:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-virtual {v0}, Lcom/rance/library/SectorMenuButton$MaskView;->onClickMainButton()V

    :cond_1
    return-void
.end method

.method private checkBlurRadius()V
    .locals 2

    .line 553
    iget v0, p0, Lcom/rance/library/SectorMenuButton;->blurRadius:F

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-lez v1, :cond_1

    const/high16 v1, 0x41c80000    # 25.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    const/high16 v0, 0x41200000    # 10.0f

    .line 554
    iput v0, p0, Lcom/rance/library/SectorMenuButton;->blurRadius:F

    return-void
.end method

.method private detachMask()V
    .locals 7

    .line 586
    iget-boolean v0, p0, Lcom/rance/library/SectorMenuButton;->maskAttached:Z

    if-eqz v0, :cond_1

    .line 587
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 588
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->maskView:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 589
    iput-boolean v0, p0, Lcom/rance/library/SectorMenuButton;->maskAttached:Z

    .line 590
    :goto_0
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 591
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/rance/library/ButtonData;

    .line 592
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton;->buttonRects:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    .line 593
    invoke-virtual {v1}, Lcom/rance/library/ButtonData;->isMainButton()Z

    move-result v1

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/rance/library/SectorMenuButton;->mainButtonSizePx:I

    goto :goto_1

    :cond_0
    iget v1, p0, Lcom/rance/library/SectorMenuButton;->subButtonSizePx:I

    .line 594
    :goto_1
    iget v3, p0, Lcom/rance/library/SectorMenuButton;->buttonSideMarginPx:I

    int-to-float v4, v3

    int-to-float v5, v3

    add-int v6, v3, v1

    int-to-float v6, v6

    add-int/2addr v3, v1

    int-to-float v1, v3

    invoke-virtual {v2, v4, v5, v6, v1}, Landroid/graphics/RectF;->set(FFFF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 597
    :cond_1
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->invalidate()V

    return-void
.end method

.method private drawButton(Landroid/graphics/Canvas;)V
    .locals 2

    .line 615
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 619
    :cond_0
    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton;->getMainButtonData()Lcom/rance/library/ButtonData;

    move-result-object v0

    .line 620
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v1, v0}, Lcom/rance/library/SectorMenuButton;->drawButton(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/rance/library/ButtonData;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private drawButton(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/rance/library/ButtonData;)V
    .locals 0

    .line 628
    invoke-direct {p0, p1, p2, p3}, Lcom/rance/library/SectorMenuButton;->drawShadow(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/rance/library/ButtonData;)V

    .line 629
    invoke-direct {p0, p1, p2, p3}, Lcom/rance/library/SectorMenuButton;->drawContent(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/rance/library/ButtonData;)V

    .line 630
    invoke-direct {p0, p1, p2, p3}, Lcom/rance/library/SectorMenuButton;->drawRipple(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/rance/library/ButtonData;)V

    return-void
.end method

.method private drawContent(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/rance/library/ButtonData;)V
    .locals 6

    const/16 v0, 0xff

    .line 677
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 678
    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->getBackgroundColor()I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 679
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->buttonRects:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/RectF;

    .line 680
    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 681
    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->isIconButton()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 682
    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 686
    iget v1, v0, Landroid/graphics/RectF;->left:F

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->getIconPaddingDp()F

    move-result v3

    invoke-virtual {p0, v2, v3}, Lcom/rance/library/SectorMenuButton;->dp2px(Landroid/content/Context;F)I

    move-result v2

    add-int/2addr v1, v2

    .line 687
    iget v2, v0, Landroid/graphics/RectF;->right:F

    float-to-int v2, v2

    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->getIconPaddingDp()F

    move-result v4

    invoke-virtual {p0, v3, v4}, Lcom/rance/library/SectorMenuButton;->dp2px(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v2, v3

    .line 688
    iget v3, v0, Landroid/graphics/RectF;->top:F

    float-to-int v3, v3

    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->getIconPaddingDp()F

    move-result v5

    invoke-virtual {p0, v4, v5}, Lcom/rance/library/SectorMenuButton;->dp2px(Landroid/content/Context;F)I

    move-result v4

    add-int/2addr v3, v4

    .line 689
    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    float-to-int v0, v0

    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->getIconPaddingDp()F

    move-result p3

    invoke-virtual {p0, v4, p3}, Lcom/rance/library/SectorMenuButton;->dp2px(Landroid/content/Context;F)I

    move-result p3

    sub-int/2addr v0, p3

    .line 690
    invoke-virtual {p2, v1, v3, v2, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 691
    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void

    .line 684
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "iconData is true, drawable cannot be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 693
    :cond_1
    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->getTexts()[Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 696
    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->getTexts()[Ljava/lang/String;

    move-result-object p2

    .line 697
    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->isMainButton()Z

    move-result v1

    if-eqz v1, :cond_2

    iget v1, p0, Lcom/rance/library/SectorMenuButton;->mainButtonTextSize:I

    goto :goto_0

    :cond_2
    iget v1, p0, Lcom/rance/library/SectorMenuButton;->subButtonTextSize:I

    .line 698
    :goto_0
    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->isMainButton()Z

    move-result p3

    if-eqz p3, :cond_3

    iget p3, p0, Lcom/rance/library/SectorMenuButton;->mainButtonTextColor:I

    goto :goto_1

    :cond_3
    iget p3, p0, Lcom/rance/library/SectorMenuButton;->subButtonTextColor:I

    .line 699
    :goto_1
    invoke-direct {p0, v1, p3}, Lcom/rance/library/SectorMenuButton;->getTextPaint(II)Landroid/graphics/Paint;

    move-result-object p3

    iput-object p3, p0, Lcom/rance/library/SectorMenuButton;->textPaint:Landroid/graphics/Paint;

    .line 700
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result p3

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    invoke-direct {p0, p2, p1, p3, v0}, Lcom/rance/library/SectorMenuButton;->drawTexts([Ljava/lang/String;Landroid/graphics/Canvas;FF)V

    return-void

    .line 694
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "iconData is false, text cannot be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private drawRipple(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/rance/library/ButtonData;)V
    .locals 4

    .line 731
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 732
    iget-boolean v1, p0, Lcom/rance/library/SectorMenuButton;->rippleEffect:Z

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

    iget v1, v1, Lcom/rance/library/SectorMenuButton$RippleInfo;->buttonIndex:I

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 736
    :cond_0
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

    iget v0, v0, Lcom/rance/library/SectorMenuButton$RippleInfo;->rippleColor:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v0, 0x80

    .line 737
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 738
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 739
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->ripplePath:Landroid/graphics/Path;

    if-nez v0, :cond_1

    .line 740
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->ripplePath:Landroid/graphics/Path;

    .line 742
    :cond_1
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->ripplePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 743
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->buttonRects:Ljava/util/Map;

    invoke-interface {v0, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/RectF;

    .line 744
    iget v0, p3, Landroid/graphics/RectF;->right:F

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    sub-float/2addr v0, v1

    .line 745
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->ripplePath:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, p3, v0, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 746
    iget-object p3, p0, Lcom/rance/library/SectorMenuButton;->ripplePath:Landroid/graphics/Path;

    invoke-virtual {p1, p3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 747
    iget-object p3, p0, Lcom/rance/library/SectorMenuButton;->rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

    iget p3, p3, Lcom/rance/library/SectorMenuButton$RippleInfo;->pressX:F

    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

    iget v0, v0, Lcom/rance/library/SectorMenuButton$RippleInfo;->pressY:F

    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

    iget v1, v1, Lcom/rance/library/SectorMenuButton$RippleInfo;->rippleRadius:F

    invoke-virtual {p1, p3, v0, v1, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 748
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_2
    :goto_0
    return-void
.end method

.method private drawShadow(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/rance/library/ButtonData;)V
    .locals 9

    .line 640
    iget v0, p0, Lcom/rance/library/SectorMenuButton;->buttonElevationPx:I

    if-gtz v0, :cond_0

    return-void

    .line 646
    :cond_0
    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->isMainButton()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 647
    invoke-direct {p0, p3}, Lcom/rance/library/SectorMenuButton;->getButtonShadowBitmap(Lcom/rance/library/ButtonData;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->mainShadowBitmap:Landroid/graphics/Bitmap;

    goto :goto_0

    .line 650
    :cond_1
    invoke-direct {p0, p3}, Lcom/rance/library/SectorMenuButton;->getButtonShadowBitmap(Lcom/rance/library/ButtonData;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->subShadowBitmap:Landroid/graphics/Bitmap;

    .line 654
    :goto_0
    iget v1, p0, Lcom/rance/library/SectorMenuButton;->buttonElevationPx:I

    div-int/lit8 v1, v1, 0x2

    .line 655
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton;->buttonRects:Ljava/util/Map;

    invoke-interface {v2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    .line 656
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    sub-float/2addr v3, v4

    .line 657
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    int-to-float v5, v5

    sub-float/2addr v4, v5

    int-to-float v5, v1

    add-float/2addr v4, v5

    .line 658
    iget-object v5, p0, Lcom/rance/library/SectorMenuButton;->shadowMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v5}, Landroid/graphics/Matrix;->reset()V

    .line 659
    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->isMainButton()Z

    move-result v5

    if-nez v5, :cond_2

    .line 660
    iget-object v5, p0, Lcom/rance/library/SectorMenuButton;->shadowMatrix:Landroid/graphics/Matrix;

    iget v6, p0, Lcom/rance/library/SectorMenuButton;->expandProgress:F

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    int-to-float v7, v7

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v8, v1

    int-to-float v1, v8

    invoke-virtual {v5, v6, v6, v7, v1}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    .line 662
    :cond_2
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->shadowMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 663
    invoke-virtual {p3}, Lcom/rance/library/ButtonData;->isMainButton()Z

    move-result p3

    if-eqz p3, :cond_3

    .line 664
    iget-object p3, p0, Lcom/rance/library/SectorMenuButton;->shadowMatrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/rance/library/SectorMenuButton;->mainButtonRotateDegree:I

    neg-int v1, v1

    int-to-float v1, v1

    iget v3, p0, Lcom/rance/library/SectorMenuButton;->rotateProgress:F

    mul-float/2addr v1, v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {p3, v1, v3, v2}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    :cond_3
    const/16 p3, 0xff

    .line 666
    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 667
    iget-object p3, p0, Lcom/rance/library/SectorMenuButton;->shadowMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0, p3, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    return-void
.end method

.method private drawTexts([Ljava/lang/String;Landroid/graphics/Canvas;FF)V
    .locals 7

    .line 712
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 713
    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->top:F

    .line 714
    iget v2, v0, Landroid/graphics/Paint$FontMetrics;->bottom:F

    .line 715
    array-length v3, p1

    add-int/lit8 v4, v3, -0x1

    int-to-float v4, v4

    neg-float v1, v1

    add-float/2addr v1, v2

    mul-float/2addr v4, v1

    .line 716
    iget v5, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    neg-float v5, v5

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v5, v0

    add-float/2addr v4, v5

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v4, v0

    sub-float/2addr v4, v2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v3, :cond_0

    sub-int v2, v3, v0

    add-int/lit8 v2, v2, -0x1

    neg-int v2, v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    add-float/2addr v2, v4

    .line 720
    aget-object v5, p1, v0

    add-float/2addr v2, p4

    iget-object v6, p0, Lcom/rance/library/SectorMenuButton;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v5, p3, v2, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private getButtonShadowBitmap(Lcom/rance/library/ButtonData;)Landroid/graphics/Bitmap;
    .locals 21

    move-object/from16 v0, p0

    .line 757
    invoke-virtual/range {p1 .. p1}, Lcom/rance/library/ButtonData;->isMainButton()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 758
    iget-object v1, v0, Lcom/rance/library/SectorMenuButton;->mainShadowBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    return-object v1

    .line 762
    :cond_0
    iget-object v1, v0, Lcom/rance/library/SectorMenuButton;->subShadowBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    return-object v1

    .line 767
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/rance/library/ButtonData;->isMainButton()Z

    move-result v1

    if-eqz v1, :cond_2

    iget v1, v0, Lcom/rance/library/SectorMenuButton;->mainButtonSizePx:I

    goto :goto_0

    :cond_2
    iget v1, v0, Lcom/rance/library/SectorMenuButton;->subButtonSizePx:I

    :goto_0
    const/4 v2, 0x2

    .line 768
    div-int/2addr v1, v2

    .line 769
    iget v3, v0, Lcom/rance/library/SectorMenuButton;->buttonElevationPx:I

    add-int/2addr v3, v1

    mul-int/lit8 v4, v3, 0x2

    .line 771
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v4, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    const/4 v6, 0x0

    .line 772
    invoke-virtual {v5, v6}, Landroid/graphics/Bitmap;->eraseColor(I)V

    const/16 v7, 0x20

    const/high16 v8, -0x1000000

    .line 773
    invoke-static {v8, v7}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v7

    .line 774
    invoke-static {v8, v6}, Landroidx/core/graphics/ColorUtils;->setAlphaComponent(II)I

    move-result v8

    filled-new-array {v7, v8}, [I

    move-result-object v13

    .line 775
    iget v7, v0, Lcom/rance/library/SectorMenuButton;->buttonElevationPx:I

    sub-int/2addr v1, v7

    int-to-float v1, v1

    int-to-float v10, v3

    div-float/2addr v1, v10

    new-array v14, v2, [F

    aput v1, v14, v6

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    aput v1, v14, v2

    .line 776
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    .line 777
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 778
    new-instance v9, Landroid/graphics/RadialGradient;

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v11, v10

    move v12, v10

    invoke-direct/range {v9 .. v15}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 779
    new-instance v15, Landroid/graphics/Canvas;

    invoke-direct {v15, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/16 v17, 0x0

    int-to-float v2, v4

    const/16 v16, 0x0

    move/from16 v19, v2

    move-object/from16 v20, v1

    move/from16 v18, v2

    .line 780
    invoke-virtual/range {v15 .. v20}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 781
    invoke-virtual/range {p1 .. p1}, Lcom/rance/library/ButtonData;->isMainButton()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 782
    iput-object v5, v0, Lcom/rance/library/SectorMenuButton;->mainShadowBitmap:Landroid/graphics/Bitmap;

    return-object v5

    .line 785
    :cond_3
    iput-object v5, v0, Lcom/rance/library/SectorMenuButton;->subShadowBitmap:Landroid/graphics/Bitmap;

    return-object v5
.end method

.method private getDarkerColor(I)I
    .locals 3

    const/4 v0, 0x3

    .line 816
    new-array v0, v0, [F

    .line 817
    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 p1, 0x2

    .line 818
    aget v1, v0, p1

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    aput v1, v0, p1

    .line 819
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    return p1
.end method

.method private getLighterColor(I)I
    .locals 3

    const/4 v0, 0x3

    .line 809
    new-array v0, v0, [F

    .line 810
    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 p1, 0x2

    .line 811
    aget v1, v0, p1

    const v2, 0x3f8ccccd    # 1.1f

    mul-float/2addr v1, v2

    aput v1, v0, p1

    .line 812
    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result p1

    return p1
.end method

.method private getMainButtonData()Lcom/rance/library/ButtonData;
    .locals 2

    .line 340
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/rance/library/ButtonData;

    return-object v0
.end method

.method private getPressedColor(I)I
    .locals 0

    .line 823
    invoke-direct {p0, p1}, Lcom/rance/library/SectorMenuButton;->getDarkerColor(I)I

    move-result p1

    return p1
.end method

.method private getTextPaint(II)Landroid/graphics/Paint;
    .locals 2

    .line 791
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->textPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 792
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->textPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 793
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 794
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->textPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 797
    :cond_0
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->textPaint:Landroid/graphics/Paint;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 798
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 799
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->textPaint:Landroid/graphics/Paint;

    return-object p1
.end method

.method private hideBlur()V
    .locals 3

    .line 562
    iget-boolean v0, p0, Lcom/rance/library/SectorMenuButton;->blurBackground:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 566
    invoke-virtual {p0, v0}, Lcom/rance/library/SectorMenuButton;->setVisibility(I)V

    .line 568
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 569
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->blurAnimator:Landroid/animation/ObjectAnimator;

    const/4 v2, 0x2

    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setFloatValues([F)V

    .line 570
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->blurListener:Landroid/animation/Animator$AnimatorListener;

    if-nez v1, :cond_1

    .line 571
    new-instance v1, Lcom/rance/library/SectorMenuButton$6;

    invoke-direct {v1, p0, v0}, Lcom/rance/library/SectorMenuButton$6;-><init>(Lcom/rance/library/SectorMenuButton;Landroid/view/ViewGroup;)V

    iput-object v1, p0, Lcom/rance/library/SectorMenuButton;->blurListener:Landroid/animation/Animator$AnimatorListener;

    .line 578
    :cond_1
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->blurAnimator:Landroid/animation/ObjectAnimator;

    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->blurListener:Landroid/animation/Animator$AnimatorListener;

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 579
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->blurAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 151
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 152
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 153
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 156
    sget-object v0, Lcom/rance/library/R$styleable;->SectorMenuButton:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 157
    sget v0, Lcom/rance/library/R$styleable;->SectorMenuButton_aebStartAngleDegree:I

    const/16 v2, 0x5a

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/rance/library/SectorMenuButton;->startAngle:F

    .line 158
    sget v0, Lcom/rance/library/R$styleable;->SectorMenuButton_aebEndAngleDegree:I

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/rance/library/SectorMenuButton;->endAngle:F

    .line 160
    sget v0, Lcom/rance/library/R$styleable;->SectorMenuButton_aebButtonGapDp:I

    const/high16 v2, 0x41c80000    # 25.0f

    invoke-virtual {p0, p1, v2}, Lcom/rance/library/SectorMenuButton;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/rance/library/SectorMenuButton;->buttonGapPx:I

    .line 161
    sget v0, Lcom/rance/library/R$styleable;->SectorMenuButton_aebMainButtonSizeDp:I

    const/high16 v2, 0x42700000    # 60.0f

    invoke-virtual {p0, p1, v2}, Lcom/rance/library/SectorMenuButton;->dp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/rance/library/SectorMenuButton;->mainButtonSizePx:I

    .line 162
    sget v0, Lcom/rance/library/R$styleable;->SectorMenuButton_aebSubButtonSizeDp:I

    invoke-virtual {p0, p1, v2}, Lcom/rance/library/SectorMenuButton;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/rance/library/SectorMenuButton;->subButtonSizePx:I

    .line 163
    sget v0, Lcom/rance/library/R$styleable;->SectorMenuButton_aebButtonElevation:I

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {p0, p1, v2}, Lcom/rance/library/SectorMenuButton;->dp2px(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/rance/library/SectorMenuButton;->buttonElevationPx:I

    mul-int/lit8 v0, v0, 0x2

    .line 164
    iput v0, p0, Lcom/rance/library/SectorMenuButton;->buttonSideMarginPx:I

    .line 165
    sget v0, Lcom/rance/library/R$styleable;->SectorMenuButton_aebMainButtonTextSizeSp:I

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {p0, p1, v2}, Lcom/rance/library/SectorMenuButton;->sp2px(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/rance/library/SectorMenuButton;->mainButtonTextSize:I

    .line 166
    sget v0, Lcom/rance/library/R$styleable;->SectorMenuButton_aebSubButtonTextSizeSp:I

    invoke-virtual {p0, p1, v2}, Lcom/rance/library/SectorMenuButton;->sp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p2, v0, p1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p1

    iput p1, p0, Lcom/rance/library/SectorMenuButton;->subButtonTextSize:I

    .line 167
    sget p1, Lcom/rance/library/R$styleable;->SectorMenuButton_aebMainButtonTextColor:I

    const/high16 v0, -0x1000000

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/rance/library/SectorMenuButton;->mainButtonTextColor:I

    .line 168
    sget p1, Lcom/rance/library/R$styleable;->SectorMenuButton_aebSubButtonTextColor:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/rance/library/SectorMenuButton;->subButtonTextColor:I

    .line 170
    sget p1, Lcom/rance/library/R$styleable;->SectorMenuButton_aebAnimDurationMillis:I

    const/16 v0, 0xe1

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p1

    iput p1, p0, Lcom/rance/library/SectorMenuButton;->expandAnimDuration:I

    .line 171
    sget p1, Lcom/rance/library/R$styleable;->SectorMenuButton_aebMainButtonRotateAnimDurationMillis:I

    const/16 v0, 0x12c

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p1

    iput p1, p0, Lcom/rance/library/SectorMenuButton;->rotateAnimDuration:I

    .line 172
    sget p1, Lcom/rance/library/R$styleable;->SectorMenuButton_aebMaskBackgroundColor:I

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p1

    iput p1, p0, Lcom/rance/library/SectorMenuButton;->maskBackgroundColor:I

    .line 173
    sget p1, Lcom/rance/library/R$styleable;->SectorMenuButton_aebMainButtonRotateDegree:I

    iget v2, p0, Lcom/rance/library/SectorMenuButton;->mainButtonRotateDegree:I

    invoke-virtual {p2, p1, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p1

    iput p1, p0, Lcom/rance/library/SectorMenuButton;->mainButtonRotateDegree:I

    .line 174
    sget p1, Lcom/rance/library/R$styleable;->SectorMenuButton_aebIsSelectionMode:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/rance/library/SectorMenuButton;->isSelectionMode:Z

    .line 175
    sget p1, Lcom/rance/library/R$styleable;->SectorMenuButton_aebRippleEffect:I

    invoke-virtual {p2, p1, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/rance/library/SectorMenuButton;->rippleEffect:Z

    .line 176
    sget p1, Lcom/rance/library/R$styleable;->SectorMenuButton_aebRippleColor:I

    iget v1, p0, Lcom/rance/library/SectorMenuButton;->rippleColor:I

    invoke-virtual {p2, p1, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, p0, Lcom/rance/library/SectorMenuButton;->rippleColor:I

    .line 177
    sget p1, Lcom/rance/library/R$styleable;->SectorMenuButton_aebBlurBackground:I

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    iput-boolean p1, p0, Lcom/rance/library/SectorMenuButton;->blurBackground:Z

    .line 178
    sget p1, Lcom/rance/library/R$styleable;->SectorMenuButton_aebBlurRadius:I

    const/high16 v0, 0x41200000    # 10.0f

    invoke-virtual {p2, p1, v0}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result p1

    iput p1, p0, Lcom/rance/library/SectorMenuButton;->blurRadius:F

    .line 179
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 182
    iget-boolean p1, p0, Lcom/rance/library/SectorMenuButton;->blurBackground:Z

    if-eqz p1, :cond_0

    .line 183
    new-instance p1, Lcom/rance/library/Blur;

    invoke-direct {p1}, Lcom/rance/library/Blur;-><init>()V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->blur:Lcom/rance/library/Blur;

    .line 184
    new-instance p1, Landroid/widget/ImageView;

    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->blurImageView:Landroid/widget/ImageView;

    .line 187
    :cond_0
    iget p1, p0, Lcom/rance/library/SectorMenuButton;->mainButtonRotateDegree:I

    if-eqz p1, :cond_2

    .line 188
    iget p1, p0, Lcom/rance/library/SectorMenuButton;->expandAnimDuration:I

    iget p2, p0, Lcom/rance/library/SectorMenuButton;->rotateAnimDuration:I

    if-le p1, p2, :cond_1

    goto :goto_0

    :cond_1
    move p1, p2

    :goto_0
    iput p1, p0, Lcom/rance/library/SectorMenuButton;->checkThreshold:I

    goto :goto_1

    .line 190
    :cond_2
    iget p1, p0, Lcom/rance/library/SectorMenuButton;->expandAnimDuration:I

    iput p1, p0, Lcom/rance/library/SectorMenuButton;->checkThreshold:I

    .line 192
    :goto_1
    new-instance p1, Lcom/rance/library/QuickClickChecker;

    iget p2, p0, Lcom/rance/library/SectorMenuButton;->checkThreshold:I

    invoke-direct {p1, p2}, Lcom/rance/library/QuickClickChecker;-><init>(I)V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->checker:Lcom/rance/library/QuickClickChecker;

    .line 194
    new-instance p1, Lcom/rance/library/SectorMenuButton$RippleInfo;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/rance/library/SectorMenuButton$RippleInfo;-><init>(Lcom/rance/library/SectorMenuButton-IA;)V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

    .line 195
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->pressPointF:Landroid/graphics/PointF;

    .line 196
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRect:Landroid/graphics/Rect;

    .line 197
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRectF:Landroid/graphics/RectF;

    .line 198
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->shadowMatrix:Landroid/graphics/Matrix;

    .line 200
    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton;->initViewTreeObserver()V

    .line 201
    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton;->initAnimators()V

    return-void
.end method

.method private initAnimators()V
    .locals 4

    .line 222
    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    invoke-direct {v0}, Landroid/view/animation/OvershootInterpolator;-><init>()V

    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->overshootInterpolator:Landroid/view/animation/Interpolator;

    .line 223
    new-instance v0, Landroid/view/animation/AnticipateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AnticipateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->anticipateInterpolator:Landroid/view/animation/Interpolator;

    const/4 v0, 0x2

    .line 226
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/rance/library/SectorMenuButton;->expandValueAnimator:Landroid/animation/ValueAnimator;

    .line 227
    iget v2, p0, Lcom/rance/library/SectorMenuButton;->expandAnimDuration:I

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 228
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->expandValueAnimator:Landroid/animation/ValueAnimator;

    iget-object v2, p0, Lcom/rance/library/SectorMenuButton;->overshootInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 229
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->expandValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v1, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 230
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->expandValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/rance/library/SectorMenuButton$2;

    invoke-direct {v2, p0}, Lcom/rance/library/SectorMenuButton$2;-><init>(Lcom/rance/library/SectorMenuButton;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 245
    new-array v1, v0, [F

    fill-array-data v1, :array_1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/rance/library/SectorMenuButton;->collapseValueAnimator:Landroid/animation/ValueAnimator;

    .line 246
    iget v2, p0, Lcom/rance/library/SectorMenuButton;->expandAnimDuration:I

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 247
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->collapseValueAnimator:Landroid/animation/ValueAnimator;

    iget-object v2, p0, Lcom/rance/library/SectorMenuButton;->anticipateInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 248
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->collapseValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v1, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 249
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->collapseValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/rance/library/SectorMenuButton$3;

    invoke-direct {v2, p0}, Lcom/rance/library/SectorMenuButton$3;-><init>(Lcom/rance/library/SectorMenuButton;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 271
    iget v1, p0, Lcom/rance/library/SectorMenuButton;->mainButtonRotateDegree:I

    if-nez v1, :cond_0

    return-void

    .line 276
    :cond_0
    new-array v0, v0, [F

    fill-array-data v0, :array_2

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    .line 277
    iget v1, p0, Lcom/rance/library/SectorMenuButton;->rotateAnimDuration:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 278
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 279
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/rance/library/SectorMenuButton$4;

    invoke-direct {v1, p0}, Lcom/rance/library/SectorMenuButton$4;-><init>(Lcom/rance/library/SectorMenuButton;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private initButtonInfo()V
    .locals 5

    .line 803
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 804
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRect:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Lcom/rance/library/SectorMenuButton;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 805
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRectF:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRect:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRect:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRect:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->right:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    int-to-float v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private initViewTreeObserver()V
    .locals 2

    .line 208
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 209
    new-instance v1, Lcom/rance/library/SectorMenuButton$1;

    invoke-direct {v1, p0}, Lcom/rance/library/SectorMenuButton$1;-><init>(Lcom/rance/library/SectorMenuButton;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method private isPointInRectF(Landroid/graphics/PointF;Landroid/graphics/RectF;)Z
    .locals 2

    .line 415
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p2, Landroid/graphics/RectF;->left:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p2, Landroid/graphics/RectF;->right:F

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    iget v0, p1, Landroid/graphics/PointF;->y:F

    iget v1, p2, Landroid/graphics/RectF;->top:F

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private resetRippleInfo()V
    .locals 2

    .line 604
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

    const/high16 v1, -0x80000000

    iput v1, v0, Lcom/rance/library/SectorMenuButton$RippleInfo;->buttonIndex:I

    .line 605
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

    const/4 v1, 0x0

    iput v1, v0, Lcom/rance/library/SectorMenuButton$RippleInfo;->pressX:F

    .line 606
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

    iput v1, v0, Lcom/rance/library/SectorMenuButton$RippleInfo;->pressY:F

    .line 607
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rippleInfo:Lcom/rance/library/SectorMenuButton$RippleInfo;

    iput v1, v0, Lcom/rance/library/SectorMenuButton$RippleInfo;->rippleRadius:F

    return-void
.end method

.method private showBlur()Z
    .locals 6

    .line 513
    iget-boolean v0, p0, Lcom/rance/library/SectorMenuButton;->blurBackground:Z

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x4

    .line 517
    invoke-virtual {p0, v0}, Lcom/rance/library/SectorMenuButton;->setVisibility(I)V

    .line 519
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getRootView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x1

    .line 520
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->setDrawingCacheEnabled(Z)V

    .line 521
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v2

    .line 522
    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton;->checkBlurRadius()V

    .line 524
    iget-object v3, p0, Lcom/rance/library/SectorMenuButton;->blur:Lcom/rance/library/Blur;

    new-instance v4, Lcom/rance/library/SectorMenuButton$5;

    invoke-direct {v4, p0, v0}, Lcom/rance/library/SectorMenuButton$5;-><init>(Lcom/rance/library/SectorMenuButton;Landroid/view/ViewGroup;)V

    .line 543
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v5, p0, Lcom/rance/library/SectorMenuButton;->blurRadius:F

    .line 524
    invoke-virtual {v3, v4, v0, v2, v5}, Lcom/rance/library/Blur;->setParams(Lcom/rance/library/Blur$Callback;Landroid/content/Context;Landroid/graphics/Bitmap;F)V

    .line 544
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->blur:Lcom/rance/library/Blur;

    invoke-virtual {v0}, Lcom/rance/library/Blur;->execute()V

    return v1
.end method

.method private startRotateAnimator(Z)V
    .locals 2

    .line 477
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_2

    .line 478
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 479
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    const/4 v0, 0x2

    if-eqz p1, :cond_1

    .line 482
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->overshootInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 483
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    goto :goto_0

    .line 485
    :cond_1
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->anticipateInterpolator:Landroid/view/animation/Interpolator;

    invoke-virtual {p1, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 486
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    new-array v0, v0, [F

    fill-array-data v0, :array_1

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    .line 488
    :goto_0
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_2
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private updatePressPosition(ILandroid/graphics/RectF;)V
    .locals 1

    if-gez p1, :cond_0

    goto :goto_0

    .line 401
    :cond_0
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->pressPointF:Landroid/graphics/PointF;

    invoke-direct {p0, v0, p2}, Lcom/rance/library/SectorMenuButton;->isPointInRectF(Landroid/graphics/PointF;Landroid/graphics/RectF;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 402
    iget-boolean p2, p0, Lcom/rance/library/SectorMenuButton;->pressInButton:Z

    if-nez p2, :cond_2

    const/4 p2, 0x1

    .line 403
    invoke-direct {p0, p1, p2}, Lcom/rance/library/SectorMenuButton;->updatePressState(IZ)V

    .line 404
    iput-boolean p2, p0, Lcom/rance/library/SectorMenuButton;->pressInButton:Z

    return-void

    .line 407
    :cond_1
    iget-boolean p2, p0, Lcom/rance/library/SectorMenuButton;->pressInButton:Z

    if-eqz p2, :cond_2

    const/4 p2, 0x0

    .line 408
    invoke-direct {p0, p1, p2}, Lcom/rance/library/SectorMenuButton;->updatePressState(IZ)V

    .line 409
    iput-boolean p2, p0, Lcom/rance/library/SectorMenuButton;->pressInButton:Z

    :cond_2
    :goto_0
    return-void
.end method

.method private updatePressState(IZ)V
    .locals 1

    if-gez p1, :cond_0

    return-void

    .line 423
    :cond_0
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/rance/library/ButtonData;

    if-eqz p2, :cond_1

    .line 425
    invoke-virtual {p1}, Lcom/rance/library/ButtonData;->getBackgroundColor()I

    move-result p2

    iput p2, p0, Lcom/rance/library/SectorMenuButton;->pressTmpColor:I

    .line 426
    invoke-direct {p0, p2}, Lcom/rance/library/SectorMenuButton;->getPressedColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/rance/library/ButtonData;->setBackgroundColor(I)V

    goto :goto_0

    .line 428
    :cond_1
    iget p2, p0, Lcom/rance/library/SectorMenuButton;->pressTmpColor:I

    invoke-virtual {p1, p2}, Lcom/rance/library/ButtonData;->setBackgroundColor(I)V

    .line 430
    :goto_0
    iget-boolean p1, p0, Lcom/rance/library/SectorMenuButton;->expanded:Z

    if-eqz p1, :cond_2

    .line 431
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->maskView:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-virtual {p1}, Lcom/rance/library/SectorMenuButton$MaskView;->invalidate()V

    return-void

    .line 433
    :cond_2
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->invalidate()V

    return-void
.end method


# virtual methods
.method public collapse()V
    .locals 1

    .line 465
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->collapseValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 466
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->collapseValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 468
    :cond_0
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->collapseValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    const/4 v0, 0x0

    .line 469
    invoke-direct {p0, v0}, Lcom/rance/library/SectorMenuButton;->startRotateAnimator(Z)V

    .line 470
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->buttonEventListener:Lcom/rance/library/ButtonEventListener;

    if-eqz v0, :cond_1

    .line 471
    invoke-interface {v0}, Lcom/rance/library/ButtonEventListener;->onCollapse()V

    :cond_1
    return-void
.end method

.method public dp2px(Landroid/content/Context;F)I
    .locals 0

    .line 832
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p2, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method

.method public expand()V
    .locals 1

    .line 453
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->expandValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 454
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->expandValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 456
    :cond_0
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->expandValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    const/4 v0, 0x1

    .line 457
    invoke-direct {p0, v0}, Lcom/rance/library/SectorMenuButton;->startRotateAnimator(Z)V

    .line 458
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->buttonEventListener:Lcom/rance/library/ButtonEventListener;

    if-eqz v0, :cond_1

    .line 459
    invoke-interface {v0}, Lcom/rance/library/ButtonEventListener;->onExpand()V

    :cond_1
    return-void
.end method

.method public getButtonDatas()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/rance/library/ButtonData;",
            ">;"
        }
    .end annotation

    .line 336
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    return-object v0
.end method

.method public onAnimationUpdate(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 439
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->expandValueAnimator:Landroid/animation/ValueAnimator;

    if-eq p1, v0, :cond_0

    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->collapseValueAnimator:Landroid/animation/ValueAnimator;

    if-ne p1, v0, :cond_1

    .line 440
    :cond_0
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iput v0, p0, Lcom/rance/library/SectorMenuButton;->expandProgress:F

    .line 442
    :cond_1
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rotateValueAnimator:Landroid/animation/ValueAnimator;

    if-ne p1, v0, :cond_2

    .line 443
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lcom/rance/library/SectorMenuButton;->rotateProgress:F

    .line 445
    :cond_2
    iget-boolean p1, p0, Lcom/rance/library/SectorMenuButton;->maskAttached:Z

    if-eqz p1, :cond_3

    .line 446
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->maskView:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton$MaskView;->-$$Nest$mupdateButtons(Lcom/rance/library/SectorMenuButton$MaskView;)V

    .line 447
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->maskView:Lcom/rance/library/SectorMenuButton$MaskView;

    invoke-virtual {p1}, Lcom/rance/library/SectorMenuButton$MaskView;->invalidate()V

    :cond_3
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 353
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 354
    invoke-direct {p0, p1}, Lcom/rance/library/SectorMenuButton;->drawButton(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 345
    iget p1, p0, Lcom/rance/library/SectorMenuButton;->mainButtonSizePx:I

    iget p2, p0, Lcom/rance/library/SectorMenuButton;->buttonSideMarginPx:I

    mul-int/lit8 v0, p2, 0x2

    add-int/2addr v0, p1

    mul-int/lit8 p2, p2, 0x2

    add-int/2addr p1, p2

    .line 348
    invoke-virtual {p0, v0, p1}, Lcom/rance/library/SectorMenuButton;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 359
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 360
    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton;->initButtonInfo()V

    .line 361
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->invalidate()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 366
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->pressPointF:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 367
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    if-eq v0, v2, :cond_1

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    goto :goto_0

    .line 379
    :cond_0
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRectF:Landroid/graphics/RectF;

    invoke-direct {p0, v1, v0}, Lcom/rance/library/SectorMenuButton;->updatePressPosition(ILandroid/graphics/RectF;)V

    .line 389
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 382
    :cond_1
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->pressPointF:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->rawButtonRectF:Landroid/graphics/RectF;

    invoke-direct {p0, p1, v0}, Lcom/rance/library/SectorMenuButton;->isPointInRectF(Landroid/graphics/PointF;Landroid/graphics/RectF;)Z

    move-result p1

    if-nez p1, :cond_2

    return v2

    .line 385
    :cond_2
    invoke-direct {p0, v1, v1}, Lcom/rance/library/SectorMenuButton;->updatePressState(IZ)V

    .line 386
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton;->expand()V

    return v2

    .line 369
    :cond_3
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->checker:Lcom/rance/library/QuickClickChecker;

    invoke-virtual {p1}, Lcom/rance/library/QuickClickChecker;->isQuick()Z

    move-result p1

    if-eqz p1, :cond_4

    return v1

    .line 372
    :cond_4
    iput-boolean v2, p0, Lcom/rance/library/SectorMenuButton;->pressInButton:Z

    .line 373
    iget-boolean p1, p0, Lcom/rance/library/SectorMenuButton;->animating:Z

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    move p1, v2

    goto :goto_1

    :cond_5
    move p1, v1

    :goto_1
    if-eqz p1, :cond_6

    .line 375
    invoke-direct {p0, v1, v2}, Lcom/rance/library/SectorMenuButton;->updatePressState(IZ)V

    :cond_6
    return p1
.end method

.method public setButtonDatas(Ljava/util/List;)Lcom/rance/library/SectorMenuButton;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/rance/library/ButtonData;",
            ">;)",
            "Lcom/rance/library/SectorMenuButton;"
        }
    .end annotation

    if-eqz p1, :cond_5

    .line 310
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_4

    .line 313
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    .line 314
    iget-boolean v1, p0, Lcom/rance/library/SectorMenuButton;->isSelectionMode:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 316
    :try_start_0
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/rance/library/ButtonData;

    invoke-virtual {p1}, Lcom/rance/library/ButtonData;->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/rance/library/ButtonData;

    invoke-interface {v0, v2, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 318
    invoke-virtual {p1}, Ljava/lang/CloneNotSupportedException;->printStackTrace()V

    .line 322
    :cond_1
    :goto_0
    new-instance p1, Ljava/util/HashMap;

    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->buttonRects:Ljava/util/Map;

    .line 323
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    move v0, v2

    :goto_1
    const/4 v1, 0x1

    if-ge v0, p1, :cond_4

    .line 324
    iget-object v3, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/rance/library/ButtonData;

    if-nez v0, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    .line 325
    :goto_2
    invoke-virtual {v3, v1}, Lcom/rance/library/ButtonData;->setIsMainButton(Z)V

    .line 326
    invoke-virtual {v3}, Lcom/rance/library/ButtonData;->isMainButton()Z

    move-result v1

    if-eqz v1, :cond_3

    iget v1, p0, Lcom/rance/library/SectorMenuButton;->mainButtonSizePx:I

    goto :goto_3

    :cond_3
    iget v1, p0, Lcom/rance/library/SectorMenuButton;->subButtonSizePx:I

    .line 327
    :goto_3
    new-instance v4, Landroid/graphics/RectF;

    iget v5, p0, Lcom/rance/library/SectorMenuButton;->buttonSideMarginPx:I

    int-to-float v6, v5

    int-to-float v7, v5

    add-int v8, v1, v5

    int-to-float v8, v8

    add-int/2addr v1, v5

    int-to-float v1, v1

    invoke-direct {v4, v6, v7, v8, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 329
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton;->buttonRects:Ljava/util/Map;

    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 331
    :cond_4
    new-instance p1, Lcom/rance/library/AngleCalculator;

    iget v0, p0, Lcom/rance/library/SectorMenuButton;->startAngle:F

    iget v2, p0, Lcom/rance/library/SectorMenuButton;->endAngle:F

    iget-object v3, p0, Lcom/rance/library/SectorMenuButton;->buttonDatas:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v1

    invoke-direct {p1, v0, v2, v3}, Lcom/rance/library/AngleCalculator;-><init>(FFI)V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->angleCalculator:Lcom/rance/library/AngleCalculator;

    :cond_5
    :goto_4
    return-object p0
.end method

.method public setButtonEventListener(Lcom/rance/library/ButtonEventListener;)V
    .locals 0

    .line 291
    iput-object p1, p0, Lcom/rance/library/SectorMenuButton;->buttonEventListener:Lcom/rance/library/ButtonEventListener;

    return-void
.end method

.method public setCollapseAnimatorInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 304
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->collapseValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_0
    return-void
.end method

.method public setExpandAnimatorInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 297
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton;->expandValueAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    :cond_0
    return-void
.end method

.method public sp2px(Landroid/content/Context;F)I
    .locals 0

    .line 827
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr p2, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method
