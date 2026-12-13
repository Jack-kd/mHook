.class Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;
.super Ljava/lang/Object;
.source "RxSeekBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/tamsiree/rxui/view/RxSeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SeekBar"
.end annotation


# instance fields
.field private anim:Landroid/animation/ValueAnimator;

.field private bmp:Landroid/graphics/Bitmap;

.field private bottom:I

.field private currPercent:F

.field private defaultPaint:Landroid/graphics/Paint;

.field private heightSize:I

.field private isLeft:Z

.field private isPrimary:Ljava/lang/Boolean;

.field public isShowingHint:Z

.field private left:I

.field private lineWidth:I

.field private mHintText2Draw:Ljava/lang/String;

.field private material:F

.field private right:I

.field private shadowGradient:Landroid/graphics/RadialGradient;

.field final te:Landroid/animation/TypeEvaluator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/animation/TypeEvaluator<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

.field private top:I

.field private widthSize:I


# direct methods
.method public constructor <init>(Lcom/tamsiree/rxui/view/RxSeekBar;I)V
    .locals 1

    .line 386
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 375
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->material:F

    const/4 p1, 0x1

    .line 383
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isPrimary:Ljava/lang/Boolean;

    .line 578
    new-instance v0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$1;

    invoke-direct {v0, p0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$1;-><init>(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->te:Landroid/animation/TypeEvaluator;

    if-gez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 387
    :goto_0
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isLeft:Z

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I
    .locals 0

    .line 369
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->left:I

    return p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I
    .locals 0

    .line 369
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->widthSize:I

    return p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I
    .locals 0

    .line 369
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->lineWidth:I

    return p0
.end method

.method static synthetic access$2100(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F
    .locals 0

    .line 369
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->material:F

    return p0
.end method

.method static synthetic access$2102(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F
    .locals 0

    .line 369
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->material:F

    return p1
.end method

.method static synthetic access$2200(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)V
    .locals 0

    .line 369
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->slide(F)V

    return-void
.end method

.method static synthetic access$2300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)V
    .locals 0

    .line 369
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->materialRestore()V

    return-void
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F
    .locals 0

    .line 369
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->currPercent:F

    return p0
.end method

.method static synthetic access$302(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F
    .locals 0

    .line 369
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->currPercent:F

    return p1
.end method

.method private drawDefault(Landroid/graphics/Canvas;)V
    .locals 8

    .line 539
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->widthSize:I

    div-int/lit8 v0, v0, 0x2

    .line 540
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1700(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1800(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    .line 541
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->widthSize:I

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 543
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    if-nez v3, :cond_0

    .line 544
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    .line 546
    :cond_0
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 547
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    int-to-float v2, v2

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v3, v2

    const/4 v4, 0x0

    .line 548
    invoke-virtual {p1, v4, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 549
    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->material:F

    const v4, 0x3dcccccd    # 0.1f

    mul-float v5, v3, v4

    const/high16 v6, 0x3f800000    # 1.0f

    add-float/2addr v5, v6

    mul-float/2addr v3, v4

    add-float/2addr v3, v6

    int-to-float v0, v0

    int-to-float v1, v1

    invoke-virtual {p1, v5, v3, v0, v1}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 550
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->shadowGradient:Landroid/graphics/RadialGradient;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 551
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 552
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 553
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 555
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 556
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isPrimary:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const v4, -0x181819

    const/4 v5, -0x1

    if-eqz v3, :cond_2

    .line 558
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1900(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result v3

    if-nez v3, :cond_1

    .line 559
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->te:Landroid/animation/TypeEvaluator;

    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->material:F

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v6, v7, v5, v4}, Landroid/animation/TypeEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 561
    :cond_1
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1900(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 564
    :cond_2
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$2000(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result v3

    if-nez v3, :cond_3

    .line 565
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->te:Landroid/animation/TypeEvaluator;

    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->material:F

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v6, v7, v5, v4}, Landroid/animation/TypeEvaluator;->evaluate(FLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 567
    :cond_3
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$2000(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 570
    :goto_0
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 572
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 573
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    const v4, -0x282829

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 574
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private materialRestore()V
    .locals 3

    .line 614
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 615
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 617
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->material:F

    const/4 v1, 0x2

    new-array v1, v1, [F

    const/4 v2, 0x0

    aput v0, v1, v2

    const/4 v0, 0x0

    const/4 v2, 0x1

    aput v0, v1, v2

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->anim:Landroid/animation/ValueAnimator;

    .line 618
    new-instance v1, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$2;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$2;-><init>(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 625
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$3;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar$3;-><init>(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 632
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method private slide(F)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    :goto_0
    move p1, v0

    goto :goto_1

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-lez v1, :cond_1

    goto :goto_0

    .line 609
    :cond_1
    :goto_1
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->currPercent:F

    return-void
.end method


# virtual methods
.method protected collide(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 597
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 598
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 599
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->lineWidth:I

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->currPercent:F

    mul-float/2addr v1, v2

    float-to-int v1, v1

    .line 600
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->left:I

    add-int/2addr v2, v1

    int-to-float v2, v2

    cmpl-float v2, v0, v2

    if-lez v2, :cond_0

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->right:I

    add-int/2addr v2, v1

    int-to-float v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->top:I

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->bottom:I

    int-to-float v0, v0

    cmpg-float p1, p1, v0

    if-gez p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method protected draw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 446
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->lineWidth:I

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->currPercent:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 447
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    int-to-float v0, v0

    const/4 v1, 0x0

    .line 448
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 451
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getCurrentRange()[F

    move-result-object v0

    .line 453
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$500(Lcom/tamsiree/rxui/view/RxSeekBar;)Z

    move-result v2

    const-string v3, ""

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    .line 454
    iput-boolean v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isShowingHint:Z

    move v0, v4

    goto/16 :goto_2

    .line 456
    :cond_0
    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isLeft:Z

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    .line 457
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->mHintText2Draw:Ljava/lang/String;

    if-nez v2, :cond_1

    .line 458
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget v6, v0, v4

    float-to-int v6, v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 464
    :cond_1
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    aget v0, v0, v4

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$600(Lcom/tamsiree/rxui/view/RxSeekBar;)F

    move-result v6

    invoke-static {v3, v0, v6}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$700(Lcom/tamsiree/rxui/view/RxSeekBar;FF)I

    move-result v0

    if-nez v0, :cond_2

    move v4, v5

    :cond_2
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isPrimary:Ljava/lang/Boolean;

    goto :goto_0

    .line 467
    :cond_3
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->mHintText2Draw:Ljava/lang/String;

    if-nez v2, :cond_4

    .line 468
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget v6, v0, v5

    float-to-int v6, v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 473
    :cond_4
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    aget v0, v0, v5

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$800(Lcom/tamsiree/rxui/view/RxSeekBar;)F

    move-result v6

    invoke-static {v3, v0, v6}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$700(Lcom/tamsiree/rxui/view/RxSeekBar;FF)I

    move-result v0

    if-nez v0, :cond_5

    move v4, v5

    :cond_5
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isPrimary:Ljava/lang/Boolean;

    :goto_0
    move-object v3, v2

    .line 476
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$900(Lcom/tamsiree/rxui/view/RxSeekBar;)F

    move-result v0

    float-to-int v4, v0

    .line 477
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1000(Lcom/tamsiree/rxui/view/RxSeekBar;)F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1100(Lcom/tamsiree/rxui/view/RxSeekBar;)Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1200(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v0, v2

    goto :goto_1

    :cond_6
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    .line 478
    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1000(Lcom/tamsiree/rxui/view/RxSeekBar;)F

    move-result v0

    :goto_1
    float-to-int v0, v0

    int-to-float v2, v0

    const/high16 v5, 0x3fc00000    # 1.5f

    int-to-float v6, v4

    mul-float/2addr v6, v5

    cmpg-float v2, v2, v6

    if-gez v2, :cond_7

    float-to-int v0, v6

    :cond_7
    move v9, v4

    move v4, v0

    move v0, v9

    .line 486
    :goto_2
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->bmp:Landroid/graphics/Bitmap;

    const/high16 v5, 0x40000000    # 2.0f

    const/4 v6, -0x1

    if-eqz v2, :cond_8

    .line 487
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->left:I

    int-to-float v1, v1

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v7}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1300(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result v7

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    sub-int/2addr v7, v8

    int-to-float v7, v7

    const/4 v8, 0x0

    invoke-virtual {p1, v2, v1, v7, v8}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 488
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isShowingHint:Z

    if-eqz v1, :cond_a

    .line 490
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 491
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->left:I

    div-int/lit8 v7, v4, 0x2

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    sub-int/2addr v7, v8

    sub-int/2addr v2, v7

    iput v2, v1, Landroid/graphics/Rect;->left:I

    .line 492
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->bottom:I

    sub-int/2addr v2, v0

    iget-object v7, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v7}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    sub-int/2addr v2, v7

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 493
    iget v2, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v4

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 494
    iget v2, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v0

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    .line 495
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1400(Lcom/tamsiree/rxui/view/RxSeekBar;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-static {p1, v2, v1}, Lcom/tamsiree/rxkit/RxImageTool;->drawNinePath(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V

    .line 496
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1100(Lcom/tamsiree/rxui/view/RxSeekBar;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 498
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->left:I

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1100(Lcom/tamsiree/rxui/view/RxSeekBar;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    div-float/2addr v2, v5

    sub-float/2addr v1, v2

    float-to-int v1, v1

    .line 499
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->bottom:I

    sub-int/2addr v2, v0

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->bmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sub-int/2addr v2, v4

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v2, v0

    int-to-float v0, v1

    int-to-float v1, v2

    .line 500
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1100(Lcom/tamsiree/rxui/view/RxSeekBar;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p1, v3, v0, v1, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 503
    :cond_8
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->left:I

    int-to-float v2, v2

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 504
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isShowingHint:Z

    if-eqz v1, :cond_9

    .line 505
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 506
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->widthSize:I

    div-int/lit8 v2, v2, 0x2

    div-int/lit8 v7, v4, 0x2

    sub-int/2addr v2, v7

    iput v2, v1, Landroid/graphics/Rect;->left:I

    .line 507
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1500(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result v2

    iput v2, v1, Landroid/graphics/Rect;->top:I

    .line 508
    iget v2, v1, Landroid/graphics/Rect;->left:I

    add-int/2addr v2, v4

    iput v2, v1, Landroid/graphics/Rect;->right:I

    .line 509
    iget v2, v1, Landroid/graphics/Rect;->top:I

    add-int/2addr v2, v0

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    .line 510
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1400(Lcom/tamsiree/rxui/view/RxSeekBar;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-static {p1, v2, v1}, Lcom/tamsiree/rxkit/RxImageTool;->drawNinePath(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/Rect;)V

    .line 512
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1100(Lcom/tamsiree/rxui/view/RxSeekBar;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 514
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->widthSize:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1100(Lcom/tamsiree/rxui/view/RxSeekBar;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    div-float/2addr v2, v5

    sub-float/2addr v1, v2

    float-to-int v1, v1

    .line 519
    div-int/lit8 v0, v0, 0x3

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1500(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result v2

    add-int/2addr v0, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1600(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v0, v2

    int-to-float v1, v1

    int-to-float v0, v0

    .line 521
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$1100(Lcom/tamsiree/rxui/view/RxSeekBar;)Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p1, v3, v1, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 523
    :cond_9
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->drawDefault(Landroid/graphics/Canvas;)V

    .line 526
    :cond_a
    :goto_3
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onSizeChanged(IIIIZILandroid/content/Context;)V
    .locals 7

    .line 403
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->heightSize:I

    .line 404
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->widthSize:I

    .line 405
    div-int/lit8 v0, p3, 0x2

    sub-int v0, p1, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->left:I

    .line 406
    div-int/lit8 v0, p3, 0x2

    add-int/2addr p1, v0

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->right:I

    .line 407
    div-int/lit8 p1, p3, 0x2

    sub-int p1, p2, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->top:I

    .line 408
    div-int/lit8 p3, p3, 0x2

    add-int/2addr p2, p3

    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->bottom:I

    if-eqz p5, :cond_0

    .line 411
    iput p4, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->lineWidth:I

    goto :goto_0

    .line 413
    :cond_0
    iput p4, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->lineWidth:I

    :goto_0
    if-lez p6, :cond_2

    .line 417
    invoke-virtual {p7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1, p6}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 420
    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    .line 421
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar;->access$400(Lcom/tamsiree/rxui/view/RxSeekBar;)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float/2addr p1, p2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    int-to-float p2, p2

    div-float/2addr p1, p2

    .line 423
    invoke-virtual {v5, p1, p1}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 424
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->this$0:Lcom/tamsiree/rxui/view/RxSeekBar;

    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxSeekBar;->isInEditMode()Z

    move-result p1

    if-nez p1, :cond_1

    .line 425
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->bmp:Landroid/graphics/Bitmap;

    :cond_1
    return-void

    .line 430
    :cond_2
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->defaultPaint:Landroid/graphics/Paint;

    .line 431
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->widthSize:I

    int-to-float p2, p1

    const/high16 p3, 0x3f000000    # 0.5f

    mul-float/2addr p2, p3

    float-to-int p2, p2

    int-to-float p2, p2

    const p3, 0x3f733333    # 0.95f

    mul-float/2addr p2, p3

    float-to-int p2, p2

    .line 433
    div-int/lit8 p1, p1, 0x2

    .line 434
    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->heightSize:I

    div-int/lit8 p3, p3, 0x2

    .line 435
    new-instance v0, Landroid/graphics/RadialGradient;

    int-to-float v1, p1

    int-to-float v2, p3

    int-to-float v3, p2

    const/4 v5, 0x0

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v4, -0x1000000

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->shadowGradient:Landroid/graphics/RadialGradient;

    return-void
.end method

.method public setProgressHint(Ljava/lang/String;)V
    .locals 0

    .line 636
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->mHintText2Draw:Ljava/lang/String;

    return-void
.end method
