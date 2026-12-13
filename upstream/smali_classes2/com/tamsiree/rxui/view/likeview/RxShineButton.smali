.class public Lcom/tamsiree/rxui/view/likeview/RxShineButton;
.super Lcom/tamsiree/rxui/view/likeview/tools/RxPorterShapeImageView;
.source "RxShineButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;,
        Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnCheckedChangeListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RxShineButton"


# instance fields
.field DEFAULT_HEIGHT:I

.field DEFAULT_WIDTH:I

.field activity:Landroid/app/Activity;

.field private bottomHeight:I

.field private btnColor:I

.field private btnFillColor:I

.field private isChecked:Z

.field listener:Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnCheckedChangeListener;

.field mRxShineView:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

.field metrics:Landroid/util/DisplayMetrics;

.field onButtonClickListener:Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;

.field shakeAnimator:Landroid/animation/ValueAnimator;

.field shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 44
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterShapeImageView;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x32

    .line 29
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->DEFAULT_WIDTH:I

    .line 30
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->DEFAULT_HEIGHT:I

    .line 31
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->metrics:Landroid/util/DisplayMetrics;

    .line 35
    new-instance v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->isChecked:Z

    .line 45
    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 46
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->init(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterShapeImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 v0, 0x32

    .line 29
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->DEFAULT_WIDTH:I

    .line 30
    iput v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->DEFAULT_HEIGHT:I

    .line 31
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->metrics:Landroid/util/DisplayMetrics;

    .line 35
    new-instance v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    invoke-direct {v0}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->isChecked:Z

    .line 53
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->initButton(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 57
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterShapeImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0x32

    .line 29
    iput p3, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->DEFAULT_WIDTH:I

    .line 30
    iput p3, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->DEFAULT_HEIGHT:I

    .line 31
    new-instance p3, Landroid/util/DisplayMetrics;

    invoke-direct {p3}, Landroid/util/DisplayMetrics;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->metrics:Landroid/util/DisplayMetrics;

    .line 35
    new-instance p3, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    invoke-direct {p3}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    const/4 p3, 0x0

    .line 38
    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->isChecked:Z

    .line 58
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->initButton(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)I
    .locals 0

    .line 27
    iget p0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->btnFillColor:I

    return p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->isChecked:Z

    return p0
.end method

.method static synthetic access$102(Lcom/tamsiree/rxui/view/likeview/RxShineButton;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->isChecked:Z

    return p1
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)I
    .locals 0

    .line 27
    iget p0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->btnColor:I

    return p0
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/likeview/RxShineButton;Z)V
    .locals 0

    .line 27
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->onListenerUpdate(Z)V

    return-void
.end method

.method private calPixels()V
    .locals 3

    .line 290
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->metrics:Landroid/util/DisplayMetrics;

    if-eqz v1, :cond_0

    .line 291
    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->metrics:Landroid/util/DisplayMetrics;

    invoke-virtual {v0, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    const/4 v0, 0x2

    .line 292
    new-array v0, v0, [I

    .line 293
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->getLocationInWindow([I)V

    .line 294
    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->metrics:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    const/4 v2, 0x1

    aget v0, v0, v2

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->bottomHeight:I

    :cond_0
    return-void
.end method

.method private doShareAnim()V
    .locals 3

    const/4 v0, 0x4

    .line 248
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shakeAnimator:Landroid/animation/ValueAnimator;

    .line 249
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 250
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shakeAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 251
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shakeAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setStartDelay(J)V

    .line 252
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->invalidate()V

    .line 253
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shakeAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/tamsiree/rxui/view/likeview/RxShineButton$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton$1;-><init>(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 260
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shakeAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/tamsiree/rxui/view/likeview/RxShineButton$2;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton$2;-><init>(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 281
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shakeAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    nop

    :array_0
    .array-data 4
        0x3ecccccd    # 0.4f
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private initButton(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 63
    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_0

    .line 64
    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->init(Landroid/app/Activity;)V

    .line 66
    :cond_0
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 67
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_btn_color:I

    const v0, -0x777778

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->btnColor:I

    .line 68
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_btn_fill_color:I

    const/high16 v0, -0x1000000

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->btnFillColor:I

    .line 69
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_allow_random_color:I

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->allowRandomColor:Z

    .line 70
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_shine_animation_duration:I

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iget-wide v2, v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->animDuration:J

    long-to-int v2, v2

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    int-to-long v2, v0

    iput-wide v2, p2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->animDuration:J

    .line 71
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_big_shine_color:I

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iget v2, v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->bigShineColor:I

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->bigShineColor:I

    .line 72
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_click_animation_duration:I

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iget-wide v2, v2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->clickAnimDuration:J

    long-to-int v2, v2

    invoke-virtual {p1, v0, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    int-to-long v2, v0

    iput-wide v2, p2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->clickAnimDuration:J

    .line 73
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_enable_flashing:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->enableFlashing:Z

    .line 74
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_shine_count:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineCount:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v0

    iput v0, p2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineCount:I

    .line 75
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_shine_distance_multiple:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineDistanceMultiple:F

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineDistanceMultiple:F

    .line 76
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_shine_turn_angle:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineTurnAngle:F

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineTurnAngle:F

    .line 77
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_small_shine_color:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->smallShineColor:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->smallShineColor:I

    .line 78
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_small_shine_offset_angle:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->smallShineOffsetAngle:F

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->smallShineOffsetAngle:F

    .line 79
    iget-object p2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxShineButton_shine_size:I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iget v1, v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineSize:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p2, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineSize:I

    .line 80
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 81
    iget p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->btnColor:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setSrcColor(I)V

    return-void
.end method

.method private onListenerUpdate(Z)V
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->listener:Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnCheckedChangeListener;

    if-eqz v0, :cond_0

    .line 129
    invoke-interface {v0, p0, p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnCheckedChangeListener;->onCheckedChanged(Landroid/view/View;Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public enableFlashing(Z)V
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iput-boolean p1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->enableFlashing:Z

    return-void
.end method

.method public getBottomHeight()I
    .locals 1

    .line 85
    iget v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->bottomHeight:I

    return v0
.end method

.method public getColor()I
    .locals 1

    .line 89
    iget v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->btnFillColor:I

    return v0
.end method

.method public init(Landroid/app/Activity;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->activity:Landroid/app/Activity;

    .line 202
    new-instance p1, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;-><init>(Lcom/tamsiree/rxui/view/likeview/RxShineButton;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->onButtonClickListener:Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;

    .line 203
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public isChecked()Z
    .locals 1

    .line 93
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->isChecked:Z

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 0

    .line 215
    invoke-super {p0}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterShapeImageView;->onAttachedToWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 209
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterShapeImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 210
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->calPixels()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 286
    invoke-super {p0, p1, p2}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterShapeImageView;->onMeasure(II)V

    return-void
.end method

.method public removeView(Landroid/view/View;)V
    .locals 2

    .line 231
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    const v1, 0x1020002

    .line 232
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 233
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void

    .line 235
    :cond_0
    const-string p1, "RxShineButton"

    const-string v0, "Please init."

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setAllowRandomColor(Z)V
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iput-boolean p1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->allowRandomColor:Z

    return-void
.end method

.method public setAnimDuration(I)V
    .locals 3

    .line 146
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    int-to-long v1, p1

    iput-wide v1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->animDuration:J

    return-void
.end method

.method public setBigShineColor(I)V
    .locals 1

    .line 150
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iput p1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->bigShineColor:I

    return-void
.end method

.method public setBtnColor(I)V
    .locals 0

    .line 101
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->btnColor:I

    .line 102
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setSrcColor(I)V

    return-void
.end method

.method public setBtnFillColor(I)V
    .locals 0

    .line 106
    iput p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->btnFillColor:I

    return-void
.end method

.method public setCancel()V
    .locals 1

    .line 134
    iget v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->btnColor:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setSrcColor(I)V

    .line 135
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shakeAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 136
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    .line 137
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shakeAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    :cond_0
    return-void
.end method

.method public setChecked(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 97
    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setChecked(ZZ)V

    return-void
.end method

.method public setChecked(ZZ)V
    .locals 1

    .line 110
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->isChecked:Z

    if-eqz p1, :cond_0

    .line 112
    iget v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->btnFillColor:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setSrcColor(I)V

    const/4 v0, 0x1

    .line 113
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->isChecked:Z

    if-eqz p2, :cond_1

    .line 115
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->showAnim()V

    goto :goto_0

    .line 118
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->btnColor:I

    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setSrcColor(I)V

    const/4 v0, 0x0

    .line 119
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->isChecked:Z

    if-eqz p2, :cond_1

    .line 121
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setCancel()V

    .line 124
    :cond_1
    :goto_0
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->onListenerUpdate(Z)V

    return-void
.end method

.method public setClickAnimDuration(I)V
    .locals 3

    .line 154
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    int-to-long v1, p1

    iput-wide v1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->clickAnimDuration:J

    return-void
.end method

.method public setOnCheckStateChangeListener(Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnCheckedChangeListener;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->listener:Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnCheckedChangeListener;

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 1

    .line 187
    instance-of v0, p1, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;

    if-eqz v0, :cond_0

    .line 188
    invoke-super {p0, p1}, Lcom/tamsiree/rxui/view/likeview/tools/RxPorterShapeImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    .line 190
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->onButtonClickListener:Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;

    if-eqz v0, :cond_1

    .line 191
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton$OnButtonClickListener;->setListener(Landroid/view/View$OnClickListener;)V

    :cond_1
    return-void
.end method

.method public setShapeResource(I)V
    .locals 2

    .line 241
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->setShape(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public setShineCount(I)V
    .locals 1

    .line 162
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iput p1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineCount:I

    return-void
.end method

.method public setShineDistanceMultiple(F)V
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iput p1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineDistanceMultiple:F

    return-void
.end method

.method public setShineSize(I)V
    .locals 1

    .line 182
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iput p1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineSize:I

    return-void
.end method

.method public setShineTurnAngle(F)V
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iput p1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->shineTurnAngle:F

    return-void
.end method

.method public setSmallShineColor(I)V
    .locals 1

    .line 174
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iput p1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->smallShineColor:I

    return-void
.end method

.method public setSmallShineOffAngle(F)V
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    iput p1, v0, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;->smallShineOffsetAngle:F

    return-void
.end method

.method public showAnim()V
    .locals 4

    .line 220
    iget-object v0, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->activity:Landroid/app/Activity;

    if-eqz v0, :cond_0

    const v1, 0x1020002

    .line 221
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 222
    new-instance v1, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->activity:Landroid/app/Activity;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->shineParams:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;

    invoke-direct {v1, v2, p0, v3}, Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;-><init>(Landroid/content/Context;Lcom/tamsiree/rxui/view/likeview/RxShineButton;Lcom/tamsiree/rxui/view/likeview/tools/RxShineView$ShineParams;)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->mRxShineView:Lcom/tamsiree/rxui/view/likeview/tools/RxShineView;

    .line 223
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/likeview/RxShineButton;->doShareAnim()V

    return-void

    .line 226
    :cond_0
    const-string v0, "RxShineButton"

    const-string v1, "Please init."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
