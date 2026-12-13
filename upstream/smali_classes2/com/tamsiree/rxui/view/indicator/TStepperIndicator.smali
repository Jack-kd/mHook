.class public Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;
.super Landroid/view/View;
.source "TStepperIndicator.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;,
        Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$OnStepClickListener;
    }
.end annotation


# static fields
.field private static final DEFAULT_ANIMATION_DURATION:I = 0xc8

.field private static final EXPAND_MARK:F = 1.3f

.field private static final STEP_INVALID:I = -0x1

.field private static final TAG:Ljava/lang/String; = "StepperIndicator"


# instance fields
.field private animCheckRadius:F

.field private animDuration:I

.field private animIndicatorRadius:F

.field private animProgress:F

.field private animatorSet:Landroid/animation/AnimatorSet;

.field private bottomIndicatorHeight:F

.field private bottomIndicatorMarginTop:F

.field private bottomIndicatorWidth:F

.field private checkAnimator:Landroid/animation/ObjectAnimator;

.field private checkRadius:F

.field private circlePaint:Landroid/graphics/Paint;

.field private circleRadius:F

.field private currentStep:I

.field private doneIcon:Landroid/graphics/drawable/Drawable;

.field private gestureDetector:Landroid/view/GestureDetector;

.field private gestureListener:Landroid/view/GestureDetector$OnGestureListener;

.field private indicatorAnimator:Landroid/animation/ObjectAnimator;

.field private indicatorPaint:Landroid/graphics/Paint;

.field private indicatorRadius:F

.field private indicators:[F

.field private labelLayouts:[Landroid/text/StaticLayout;

.field private labelMarginTop:F

.field private labelPaint:Landroid/text/TextPaint;

.field private labelSize:F

.field private labels:[Ljava/lang/CharSequence;

.field private lineAnimator:Landroid/animation/ObjectAnimator;

.field private lineDoneAnimatedPaint:Landroid/graphics/Paint;

.field private lineDonePaint:Landroid/graphics/Paint;

.field private lineLength:F

.field private lineMargin:F

.field private linePaint:Landroid/graphics/Paint;

.field private linePathList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field private maxLabelHeight:F

.field private onStepClickListeners:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$OnStepClickListener;",
            ">;"
        }
    .end annotation
.end field

.field private pager:Landroidx/viewpager/widget/ViewPager;

.field private previousStep:I

.field private showDoneIcon:Z

.field private showLabels:Z

.field private showStepTextNumber:Z

.field private stepAreaRect:Landroid/graphics/Rect;

.field private stepAreaRectF:Landroid/graphics/RectF;

.field private stepCount:I

.field private stepTextNumberPaint:Landroid/graphics/Paint;

.field private stepsCirclePaintList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;"
        }
    .end annotation
.end field

.field private stepsClickAreas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private stepsIndicatorPaintList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;"
        }
    .end annotation
.end field

.field private stepsTextNumberPaintList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;"
        }
    .end annotation
.end field

.field private useBottomIndicator:Z

.field private useBottomIndicatorWithStepColors:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 256
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 260
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 264
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePathList:Ljava/util/List;

    const/4 v0, 0x0

    .line 157
    iput v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorMarginTop:F

    .line 161
    iput v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorWidth:F

    .line 165
    iput v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorHeight:F

    .line 186
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->onStepClickListeners:Ljava/util/List;

    .line 203
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRect:Landroid/graphics/Rect;

    .line 204
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRectF:Landroid/graphics/RectF;

    .line 230
    new-instance v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$1;-><init>(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->gestureListener:Landroid/view/GestureDetector$OnGestureListener;

    .line 265
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 1

    .line 271
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 128
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    iput-object p4, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePathList:Ljava/util/List;

    const/4 p4, 0x0

    .line 157
    iput p4, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorMarginTop:F

    .line 161
    iput p4, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorWidth:F

    .line 165
    iput p4, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorHeight:F

    .line 186
    new-instance p4, Ljava/util/ArrayList;

    const/4 v0, 0x0

    invoke-direct {p4, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p4, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->onStepClickListeners:Ljava/util/List;

    .line 203
    new-instance p4, Landroid/graphics/Rect;

    invoke-direct {p4}, Landroid/graphics/Rect;-><init>()V

    iput-object p4, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRect:Landroid/graphics/Rect;

    .line 204
    new-instance p4, Landroid/graphics/RectF;

    invoke-direct {p4}, Landroid/graphics/RectF;-><init>()V

    iput-object p4, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRectF:Landroid/graphics/RectF;

    .line 230
    new-instance p4, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$1;

    invoke-direct {p4, p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$1;-><init>(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;)V

    iput-object p4, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->gestureListener:Landroid/view/GestureDetector$OnGestureListener;

    .line 272
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;)Ljava/util/List;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsClickAreas:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;)Ljava/util/List;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->onStepClickListeners:Ljava/util/List;

    return-object p0
.end method

.method private calculateMaxLabelHeight(I)V
    .locals 10

    .line 679
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showLabels:Z

    if-nez v0, :cond_0

    goto :goto_2

    .line 682
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$dimen;->stpi_two_dp:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 683
    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    div-int/2addr p1, v1

    sub-int v4, p1, v0

    if-gtz v4, :cond_1

    goto :goto_2

    .line 688
    :cond_1
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labels:[Ljava/lang/CharSequence;

    array-length p1, p1

    new-array p1, p1, [Landroid/text/StaticLayout;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelLayouts:[Landroid/text/StaticLayout;

    const/4 p1, 0x0

    .line 689
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->maxLabelHeight:F

    .line 690
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {p1}, Landroid/text/TextPaint;->descent()F

    move-result p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->ascent()F

    move-result v0

    sub-float/2addr p1, v0

    const/4 v0, 0x0

    .line 691
    :goto_0
    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labels:[Ljava/lang/CharSequence;

    array-length v2, v1

    if-ge v0, v2, :cond_3

    .line 692
    aget-object v1, v1, v0

    if-nez v1, :cond_2

    goto :goto_1

    .line 694
    :cond_2
    iget-object v9, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelLayouts:[Landroid/text/StaticLayout;

    new-instance v1, Landroid/text/StaticLayout;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labels:[Ljava/lang/CharSequence;

    aget-object v2, v2, v0

    iget-object v3, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelPaint:Landroid/text/TextPaint;

    sget-object v5, Landroid/text/Layout$Alignment;->ALIGN_NORMAL:Landroid/text/Layout$Alignment;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct/range {v1 .. v8}, Landroid/text/StaticLayout;-><init>(Ljava/lang/CharSequence;Landroid/text/TextPaint;ILandroid/text/Layout$Alignment;FFZ)V

    aput-object v1, v9, v0

    .line 696
    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->maxLabelHeight:F

    iget-object v2, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelLayouts:[Landroid/text/StaticLayout;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->maxLabelHeight:F

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-void
.end method

.method private compute()V
    .locals 7

    .line 580
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    if-eqz v0, :cond_4

    .line 585
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicators:[F

    .line 586
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePathList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 588
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circleRadius:F

    const v1, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    add-float/2addr v0, v1

    .line 589
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->useBottomIndicator:Z

    if-eqz v1, :cond_0

    .line 590
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorWidth:F

    div-float/2addr v0, v2

    .line 592
    :cond_0
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showLabels:Z

    if-eqz v1, :cond_1

    .line 594
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getMeasuredWidth()I

    move-result v0

    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    div-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr v0, v2

    .line 599
    :cond_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getMeasuredWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v3, v0, v2

    sub-float/2addr v1, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    add-int/lit8 v3, v3, -0x1

    int-to-float v3, v3

    div-float/2addr v1, v3

    .line 600
    iget v3, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circleRadius:F

    mul-float/2addr v3, v2

    iget-object v4, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    add-float/2addr v3, v4

    sub-float v3, v1, v3

    iget v4, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineMargin:F

    mul-float/2addr v4, v2

    sub-float/2addr v3, v4

    iput v3, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineLength:F

    const/4 v3, 0x0

    move v4, v3

    .line 603
    :goto_0
    iget-object v5, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicators:[F

    array-length v6, v5

    if-ge v4, v6, :cond_2

    int-to-float v6, v4

    mul-float/2addr v6, v1

    add-float/2addr v6, v0

    .line 604
    aput v6, v5, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 606
    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicators:[F

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    if-ge v3, v1, :cond_3

    .line 607
    aget v1, v0, v3

    add-int/lit8 v3, v3, 0x1

    aget v0, v0, v3

    add-float/2addr v1, v0

    div-float/2addr v1, v2

    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineLength:F

    div-float/2addr v0, v2

    sub-float/2addr v1, v0

    .line 608
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 609
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getStepCenterY()F

    move-result v4

    .line 610
    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 611
    iget v5, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineLength:F

    add-float/2addr v1, v5

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 612
    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePathList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 615
    :cond_3
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->computeStepsClickAreas()V

    return-void

    .line 581
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "circlePaint is invalid! Make sure you setup the field circlePaint before calling compute() method!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static createPathEffect(FFF)Landroid/graphics/PathEffect;
    .locals 3

    .line 305
    new-instance v0, Landroid/graphics/DashPathEffect;

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput p0, v1, v2

    const/4 v2, 0x1

    aput p0, v1, v2

    mul-float/2addr p1, p0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    return-object v0
.end method

.method public static drawLayout(Landroid/text/Layout;FFLandroid/graphics/Canvas;Landroid/text/TextPaint;)V
    .locals 0

    .line 313
    invoke-virtual {p3}, Landroid/graphics/Canvas;->save()I

    .line 314
    invoke-virtual {p3, p1, p2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 315
    invoke-virtual {p0, p3}, Landroid/text/Layout;->draw(Landroid/graphics/Canvas;)V

    .line 316
    invoke-virtual {p3}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private getBottomIndicatorHeight()I
    .locals 2

    .line 667
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->useBottomIndicator:Z

    if-eqz v0, :cond_0

    .line 668
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorHeight:F

    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorMarginTop:F

    add-float/2addr v0, v1

    float-to-int v0, v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private getMaxLabelHeight()F
    .locals 2

    .line 675
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showLabels:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->maxLabelHeight:F

    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelMarginTop:F

    add-float/2addr v0, v1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private getPaint(ILjava/util/List;Landroid/graphics/Paint;)Landroid/graphics/Paint;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Landroid/graphics/Paint;",
            ">;",
            "Landroid/graphics/Paint;",
            ")",
            "Landroid/graphics/Paint;"
        }
    .end annotation

    .line 859
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->isStepValid(I)Z

    .line 862
    const-string v0, "StepperIndicator"

    if-eqz p2, :cond_0

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 864
    :try_start_0
    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Paint;
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 867
    :catch_0
    const-string p1, "getPaint: could not find the specific step paint to use! Try to use default instead!"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_1

    if-eqz p3, :cond_1

    goto :goto_1

    :cond_1
    move-object p3, p1

    :goto_1
    if-nez p3, :cond_2

    .line 877
    const-string p1, "getPaint: could not use default paint for the specific step! Using random Paint instead!"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 879
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getRandomPaint()Landroid/graphics/Paint;

    move-result-object p3

    :cond_2
    return-object p3
.end method

.method public static getPrimaryColor(Landroid/content/Context;)I
    .locals 4

    .line 276
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "colorPrimary"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    .line 279
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 280
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const/4 v2, 0x1

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 281
    iget p0, v1, Landroid/util/TypedValue;->data:I

    return p0

    :cond_0
    const v0, 0x1010433

    .line 284
    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 285
    sget v1, Lcom/tamsiree/rxui/R$color;->stpi_default_primary_color:I

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p0

    .line 286
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    return p0
.end method

.method private getRandomColor()I
    .locals 4

    .line 557
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    const/16 v1, 0x100

    .line 558
    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    const/16 v1, 0xff

    invoke-static {v1, v2, v3, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    return v0
.end method

.method private getRandomPaint()Landroid/graphics/Paint;
    .locals 2

    .line 545
    new-instance v0, Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorPaint:Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    .line 546
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getRandomColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-object v0
.end method

.method private getStepCenterY()F
    .locals 2

    .line 701
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getMeasuredHeight()I

    move-result v0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getBottomIndicatorHeight()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getMaxLabelHeight()F

    move-result v1

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    return v0
.end method

.method private getStepCirclePaint(I)Landroid/graphics/Paint;
    .locals 2

    .line 843
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsCirclePaintList:Ljava/util/List;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0, v1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getPaint(ILjava/util/List;Landroid/graphics/Paint;)Landroid/graphics/Paint;

    move-result-object p1

    return-object p1
.end method

.method private getStepIndicatorPaint(I)Landroid/graphics/Paint;
    .locals 2

    .line 822
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsIndicatorPaintList:Ljava/util/List;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorPaint:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0, v1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getPaint(ILjava/util/List;Landroid/graphics/Paint;)Landroid/graphics/Paint;

    move-result-object p1

    return-object p1
.end method

.method private getStepTextNumberPaint(I)Landroid/graphics/Paint;
    .locals 2

    .line 832
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsTextNumberPaintList:Ljava/util/List;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepTextNumberPaint:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0, v1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getPaint(ILjava/util/List;Landroid/graphics/Paint;)Landroid/graphics/Paint;

    move-result-object p1

    return-object p1
.end method

.method public static getTextColorSecondary(Landroid/content/Context;)I
    .locals 2

    const v0, 0x1010038

    .line 297
    filled-new-array {v0}, [I

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 298
    sget v1, Lcom/tamsiree/rxui/R$color;->stpi_default_text_color:I

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p0

    .line 299
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    return p0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 320
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 323
    invoke-static {v1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getPrimaryColor(Landroid/content/Context;)I

    move-result v3

    .line 325
    sget v4, Lcom/tamsiree/rxui/R$color;->stpi_default_circle_color:I

    invoke-static {v1, v4}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v4

    .line 326
    sget v5, Lcom/tamsiree/rxui/R$dimen;->stpi_default_circle_radius:I

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    .line 327
    sget v6, Lcom/tamsiree/rxui/R$dimen;->stpi_default_circle_stroke_width:I

    invoke-virtual {v2, v6}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v6

    .line 331
    sget v7, Lcom/tamsiree/rxui/R$dimen;->stpi_default_indicator_radius:I

    invoke-virtual {v2, v7}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v7

    .line 333
    sget v8, Lcom/tamsiree/rxui/R$dimen;->stpi_default_line_stroke_width:I

    invoke-virtual {v2, v8}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v8

    .line 334
    sget v9, Lcom/tamsiree/rxui/R$dimen;->stpi_default_line_margin:I

    invoke-virtual {v2, v9}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v9

    .line 335
    sget v10, Lcom/tamsiree/rxui/R$color;->stpi_default_line_color:I

    invoke-static {v1, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v10

    .line 341
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getContext()Landroid/content/Context;

    move-result-object v11

    sget-object v12, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator:[I

    move-object/from16 v13, p2

    invoke-virtual {v11, v13, v12}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v11

    .line 343
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12}, Landroid/graphics/Paint;-><init>()V

    iput-object v12, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    .line 344
    sget v13, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_circleStrokeWidth:I

    .line 345
    invoke-virtual {v11, v13, v6}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v6

    .line 344
    invoke-virtual {v12, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 346
    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 347
    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    sget v12, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_circleColor:I

    invoke-virtual {v11, v12, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v4

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 348
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 351
    sget v4, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_stepCount:I

    const/4 v12, 0x2

    invoke-virtual {v11, v4, v12}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v4

    invoke-virtual {v0, v4}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->setStepCount(I)V

    .line 353
    sget v4, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_stepsCircleColors:I

    const/4 v13, 0x0

    invoke-virtual {v11, v4, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    if-eqz v4, :cond_2

    .line 355
    new-instance v14, Ljava/util/ArrayList;

    iget v15, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    invoke-direct {v14, v15}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v14, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsCirclePaintList:Ljava/util/List;

    move v14, v13

    .line 357
    :goto_0
    iget v15, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    if-ge v14, v15, :cond_2

    .line 359
    new-instance v15, Landroid/graphics/Paint;

    move/from16 p2, v12

    iget-object v12, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    invoke-direct {v15, v12}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    .line 360
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->isInEditMode()Z

    move-result v12

    if-eqz v12, :cond_0

    .line 362
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getRandomColor()I

    move-result v12

    invoke-virtual {v15, v12}, Landroid/graphics/Paint;->setColor(I)V

    move/from16 v16, v4

    goto :goto_1

    .line 365
    :cond_0
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v4}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v12

    .line 367
    iget v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    move/from16 v16, v4

    invoke-virtual {v12}, Landroid/content/res/TypedArray;->length()I

    move-result v4

    if-gt v6, v4, :cond_1

    .line 373
    invoke-virtual {v12, v14, v13}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v4

    invoke-virtual {v15, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 375
    invoke-virtual {v12}, Landroid/content/res/TypedArray;->recycle()V

    .line 378
    :goto_1
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsCirclePaintList:Ljava/util/List;

    invoke-interface {v4, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    move/from16 v12, p2

    move/from16 v4, v16

    const/4 v6, 0x1

    goto :goto_0

    .line 368
    :cond_1
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid number of colors for the circles. Please provide a list of colors with as many items as the number of steps required!"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    move/from16 p2, v12

    .line 382
    new-instance v4, Landroid/graphics/Paint;

    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    invoke-direct {v4, v6}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorPaint:Landroid/graphics/Paint;

    .line 383
    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 384
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorPaint:Landroid/graphics/Paint;

    sget v6, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_indicatorColor:I

    invoke-virtual {v11, v6, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 385
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorPaint:Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 387
    new-instance v4, Landroid/graphics/Paint;

    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorPaint:Landroid/graphics/Paint;

    invoke-direct {v4, v6}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepTextNumberPaint:Landroid/graphics/Paint;

    .line 388
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    sget v12, Lcom/tamsiree/rxui/R$dimen;->stpi_default_text_size:I

    invoke-virtual {v6, v12}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 390
    sget v4, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_showStepNumberInstead:I

    invoke-virtual {v11, v4, v13}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    iput-boolean v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showStepTextNumber:Z

    .line 393
    sget v4, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_stepsIndicatorColors:I

    .line 394
    invoke-virtual {v11, v4, v13}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v4

    if-eqz v4, :cond_a

    .line 397
    new-instance v6, Ljava/util/ArrayList;

    iget v12, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    invoke-direct {v6, v12}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsIndicatorPaintList:Ljava/util/List;

    .line 398
    iget-boolean v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showStepTextNumber:Z

    if-eqz v6, :cond_3

    .line 399
    new-instance v6, Ljava/util/ArrayList;

    iget v12, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    invoke-direct {v6, v12}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsTextNumberPaintList:Ljava/util/List;

    :cond_3
    move v6, v13

    .line 402
    :goto_2
    iget v12, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    if-ge v6, v12, :cond_a

    .line 403
    new-instance v12, Landroid/graphics/Paint;

    iget-object v14, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorPaint:Landroid/graphics/Paint;

    invoke-direct {v12, v14}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    .line 405
    iget-boolean v14, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showStepTextNumber:Z

    if-eqz v14, :cond_4

    new-instance v14, Landroid/graphics/Paint;

    iget-object v15, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepTextNumberPaint:Landroid/graphics/Paint;

    invoke-direct {v14, v15}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    goto :goto_3

    :cond_4
    const/4 v14, 0x0

    .line 406
    :goto_3
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->isInEditMode()Z

    move-result v15

    if-eqz v15, :cond_6

    .line 409
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getRandomColor()I

    move-result v15

    invoke-virtual {v12, v15}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v14, :cond_5

    .line 411
    invoke-virtual {v12}, Landroid/graphics/Paint;->getColor()I

    move-result v15

    invoke-virtual {v14, v15}, Landroid/graphics/Paint;->setColor(I)V

    :cond_5
    move/from16 v17, v4

    goto :goto_4

    .line 415
    :cond_6
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15, v4}, Landroid/content/res/Resources;->obtainTypedArray(I)Landroid/content/res/TypedArray;

    move-result-object v15

    .line 417
    iget v13, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    move/from16 v17, v4

    invoke-virtual {v15}, Landroid/content/res/TypedArray;->length()I

    move-result v4

    if-gt v13, v4, :cond_9

    const/4 v4, 0x0

    .line 423
    invoke-virtual {v15, v6, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v13

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v14, :cond_7

    .line 425
    invoke-virtual {v12}, Landroid/graphics/Paint;->getColor()I

    move-result v4

    invoke-virtual {v14, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 428
    :cond_7
    invoke-virtual {v15}, Landroid/content/res/TypedArray;->recycle()V

    .line 431
    :goto_4
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsIndicatorPaintList:Ljava/util/List;

    invoke-interface {v4, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 432
    iget-boolean v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showStepTextNumber:Z

    if-eqz v4, :cond_8

    if-eqz v14, :cond_8

    .line 433
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsTextNumberPaintList:Ljava/util/List;

    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_8
    add-int/lit8 v6, v6, 0x1

    move/from16 v4, v17

    const/4 v13, 0x0

    goto :goto_2

    .line 418
    :cond_9
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid number of colors for the indicators. Please provide a list of colors with as many items as the number of steps required!"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 438
    :cond_a
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    iput-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePaint:Landroid/graphics/Paint;

    .line 439
    sget v6, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_lineStrokeWidth:I

    .line 440
    invoke-virtual {v11, v6, v8}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v6

    .line 439
    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 441
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 442
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePaint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 443
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePaint:Landroid/graphics/Paint;

    sget v6, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_lineColor:I

    invoke-virtual {v11, v6, v10}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 444
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePaint:Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 446
    new-instance v4, Landroid/graphics/Paint;

    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePaint:Landroid/graphics/Paint;

    invoke-direct {v4, v6}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineDonePaint:Landroid/graphics/Paint;

    .line 447
    sget v6, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_lineDoneColor:I

    invoke-virtual {v11, v6, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 449
    new-instance v3, Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineDonePaint:Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineDoneAnimatedPaint:Landroid/graphics/Paint;

    .line 452
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_useBottomIndicator:I

    const/4 v4, 0x0

    invoke-virtual {v11, v3, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    iput-boolean v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->useBottomIndicator:Z

    if-eqz v3, :cond_c

    .line 455
    sget v3, Lcom/tamsiree/rxui/R$dimen;->stpi_default_bottom_indicator_height:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    .line 457
    sget v4, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_bottomIndicatorHeight:I

    .line 458
    invoke-virtual {v11, v4, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v3

    iput v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorHeight:F

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_b

    .line 461
    const-string v3, "StepperIndicator"

    const-string v4, "init: Invalid indicator height, disabling bottom indicator feature! Please provide a value greater than 0."

    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x0

    .line 463
    iput-boolean v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->useBottomIndicator:Z

    .line 467
    :cond_b
    sget v3, Lcom/tamsiree/rxui/R$dimen;->stpi_default_bottom_indicator_width:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    .line 468
    sget v4, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_bottomIndicatorWidth:I

    invoke-virtual {v11, v4, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v3

    iput v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorWidth:F

    .line 471
    sget v3, Lcom/tamsiree/rxui/R$dimen;->stpi_default_bottom_indicator_margin_top:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    .line 472
    sget v4, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_bottomIndicatorMarginTop:I

    .line 473
    invoke-virtual {v11, v4, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v3

    iput v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorMarginTop:F

    .line 475
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_useBottomIndicatorWithStepColors:I

    const/4 v4, 0x0

    .line 476
    invoke-virtual {v11, v3, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    iput-boolean v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->useBottomIndicatorWithStepColors:Z

    .line 479
    :cond_c
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_circleRadius:I

    invoke-virtual {v11, v3, v5}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v3

    iput v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circleRadius:F

    .line 480
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    iput v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->checkRadius:F

    .line 481
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_indicatorRadius:I

    invoke-virtual {v11, v3, v7}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v3

    iput v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorRadius:F

    .line 482
    iput v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animIndicatorRadius:F

    .line 483
    iget v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->checkRadius:F

    iput v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animCheckRadius:F

    .line 484
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_lineMargin:I

    invoke-virtual {v11, v3, v9}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v3

    iput v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineMargin:F

    .line 486
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_animDuration:I

    const/16 v4, 0xc8

    invoke-virtual {v11, v3, v4}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v3

    iput v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animDuration:I

    .line 487
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_showDoneIcon:I

    const/4 v6, 0x1

    invoke-virtual {v11, v3, v6}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v3

    iput-boolean v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showDoneIcon:Z

    .line 488
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_doneIconDrawable:I

    invoke-virtual {v11, v3}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iput-object v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->doneIcon:Landroid/graphics/drawable/Drawable;

    .line 491
    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v6}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelPaint:Landroid/text/TextPaint;

    .line 492
    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 494
    sget v3, Lcom/tamsiree/rxui/R$dimen;->stpi_default_label_size:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v3

    .line 495
    sget v4, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_labelSize:I

    invoke-virtual {v11, v4, v3}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v3

    iput v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelSize:F

    .line 496
    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 498
    sget v3, Lcom/tamsiree/rxui/R$dimen;->stpi_default_label_margin_top:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    .line 499
    sget v3, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_labelMarginTop:I

    invoke-virtual {v11, v3, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v2

    iput v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelMarginTop:F

    .line 501
    sget v2, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_showLabels:I

    const/4 v4, 0x0

    invoke-virtual {v11, v2, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showLabels(Z)V

    .line 502
    sget v2, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_labels:I

    invoke-virtual {v11, v2}, Landroid/content/res/TypedArray;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->setLabels([Ljava/lang/CharSequence;)V

    .line 504
    sget v2, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_labelColor:I

    invoke-virtual {v11, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-eqz v2, :cond_d

    .line 505
    sget v2, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_labelColor:I

    invoke-virtual {v11, v2, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->setLabelColor(I)V

    goto :goto_5

    .line 507
    :cond_d
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getTextColorSecondary(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->setLabelColor(I)V

    .line 510
    :goto_5
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->isInEditMode()Z

    move-result v2

    if-eqz v2, :cond_e

    iget-boolean v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showLabels:Z

    if-eqz v2, :cond_e

    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labels:[Ljava/lang/CharSequence;

    if-nez v2, :cond_e

    const/4 v2, 0x5

    .line 511
    new-array v2, v2, [Ljava/lang/CharSequence;

    const-string v3, "First"

    const/16 v16, 0x0

    aput-object v3, v2, v16

    const-string v3, "Second"

    const/4 v6, 0x1

    aput-object v3, v2, v6

    const-string v3, "Third"

    aput-object v3, v2, p2

    const/4 v3, 0x3

    const-string v4, "Fourth"

    aput-object v4, v2, v3

    const/4 v3, 0x4

    const-string v4, "Fifth"

    aput-object v4, v2, v3

    iput-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labels:[Ljava/lang/CharSequence;

    .line 514
    :cond_e
    sget v2, Lcom/tamsiree/rxui/R$styleable;->TStepperIndicator_stpi_stepCount:I

    invoke-virtual {v11, v2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v2

    if-nez v2, :cond_f

    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labels:[Ljava/lang/CharSequence;

    if-eqz v2, :cond_f

    .line 515
    array-length v2, v2

    invoke-virtual {v0, v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->setStepCount(I)V

    .line 518
    :cond_f
    invoke-virtual {v11}, Landroid/content/res/TypedArray;->recycle()V

    .line 520
    iget-boolean v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showDoneIcon:Z

    if-eqz v2, :cond_10

    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->doneIcon:Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_10

    .line 521
    sget v2, Lcom/tamsiree/rxui/R$drawable;->ic_done_white_18dp:I

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->doneIcon:Landroid/graphics/drawable/Drawable;

    .line 523
    :cond_10
    iget-object v1, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->doneIcon:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_11

    .line 524
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/tamsiree/rxui/R$dimen;->stpi_done_icon_size:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 525
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->doneIcon:Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 529
    :cond_11
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->isInEditMode()Z

    move-result v1

    if-eqz v1, :cond_12

    .line 530
    iget v1, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    int-to-float v1, v1

    div-float/2addr v1, v5

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    const/4 v6, 0x1

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    .line 534
    :cond_12
    new-instance v1, Landroid/view/GestureDetector;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->gestureListener:Landroid/view/GestureDetector$OnGestureListener;

    invoke-direct {v1, v2, v3}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v1, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->gestureDetector:Landroid/view/GestureDetector;

    return-void
.end method

.method private isStepValid(I)Z
    .locals 3

    if-ltz p1, :cond_0

    .line 895
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-gt p1, v0, :cond_0

    return v1

    .line 896
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid step position. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " is not a valid position! it should be between 0 and stepCount("

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ")"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private setLabelsUsingPageTitles()V
    .locals 5

    .line 1120
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    .line 1121
    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v1

    .line 1122
    new-array v2, v1, [Ljava/lang/CharSequence;

    iput-object v2, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labels:[Ljava/lang/CharSequence;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 1124
    iget-object v3, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labels:[Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroidx/viewpager/widget/PagerAdapter;->getPageTitle(I)Ljava/lang/CharSequence;

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public addOnStepClickListener(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$OnStepClickListener;)V
    .locals 1

    .line 1171
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->onStepClickListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clearOnStepClickListeners()V
    .locals 1

    .line 1191
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->onStepClickListeners:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public computeStepsClickAreas()V
    .locals 8

    .line 626
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 631
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicators:[F

    if-eqz v0, :cond_1

    .line 638
    new-instance v0, Ljava/util/ArrayList;

    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsClickAreas:Ljava/util/List;

    .line 641
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicators:[F

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget v3, v0, v2

    .line 644
    iget v4, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circleRadius:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v6, v4, v5

    sub-float v6, v3, v6

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 646
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getStepCenterY()F

    move-result v4

    iget v7, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circleRadius:F

    mul-float/2addr v7, v5

    sub-float/2addr v4, v7

    .line 647
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getStepCenterY()F

    move-result v5

    iget v7, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circleRadius:F

    add-float/2addr v5, v7

    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getBottomIndicatorHeight()I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v5, v7

    .line 650
    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7, v6, v4, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 651
    iget-object v3, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepsClickAreas:Ljava/util/List;

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void

    .line 632
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "indicators wasn\'t setup yet. Make sure the indicators are initialized and setup correctly before trying to compute the click area for each step!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 627
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "stepCount wasn\'t setup yet. Make sure you call setStepCount() before computing the steps click area!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getCurrentStep()I
    .locals 1

    .line 945
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    return v0
.end method

.method public getStepCount()I
    .locals 1

    .line 929
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    return v0
.end method

.method public isOnStepClickListenerAvailable()Z
    .locals 1

    .line 1200
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->onStepClickListeners:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 707
    invoke-direct {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getStepCenterY()F

    move-result v7

    .line 710
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animatorSet:Landroid/animation/AnimatorSet;

    const/4 v9, 0x1

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/animation/AnimatorSet;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_0

    move v10, v9

    goto :goto_0

    :cond_0
    const/4 v10, 0x0

    .line 711
    :goto_0
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineAnimator:Landroid/animation/ObjectAnimator;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_1

    move v11, v9

    goto :goto_1

    :cond_1
    const/4 v11, 0x0

    .line 712
    :goto_1
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorAnimator:Landroid/animation/ObjectAnimator;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_2

    move v12, v9

    goto :goto_2

    :cond_2
    const/4 v12, 0x0

    .line 713
    :goto_2
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->checkAnimator:Landroid/animation/ObjectAnimator;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_3

    move v13, v9

    goto :goto_3

    :cond_3
    const/4 v13, 0x0

    .line 715
    :goto_3
    iget v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->previousStep:I

    iget v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    add-int/lit8 v4, v3, -0x1

    if-ne v2, v4, :cond_4

    move v14, v9

    goto :goto_4

    :cond_4
    const/4 v14, 0x0

    :goto_4
    add-int/2addr v3, v9

    if-ne v2, v3, :cond_5

    move v15, v9

    goto :goto_5

    :cond_5
    const/4 v15, 0x0

    :goto_5
    const/4 v2, 0x0

    .line 718
    :goto_6
    iget-object v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicators:[F

    array-length v4, v3

    if-ge v2, v4, :cond_1a

    .line 719
    aget v3, v3, v2

    .line 722
    iget v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    if-lt v2, v4, :cond_7

    if-eqz v15, :cond_6

    if-ne v2, v4, :cond_6

    goto :goto_7

    :cond_6
    const/16 v16, 0x0

    goto :goto_8

    :cond_7
    :goto_7
    move/from16 v16, v9

    .line 725
    :goto_8
    iget v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circleRadius:F

    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getStepCirclePaint(I)Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual {v1, v3, v7, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 728
    iget-boolean v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showStepTextNumber:Z

    if-eqz v4, :cond_8

    add-int/lit8 v4, v2, 0x1

    .line 729
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 731
    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRect:Landroid/graphics/Rect;

    const/high16 v17, 0x40000000    # 2.0f

    iget v5, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circleRadius:F

    sub-float v9, v3, v5

    float-to-int v9, v9

    sub-float v8, v7, v5

    float-to-int v8, v8

    move/from16 v18, v5

    add-float v5, v3, v18

    float-to-int v5, v5

    move/from16 v19, v10

    add-float v10, v7, v18

    float-to-int v10, v10

    invoke-virtual {v6, v9, v8, v5, v10}, Landroid/graphics/Rect;->set(IIII)V

    .line 733
    iget-object v5, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRectF:Landroid/graphics/RectF;

    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v5, v6}, Landroid/graphics/RectF;->set(Landroid/graphics/Rect;)V

    .line 735
    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getStepTextNumberPaint(I)Landroid/graphics/Paint;

    move-result-object v5

    .line 738
    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRectF:Landroid/graphics/RectF;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x0

    invoke-virtual {v5, v4, v9, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;II)F

    move-result v8

    iput v8, v6, Landroid/graphics/RectF;->right:F

    .line 740
    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRectF:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/Paint;->descent()F

    move-result v8

    invoke-virtual {v5}, Landroid/graphics/Paint;->ascent()F

    move-result v10

    sub-float/2addr v8, v10

    iput v8, v6, Landroid/graphics/RectF;->bottom:F

    .line 742
    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRectF:Landroid/graphics/RectF;

    iget v8, v6, Landroid/graphics/RectF;->left:F

    iget-object v10, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v10}, Landroid/graphics/Rect;->width()I

    move-result v10

    int-to-float v10, v10

    iget-object v9, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRectF:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->right:F

    sub-float/2addr v10, v9

    div-float v10, v10, v17

    add-float/2addr v8, v10

    iput v8, v6, Landroid/graphics/RectF;->left:F

    .line 743
    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRectF:Landroid/graphics/RectF;

    iget v8, v6, Landroid/graphics/RectF;->top:F

    iget-object v9, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRect:Landroid/graphics/Rect;

    invoke-virtual {v9}, Landroid/graphics/Rect;->height()I

    move-result v9

    int-to-float v9, v9

    iget-object v10, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRectF:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v9, v10

    div-float v9, v9, v17

    add-float/2addr v8, v9

    iput v8, v6, Landroid/graphics/RectF;->top:F

    .line 745
    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRectF:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    iget-object v8, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepAreaRectF:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    invoke-virtual {v5}, Landroid/graphics/Paint;->ascent()F

    move-result v9

    sub-float/2addr v8, v9

    invoke-virtual {v1, v4, v6, v8, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_9

    :cond_8
    move/from16 v19, v10

    const/high16 v17, 0x40000000    # 2.0f

    .line 749
    :goto_9
    iget-boolean v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showLabels:Z

    if-eqz v4, :cond_9

    iget-object v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelLayouts:[Landroid/text/StaticLayout;

    if-eqz v4, :cond_9

    array-length v5, v4

    if-ge v2, v5, :cond_9

    aget-object v4, v4, v2

    if-eqz v4, :cond_9

    .line 752
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getHeight()I

    move-result v5

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getBottomIndicatorHeight()I

    move-result v6

    sub-int/2addr v5, v6

    int-to-float v5, v5

    iget v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->maxLabelHeight:F

    sub-float/2addr v5, v6

    iget-object v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelPaint:Landroid/text/TextPaint;

    .line 751
    invoke-static {v4, v3, v5, v1, v6}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->drawLayout(Landroid/text/Layout;FFLandroid/graphics/Canvas;Landroid/text/TextPaint;)V

    .line 756
    :cond_9
    iget-boolean v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->useBottomIndicator:Z

    if-eqz v4, :cond_c

    .line 758
    iget v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    if-ne v2, v4, :cond_b

    .line 760
    iget v4, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorWidth:F

    div-float v4, v4, v17

    sub-float v4, v3, v4

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getHeight()I

    move-result v5

    int-to-float v5, v5

    iget v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorHeight:F

    sub-float/2addr v5, v6

    iget v6, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->bottomIndicatorWidth:F

    div-float v6, v6, v17

    add-float/2addr v6, v3

    .line 761
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getHeight()I

    move-result v8

    int-to-float v8, v8

    iget-boolean v9, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->useBottomIndicatorWithStepColors:Z

    if-eqz v9, :cond_a

    .line 762
    invoke-direct {v0, v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getStepIndicatorPaint(I)Landroid/graphics/Paint;

    move-result-object v9

    goto :goto_a

    :cond_a
    iget-object v9, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorPaint:Landroid/graphics/Paint;

    :goto_a
    move/from16 v20, v8

    move v8, v2

    move v2, v4

    move v4, v6

    move-object v6, v9

    move v9, v3

    move v3, v5

    move/from16 v5, v20

    .line 760
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_b

    :cond_b
    move v8, v2

    move v9, v3

    goto :goto_b

    :cond_c
    move v8, v2

    move v9, v3

    .line 767
    iget v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    if-ne v8, v2, :cond_d

    if-eqz v15, :cond_e

    :cond_d
    iget v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->previousStep:I

    if-ne v8, v2, :cond_f

    if-eqz v15, :cond_f

    if-eqz v19, :cond_f

    .line 769
    :cond_e
    iget v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animIndicatorRadius:F

    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getStepIndicatorPaint(I)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v9, v7, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_f
    :goto_b
    if-eqz v16, :cond_15

    .line 775
    iget v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->checkRadius:F

    .line 777
    iget v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->previousStep:I

    if-ne v8, v3, :cond_10

    if-nez v14, :cond_11

    :cond_10
    iget v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    if-ne v8, v3, :cond_12

    if-eqz v15, :cond_12

    .line 778
    :cond_11
    iget v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animCheckRadius:F

    .line 779
    :cond_12
    invoke-direct {v0, v8}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getStepIndicatorPaint(I)Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {v1, v9, v7, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 782
    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->isInEditMode()Z

    move-result v2

    if-nez v2, :cond_15

    iget-boolean v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showDoneIcon:Z

    if-eqz v2, :cond_15

    .line 783
    iget v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->previousStep:I

    if-eq v8, v2, :cond_13

    iget v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    if-ne v8, v2, :cond_14

    :cond_13
    if-nez v13, :cond_15

    iget v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    if-ne v8, v2, :cond_14

    if-eqz v19, :cond_15

    .line 785
    :cond_14
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 786
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->doneIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float v3, v9, v2

    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->doneIcon:Landroid/graphics/drawable/Drawable;

    .line 787
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float v2, v7, v2

    .line 786
    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 788
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->doneIcon:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 789
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 795
    :cond_15
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePathList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v8, v2, :cond_19

    .line 796
    iget v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    if-lt v8, v2, :cond_17

    .line 797
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePathList:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 798
    iget v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    if-ne v8, v2, :cond_19

    if-eqz v15, :cond_19

    if-nez v11, :cond_16

    if-eqz v12, :cond_19

    .line 800
    :cond_16
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePathList:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineDoneAnimatedPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_c

    :cond_17
    add-int/lit8 v2, v2, -0x1

    if-ne v8, v2, :cond_18

    if-eqz v14, :cond_18

    if-eqz v11, :cond_18

    .line 805
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePathList:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 806
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePathList:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineDoneAnimatedPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_c

    .line 808
    :cond_18
    iget-object v2, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->linePathList:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineDonePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_19
    :goto_c
    add-int/lit8 v2, v8, 0x1

    move/from16 v10, v19

    const/4 v9, 0x1

    goto/16 :goto_6

    :cond_1a
    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 905
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 906
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/high16 v1, 0x40000000    # 2.0f

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 908
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getSuggestedMinimumWidth()I

    move-result p1

    .line 910
    :goto_0
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->calculateMaxLabelHeight(I)V

    .line 913
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circleRadius:F

    const v2, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->circlePaint:Landroid/graphics/Paint;

    .line 915
    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    add-float/2addr v0, v2

    .line 916
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getBottomIndicatorHeight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v0, v2

    .line 917
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getMaxLabelHeight()F

    move-result v2

    add-float/2addr v0, v2

    float-to-double v2, v0

    .line 913
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v0, v2

    .line 920
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    .line 921
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    if-ne v2, v1, :cond_1

    move v0, p2

    .line 924
    :cond_1
    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->setMeasuredDimension(II)V

    return-void
.end method

.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 0

    .line 1225
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->setCurrentStep(I)V

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 1235
    check-cast p1, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;

    .line 1236
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 1238
    invoke-static {p1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;->access$200(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    .line 1239
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->requestLayout()V

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 1244
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 1245
    new-instance v1, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;

    invoke-direct {v1, v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 1247
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    invoke-static {v1, v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;->access$202(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$SavedState;I)I

    return-object v1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 570
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->compute()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 564
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->gestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public removeOnStepClickListener(Lcom/tamsiree/rxui/view/indicator/TStepperIndicator$OnStepClickListener;)V
    .locals 1

    .line 1182
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->onStepClickListeners:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public setAnimCheckRadius(F)V
    .locals 0

    .line 1055
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animCheckRadius:F

    .line 1056
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->invalidate()V

    return-void
.end method

.method public setAnimIndicatorRadius(F)V
    .locals 0

    .line 1044
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animIndicatorRadius:F

    .line 1045
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->invalidate()V

    return-void
.end method

.method public setAnimProgress(F)V
    .locals 3

    .line 1032
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animProgress:F

    .line 1033
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineDoneAnimatedPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineLength:F

    const/4 v2, 0x0

    invoke-static {v1, p1, v2}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->createPathEffect(FFF)Landroid/graphics/PathEffect;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 1034
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->invalidate()V

    return-void
.end method

.method public setCurrentStep(I)V
    .locals 11

    if-ltz p1, :cond_4

    .line 955
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    if-gt p1, v0, :cond_4

    .line 959
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    iput v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->previousStep:I

    .line 960
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    .line 963
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animatorSet:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    .line 964
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_0
    const/4 v0, 0x0

    .line 967
    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animatorSet:Landroid/animation/AnimatorSet;

    .line 968
    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineAnimator:Landroid/animation/ObjectAnimator;

    .line 969
    iput-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorAnimator:Landroid/animation/ObjectAnimator;

    .line 973
    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->previousStep:I

    add-int/lit8 v2, v1, 0x1

    const-string v3, "animIndicatorRadius"

    const-string v4, "animCheckRadius"

    const-string v5, "animProgress"

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-ne p1, v2, :cond_1

    .line 975
    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animatorSet:Landroid/animation/AnimatorSet;

    .line 978
    new-array p1, v9, [F

    fill-array-data p1, :array_0

    invoke-static {p0, v5, p1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineAnimator:Landroid/animation/ObjectAnimator;

    .line 981
    iget p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorRadius:F

    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->checkRadius:F

    const v1, 0x3fa66666    # 1.3f

    mul-float/2addr v1, v0

    new-array v2, v6, [F

    aput p1, v2, v7

    aput v1, v2, v10

    aput v0, v2, v9

    invoke-static {p0, v4, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->checkAnimator:Landroid/animation/ObjectAnimator;

    .line 985
    iput v8, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animIndicatorRadius:F

    .line 986
    iget p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorRadius:F

    const v0, 0x3fb33333    # 1.4f

    mul-float/2addr v0, p1

    new-array v1, v6, [F

    aput v8, v1, v7

    aput v0, v1, v10

    aput p1, v1, v9

    invoke-static {p0, v3, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorAnimator:Landroid/animation/ObjectAnimator;

    .line 989
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animatorSet:Landroid/animation/AnimatorSet;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->checkAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {p1, v0}, Landroid/animation/AnimatorSet$Builder;->before(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_0

    :cond_1
    sub-int/2addr v1, v10

    if-ne p1, v1, :cond_2

    .line 992
    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animatorSet:Landroid/animation/AnimatorSet;

    .line 995
    iget p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorRadius:F

    new-array v1, v9, [F

    aput p1, v1, v7

    aput v8, v1, v10

    .line 996
    invoke-static {p0, v3, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorAnimator:Landroid/animation/ObjectAnimator;

    const/high16 p1, 0x3f800000    # 1.0f

    .line 999
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animProgress:F

    .line 1000
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineDoneAnimatedPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 1001
    new-array p1, v9, [F

    fill-array-data p1, :array_1

    invoke-static {p0, v5, p1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineAnimator:Landroid/animation/ObjectAnimator;

    .line 1004
    iget p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->checkRadius:F

    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animCheckRadius:F

    .line 1005
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorRadius:F

    new-array v1, v9, [F

    aput p1, v1, v7

    aput v0, v1, v10

    .line 1006
    invoke-static {p0, v4, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->checkAnimator:Landroid/animation/ObjectAnimator;

    .line 1008
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animatorSet:Landroid/animation/AnimatorSet;

    new-array v1, v6, [Landroid/animation/Animator;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorAnimator:Landroid/animation/ObjectAnimator;

    aput-object v2, v1, v7

    iget-object v2, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineAnimator:Landroid/animation/ObjectAnimator;

    aput-object v2, v1, v10

    aput-object p1, v1, v9

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->playSequentially([Landroid/animation/Animator;)V

    .line 1011
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animatorSet:Landroid/animation/AnimatorSet;

    if-eqz p1, :cond_3

    .line 1013
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineAnimator:Landroid/animation/ObjectAnimator;

    const/16 v0, 0x1f4

    iget v1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animDuration:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-long v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1014
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineAnimator:Landroid/animation/ObjectAnimator;

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1016
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->indicatorAnimator:Landroid/animation/ObjectAnimator;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->getDuration()J

    move-result-wide v0

    const-wide/16 v2, 0x2

    div-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1017
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->checkAnimator:Landroid/animation/ObjectAnimator;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->lineAnimator:Landroid/animation/ObjectAnimator;

    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->getDuration()J

    move-result-wide v0

    div-long/2addr v0, v2

    invoke-virtual {p1, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1019
    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->animatorSet:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    .line 1022
    :cond_3
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->invalidate()V

    return-void

    .line 956
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Invalid step value "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public setDoneIcon(Landroid/graphics/drawable/Drawable;)V
    .locals 2

    .line 1204
    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->doneIcon:Landroid/graphics/drawable/Drawable;

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    .line 1206
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showDoneIcon:Z

    .line 1207
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$dimen;->stpi_done_icon_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    const/4 v1, 0x0

    .line 1208
    invoke-virtual {p1, v1, v1, v0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1210
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->invalidate()V

    return-void
.end method

.method public setLabelColor(I)V
    .locals 1

    .line 1149
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labelPaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setColor(I)V

    .line 1150
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->requestLayout()V

    .line 1151
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->invalidate()V

    return-void
.end method

.method public setLabels([Ljava/lang/CharSequence;)V
    .locals 2

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 1136
    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labels:[Ljava/lang/CharSequence;

    return-void

    .line 1139
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    array-length v1, p1

    if-gt v0, v1, :cond_1

    .line 1144
    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labels:[Ljava/lang/CharSequence;

    const/4 p1, 0x1

    .line 1145
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showLabels(Z)V

    return-void

    .line 1140
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid number of labels for the indicators. Please provide a list of labels with at least as many items as the number of steps required!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setShowDoneIcon(Z)V
    .locals 0

    .line 1214
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showDoneIcon:Z

    .line 1215
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->invalidate()V

    return-void
.end method

.method public setStepCount(I)V
    .locals 1

    const/4 v0, 0x2

    if-lt p1, v0, :cond_0

    .line 937
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    const/4 p1, 0x0

    .line 938
    iput p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    .line 939
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->compute()V

    .line 940
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->invalidate()V

    return-void

    .line 934
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "stepCount must be >= 2"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 1

    .line 1066
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1069
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->setViewPager(Landroidx/viewpager/widget/ViewPager;I)V

    return-void

    .line 1067
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "ViewPager does not have adapter instance."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;I)V
    .locals 1

    .line 1096
    iget-object v0, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->pager:Landroidx/viewpager/widget/ViewPager;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 1100
    invoke-virtual {p1, p0}, Landroidx/viewpager/widget/ViewPager;->removeOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 1102
    :cond_1
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 1106
    iput-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->pager:Landroidx/viewpager/widget/ViewPager;

    .line 1107
    iput p2, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->stepCount:I

    const/4 p2, 0x0

    .line 1108
    iput p2, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->currentStep:I

    .line 1109
    invoke-virtual {p1, p0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 1111
    iget-boolean p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showLabels:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->labels:[Ljava/lang/CharSequence;

    if-nez p1, :cond_2

    .line 1112
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->setLabelsUsingPageTitles()V

    .line 1115
    :cond_2
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->requestLayout()V

    .line 1116
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->invalidate()V

    return-void

    .line 1103
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "ViewPager does not have adapter instance."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setViewPager(Landroidx/viewpager/widget/ViewPager;Z)V
    .locals 1

    .line 1081
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1084
    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/viewpager/widget/PagerAdapter;->getCount()I

    move-result v0

    sub-int/2addr v0, p2

    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->setViewPager(Landroidx/viewpager/widget/ViewPager;I)V

    return-void

    .line 1082
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "ViewPager does not have adapter instance."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public showLabels(Z)V
    .locals 0

    .line 1160
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->showLabels:Z

    .line 1161
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->requestLayout()V

    .line 1162
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/indicator/TStepperIndicator;->invalidate()V

    return-void
.end method
