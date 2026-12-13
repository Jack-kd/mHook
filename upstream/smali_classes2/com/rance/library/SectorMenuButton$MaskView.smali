.class Lcom/rance/library/SectorMenuButton$MaskView;
.super Landroid/view/View;
.source "SectorMenuButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/rance/library/SectorMenuButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "MaskView"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;,
        Lcom/rance/library/SectorMenuButton$MaskView$RippleState;
    }
.end annotation


# static fields
.field private static final IDLE:I = 0x0

.field private static final RIPPLED:I = 0x2

.field private static final RIPPLING:I = 0x1


# instance fields
.field private SectorMenuButton:Lcom/rance/library/SectorMenuButton;

.field private checker:Lcom/rance/library/QuickClickChecker;

.field private clickIndex:I

.field private expandDesCoordinateMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/rance/library/ButtonData;",
            "Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;",
            ">;"
        }
    .end annotation
.end field

.field private initialSubButtonRectF:Landroid/graphics/RectF;

.field private matrixArray:[Landroid/graphics/Matrix;

.field private paint:Landroid/graphics/Paint;

.field private rippleRadius:F

.field private rippleState:I

.field private touchRectF:Landroid/graphics/RectF;

.field private touchRippleAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method static bridge synthetic -$$Nest$fgetSectorMenuButton(Lcom/rance/library/SectorMenuButton$MaskView;)Lcom/rance/library/SectorMenuButton;
    .locals 0

    iget-object p0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrippleRadius(Lcom/rance/library/SectorMenuButton$MaskView;)F
    .locals 0

    iget p0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->rippleRadius:F

    return p0
.end method

.method static bridge synthetic -$$Nest$minitButtonRect(Lcom/rance/library/SectorMenuButton$MaskView;)V
    .locals 0

    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton$MaskView;->initButtonRect()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreset(Lcom/rance/library/SectorMenuButton$MaskView;)V
    .locals 0

    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton$MaskView;->reset()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetRippleState(Lcom/rance/library/SectorMenuButton$MaskView;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/rance/library/SectorMenuButton$MaskView;->setRippleState(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateButtons(Lcom/rance/library/SectorMenuButton$MaskView;)V
    .locals 0

    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton$MaskView;->updateButtons()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/rance/library/SectorMenuButton;)V
    .locals 2

    .line 871
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 846
    iput p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->clickIndex:I

    .line 872
    iput-object p2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    .line 874
    new-instance p2, Lcom/rance/library/QuickClickChecker;

    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetcheckThreshold(Lcom/rance/library/SectorMenuButton;)I

    move-result v0

    invoke-direct {p2, v0}, Lcom/rance/library/QuickClickChecker;-><init>(I)V

    iput-object p2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->checker:Lcom/rance/library/QuickClickChecker;

    .line 876
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->paint:Landroid/graphics/Paint;

    .line 877
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 878
    iget-object p2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->paint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 880
    iget-object p2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {p2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonDatas(Lcom/rance/library/SectorMenuButton;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    new-array p2, p2, [Landroid/graphics/Matrix;

    iput-object p2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->matrixArray:[Landroid/graphics/Matrix;

    .line 881
    :goto_0
    iget-object p2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->matrixArray:[Landroid/graphics/Matrix;

    array-length v0, p2

    if-ge p1, v0, :cond_0

    .line 882
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    aput-object v0, p2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 885
    :cond_0
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->initialSubButtonRectF:Landroid/graphics/RectF;

    .line 886
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->touchRectF:Landroid/graphics/RectF;

    .line 888
    new-instance p1, Ljava/util/HashMap;

    iget-object p2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {p2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonDatas(Lcom/rance/library/SectorMenuButton;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    invoke-direct {p1, p2}, Ljava/util/HashMap;-><init>(I)V

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->expandDesCoordinateMap:Ljava/util/Map;

    .line 889
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetmaskBackgroundColor(Lcom/rance/library/SectorMenuButton;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/rance/library/SectorMenuButton$MaskView;->setBackgroundColor(I)V

    const/4 p1, 0x2

    .line 891
    new-array p1, p1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->touchRippleAnimator:Landroid/animation/ValueAnimator;

    .line 892
    iget-object p2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {p2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpandAnimDuration(Lcom/rance/library/SectorMenuButton;)I

    move-result p2

    int-to-float p2, p2

    const v0, 0x3f666666    # 0.9f

    mul-float/2addr p2, v0

    float-to-long v0, p2

    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 893
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->touchRippleAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/rance/library/SectorMenuButton$MaskView$1;

    invoke-direct {p2, p0}, Lcom/rance/library/SectorMenuButton$MaskView$1;-><init>(Lcom/rance/library/SectorMenuButton$MaskView;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 900
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->touchRippleAnimator:Landroid/animation/ValueAnimator;

    new-instance p2, Lcom/rance/library/SectorMenuButton$MaskView$2;

    invoke-direct {p2, p0}, Lcom/rance/library/SectorMenuButton$MaskView$2;-><init>(Lcom/rance/library/SectorMenuButton$MaskView;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawButtons(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 3

    .line 1073
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonDatas(Lcom/rance/library/SectorMenuButton;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    .line 1074
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1075
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->matrixArray:[Landroid/graphics/Matrix;

    aget-object v1, v1, v0

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 1076
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonDatas(Lcom/rance/library/SectorMenuButton;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/rance/library/ButtonData;

    .line 1077
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2, p1, p2, v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$mdrawButton(Lcom/rance/library/SectorMenuButton;Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/rance/library/ButtonData;)V

    .line 1078
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private getRippleState()I
    .locals 1

    .line 962
    iget v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->rippleState:I

    return v0
.end method

.method private getTouchedButtonIndex()I
    .locals 4

    const/4 v0, 0x0

    .line 993
    :goto_0
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonDatas(Lcom/rance/library/SectorMenuButton;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 994
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonDatas(Lcom/rance/library/SectorMenuButton;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/rance/library/ButtonData;

    .line 995
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->expandDesCoordinateMap:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;

    if-nez v0, :cond_0

    .line 997
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonRects(Lcom/rance/library/SectorMenuButton;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    .line 998
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->touchRectF:Landroid/graphics/RectF;

    invoke-virtual {v2, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    goto :goto_1

    .line 1000
    :cond_0
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->touchRectF:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/rance/library/SectorMenuButton$MaskView;->initialSubButtonRectF:Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1001
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->touchRectF:Landroid/graphics/RectF;

    iget v3, v2, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;->moveX:F

    iget v2, v2, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;->moveY:F

    neg-float v2, v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 1004
    :goto_1
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetpressPointF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/PointF;

    move-result-object v2

    iget-object v3, p0, Lcom/rance/library/SectorMenuButton$MaskView;->touchRectF:Landroid/graphics/RectF;

    invoke-static {v1, v2, v3}, Lcom/rance/library/SectorMenuButton;->-$$Nest$misPointInRectF(Lcom/rance/library/SectorMenuButton;Landroid/graphics/PointF;Landroid/graphics/RectF;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    return v0
.end method

.method private initButtonRect()V
    .locals 7

    const/4 v0, 0x0

    .line 1012
    :goto_0
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonDatas(Lcom/rance/library/SectorMenuButton;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 1013
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonDatas(Lcom/rance/library/SectorMenuButton;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/rance/library/ButtonData;

    .line 1014
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonRects(Lcom/rance/library/SectorMenuButton;)Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    if-nez v0, :cond_0

    .line 1016
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v3}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonSideMarginPx(Lcom/rance/library/SectorMenuButton;)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->left:F

    .line 1017
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v3}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonSideMarginPx(Lcom/rance/library/SectorMenuButton;)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 1018
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v3}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonSideMarginPx(Lcom/rance/library/SectorMenuButton;)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->top:F

    .line 1019
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;

    move-result-object v2

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    iget-object v3, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v3}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonSideMarginPx(Lcom/rance/library/SectorMenuButton;)I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, v1, Landroid/graphics/RectF;->bottom:F

    goto :goto_1

    .line 1021
    :cond_0
    iget v2, v1, Landroid/graphics/RectF;->left:F

    .line 1022
    iget v3, v1, Landroid/graphics/RectF;->top:F

    .line 1023
    iget-object v4, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v4}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetsubButtonSizePx(Lcom/rance/library/SectorMenuButton;)I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    .line 1024
    iget-object v5, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v5}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    add-float/2addr v5, v2

    iget-object v6, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v6}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonSideMarginPx(Lcom/rance/library/SectorMenuButton;)I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v5, v6

    int-to-float v4, v4

    sub-float/2addr v5, v4

    iput v5, v1, Landroid/graphics/RectF;->left:F

    .line 1025
    iget-object v5, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v5}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    add-float/2addr v2, v5

    iget-object v5, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v5}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonSideMarginPx(Lcom/rance/library/SectorMenuButton;)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v2, v5

    add-float/2addr v2, v4

    iput v2, v1, Landroid/graphics/RectF;->right:F

    .line 1026
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    add-float/2addr v2, v3

    iget-object v5, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v5}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonSideMarginPx(Lcom/rance/library/SectorMenuButton;)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v2, v5

    sub-float/2addr v2, v4

    iput v2, v1, Landroid/graphics/RectF;->top:F

    .line 1027
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    add-float/2addr v3, v2

    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonSideMarginPx(Lcom/rance/library/SectorMenuButton;)I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v3, v2

    add-float/2addr v3, v4

    iput v3, v1, Landroid/graphics/RectF;->bottom:F

    .line 1028
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->initialSubButtonRectF:Landroid/graphics/RectF;

    invoke-virtual {v2, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 1029
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->touchRectF:Landroid/graphics/RectF;

    invoke-virtual {v2, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method private onButtonPressed()V
    .locals 3

    .line 970
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonEventListener(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/ButtonEventListener;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 971
    iget v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->clickIndex:I

    if-lez v0, :cond_0

    .line 972
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonEventListener(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/ButtonEventListener;

    move-result-object v0

    iget v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->clickIndex:I

    invoke-interface {v0, v1}, Lcom/rance/library/ButtonEventListener;->onButtonClicked(I)V

    .line 975
    :cond_0
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetisSelectionMode(Lcom/rance/library/SectorMenuButton;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 976
    iget v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->clickIndex:I

    if-lez v0, :cond_2

    .line 977
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonDatas(Lcom/rance/library/SectorMenuButton;)Ljava/util/List;

    move-result-object v0

    iget v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->clickIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/rance/library/ButtonData;

    .line 978
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$mgetMainButtonData(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/ButtonData;

    move-result-object v1

    .line 979
    invoke-virtual {v0}, Lcom/rance/library/ButtonData;->isIconButton()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    .line 980
    invoke-virtual {v1, v2}, Lcom/rance/library/ButtonData;->setIsIconButton(Z)V

    .line 981
    invoke-virtual {v0}, Lcom/rance/library/ButtonData;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/rance/library/ButtonData;->setIcon(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 983
    invoke-virtual {v1, v2}, Lcom/rance/library/ButtonData;->setIsIconButton(Z)V

    .line 984
    invoke-virtual {v0}, Lcom/rance/library/ButtonData;->getTexts()[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/rance/library/ButtonData;->setTexts([Ljava/lang/String;)V

    .line 986
    :goto_0
    invoke-virtual {v0}, Lcom/rance/library/ButtonData;->getBackgroundColor()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/rance/library/ButtonData;->setBackgroundColor(I)V

    .line 989
    :cond_2
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-virtual {v0}, Lcom/rance/library/SectorMenuButton;->collapse()V

    return-void
.end method

.method private reset()V
    .locals 1

    const/4 v0, 0x0

    .line 953
    invoke-direct {p0, v0}, Lcom/rance/library/SectorMenuButton$MaskView;->setRippleState(I)V

    return-void
.end method

.method private setRippleState(I)V
    .locals 0

    .line 957
    iput p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->rippleState:I

    return-void
.end method

.method private updateButtons()V
    .locals 10

    .line 1035
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonDatas(Lcom/rance/library/SectorMenuButton;)Ljava/util/List;

    move-result-object v0

    .line 1036
    iget-object v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetmainButtonSizePx(Lcom/rance/library/SectorMenuButton;)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    .line 1037
    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetsubButtonSizePx(Lcom/rance/library/SectorMenuButton;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    .line 1038
    iget-object v3, p0, Lcom/rance/library/SectorMenuButton$MaskView;->matrixArray:[Landroid/graphics/Matrix;

    const/4 v4, 0x0

    aget-object v3, v3, v4

    .line 1039
    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    .line 1040
    iget-object v4, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v4}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetmainButtonRotateDegree(Lcom/rance/library/SectorMenuButton;)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v5}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrotateProgress(Lcom/rance/library/SectorMenuButton;)F

    move-result v5

    mul-float/2addr v4, v5

    iget-object v5, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v5}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;

    move-result-object v5

    .line 1041
    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v6, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v6}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetrawButtonRectF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/RectF;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    .line 1040
    invoke-virtual {v3, v4, v5, v6}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    const/4 v3, 0x1

    .line 1042
    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 1043
    iget-object v4, p0, Lcom/rance/library/SectorMenuButton$MaskView;->matrixArray:[Landroid/graphics/Matrix;

    aget-object v4, v4, v3

    .line 1044
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/rance/library/ButtonData;

    .line 1045
    invoke-virtual {v4}, Landroid/graphics/Matrix;->reset()V

    .line 1046
    iget-object v6, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v6}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpanded(Lcom/rance/library/SectorMenuButton;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 1047
    iget-object v6, p0, Lcom/rance/library/SectorMenuButton$MaskView;->expandDesCoordinateMap:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;

    .line 1048
    iget-object v6, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v6}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpandProgress(Lcom/rance/library/SectorMenuButton;)F

    move-result v6

    iget v7, v5, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;->moveX:F

    mul-float/2addr v6, v7

    .line 1049
    iget-object v7, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v7}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpandProgress(Lcom/rance/library/SectorMenuButton;)F

    move-result v7

    iget v5, v5, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;->moveY:F

    neg-float v5, v5

    mul-float/2addr v7, v5

    .line 1050
    invoke-virtual {v4, v6, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_2

    :cond_0
    add-int v6, v1, v2

    .line 1052
    iget-object v7, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v7}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetbuttonGapPx(Lcom/rance/library/SectorMenuButton;)I

    move-result v7

    add-int/2addr v6, v7

    .line 1055
    iget-object v7, p0, Lcom/rance/library/SectorMenuButton$MaskView;->expandDesCoordinateMap:Ljava/util/Map;

    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;

    if-nez v7, :cond_1

    .line 1057
    iget-object v7, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v7}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetangleCalculator(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/AngleCalculator;

    move-result-object v7

    invoke-virtual {v7, v6, v3}, Lcom/rance/library/AngleCalculator;->getMoveX(II)I

    move-result v7

    int-to-float v7, v7

    .line 1058
    iget-object v8, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v8}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetangleCalculator(Lcom/rance/library/SectorMenuButton;)Lcom/rance/library/AngleCalculator;

    move-result-object v8

    invoke-virtual {v8, v6, v3}, Lcom/rance/library/AngleCalculator;->getMoveY(II)I

    move-result v6

    int-to-float v6, v6

    .line 1059
    new-instance v8, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;

    invoke-direct {v8, v7, v6}, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;-><init>(FF)V

    .line 1060
    iget-object v9, p0, Lcom/rance/library/SectorMenuButton$MaskView;->expandDesCoordinateMap:Ljava/util/Map;

    invoke-interface {v9, v5, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1062
    :cond_1
    iget v5, v7, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;->moveX:F

    .line 1063
    iget v6, v7, Lcom/rance/library/SectorMenuButton$MaskView$ExpandMoveCoordinate;->moveY:F

    move v7, v5

    .line 1065
    :goto_1
    iget-object v5, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v5}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpandProgress(Lcom/rance/library/SectorMenuButton;)F

    move-result v5

    mul-float/2addr v5, v7

    .line 1066
    iget-object v7, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v7}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpandProgress(Lcom/rance/library/SectorMenuButton;)F

    move-result v7

    neg-float v6, v6

    mul-float/2addr v7, v6

    .line 1067
    invoke-virtual {v4, v5, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public onClickMainButton()V
    .locals 1

    const/4 v0, 0x0

    .line 966
    iput v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->clickIndex:I

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 917
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 918
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0}, Lcom/rance/library/SectorMenuButton$MaskView;->drawButtons(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 911
    invoke-virtual {p0}, Lcom/rance/library/SectorMenuButton$MaskView;->getRootView()Landroid/view/View;

    move-result-object p1

    .line 912
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    invoke-virtual {p0, p2, p1}, Lcom/rance/library/SectorMenuButton$MaskView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 923
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetpressPointF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 924
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_4

    if-eq v0, v2, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 936
    :cond_0
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    iget v1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->clickIndex:I

    iget-object v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->touchRectF:Landroid/graphics/RectF;

    invoke-static {v0, v1, v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$mupdatePressPosition(Lcom/rance/library/SectorMenuButton;ILandroid/graphics/RectF;)V

    goto :goto_0

    .line 939
    :cond_1
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {v0}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetpressPointF(Lcom/rance/library/SectorMenuButton;)Landroid/graphics/PointF;

    move-result-object v3

    iget-object v4, p0, Lcom/rance/library/SectorMenuButton$MaskView;->touchRectF:Landroid/graphics/RectF;

    invoke-static {v0, v3, v4}, Lcom/rance/library/SectorMenuButton;->-$$Nest$misPointInRectF(Lcom/rance/library/SectorMenuButton;Landroid/graphics/PointF;Landroid/graphics/RectF;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 940
    iget p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->clickIndex:I

    if-gez p1, :cond_2

    .line 941
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-virtual {p1}, Lcom/rance/library/SectorMenuButton;->collapse()V

    :cond_2
    return v2

    .line 945
    :cond_3
    iget-object v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    iget v2, p0, Lcom/rance/library/SectorMenuButton$MaskView;->clickIndex:I

    invoke-static {v0, v2, v1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$mupdatePressState(Lcom/rance/library/SectorMenuButton;IZ)V

    .line 946
    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton$MaskView;->onButtonPressed()V

    .line 949
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 926
    :cond_4
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->checker:Lcom/rance/library/QuickClickChecker;

    invoke-virtual {p1}, Lcom/rance/library/QuickClickChecker;->isQuick()Z

    move-result p1

    if-eqz p1, :cond_5

    return v1

    .line 929
    :cond_5
    invoke-direct {p0}, Lcom/rance/library/SectorMenuButton$MaskView;->getTouchedButtonIndex()I

    move-result p1

    iput p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->clickIndex:I

    .line 930
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpanded(Lcom/rance/library/SectorMenuButton;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 931
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    iget v0, p0, Lcom/rance/library/SectorMenuButton$MaskView;->clickIndex:I

    invoke-static {p1, v0, v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$mupdatePressState(Lcom/rance/library/SectorMenuButton;IZ)V

    .line 933
    :cond_6
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1, v2}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fputpressInButton(Lcom/rance/library/SectorMenuButton;Z)V

    .line 934
    iget-object p1, p0, Lcom/rance/library/SectorMenuButton$MaskView;->SectorMenuButton:Lcom/rance/library/SectorMenuButton;

    invoke-static {p1}, Lcom/rance/library/SectorMenuButton;->-$$Nest$fgetexpanded(Lcom/rance/library/SectorMenuButton;)Z

    move-result p1

    return p1
.end method
