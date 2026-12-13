.class public Lcom/tamsiree/rxui/view/RxRotateBar;
.super Landroid/widget/FrameLayout;
.source "RxRotateBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;
    }
.end annotation


# static fields
.field private static final RATING_ANIMATION_DURATION:J = 0xbb8L

.field private static final ROTATING_ANIMATION_DURATION:J = 0xbb8L

.field private static final STROKE_OFFSET:I = 0xa

.field private static final TEXT_ANIMATION_DURATION:J = 0x3e8L


# instance fields
.field private isShow:Z

.field private isShowCenterTitle:Z

.field private isShowTitle:Z

.field private mAnimatorListener:Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;

.field private mCenterText:Ljava/lang/String;

.field private mCenterTextColor:I

.field private mCenterTextPaint:Landroid/graphics/Paint;

.field private mCenterTextSize:I

.field private mCenterX:I

.field private mCenterY:I

.field private mDefaultColor:I

.field private mOutlineColor:I

.field private mRatedColor:I

.field private mRatingBars:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/tamsiree/rxui/view/RxRotateBarBasic;",
            ">;"
        }
    .end annotation
.end field

.field private mRatingMax:I

.field private mTitleColor:I

.field private mUnratedColor:I

.field private ratingAnimator:Landroid/animation/ValueAnimator;

.field private ratingGap:I

.field private rotateAngle:F

.field private rotateAnimator:Landroid/animation/ValueAnimator;

.field private textAlpha:I

.field private titleAnimator:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 53
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 37
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShowTitle:Z

    const/4 p1, 0x0

    .line 39
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShow:Z

    const/4 v0, -0x1

    .line 42
    iput v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->ratingGap:I

    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->textAlpha:I

    const/16 v0, 0x28

    .line 48
    iput v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextSize:I

    .line 49
    const-string v0, ""

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterText:Ljava/lang/String;

    .line 50
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShowCenterTitle:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 57
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    .line 37
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShowTitle:Z

    const/4 v0, 0x0

    .line 39
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShow:Z

    const/4 v1, -0x1

    .line 42
    iput v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->ratingGap:I

    iput v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->textAlpha:I

    const/16 v1, 0x28

    .line 48
    iput v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextSize:I

    .line 49
    const-string v1, ""

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterText:Ljava/lang/String;

    .line 50
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShowCenterTitle:Z

    .line 60
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/RxRotateBar;->setWillNotDraw(Z)V

    .line 61
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxRotateBar;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 63
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingBars:Ljava/util/ArrayList;

    .line 64
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRotateBar;->initRotatingAnimation()V

    .line 65
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRotateBar;->initRatingAnimation()V

    .line 66
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRotateBar;->initTextAnimation()V

    return-void
.end method

.method static synthetic access$002(Lcom/tamsiree/rxui/view/RxRotateBar;I)I
    .locals 0

    .line 25
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->textAlpha:I

    return p1
.end method

.method static synthetic access$102(Lcom/tamsiree/rxui/view/RxRotateBar;F)F
    .locals 0

    .line 25
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->rotateAngle:F

    return p1
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/RxRotateBar;)Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mAnimatorListener:Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;

    return-object p0
.end method

.method static synthetic access$302(Lcom/tamsiree/rxui/view/RxRotateBar;Z)Z
    .locals 0

    .line 25
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShowCenterTitle:Z

    return p1
.end method

.method static synthetic access$400(Lcom/tamsiree/rxui/view/RxRotateBar;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->titleAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$500(Lcom/tamsiree/rxui/view/RxRotateBar;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->ratingAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$602(Lcom/tamsiree/rxui/view/RxRotateBar;I)I
    .locals 0

    .line 25
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->ratingGap:I

    return p1
.end method

.method private initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 71
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->RxRotateBar:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, v1, v1}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 73
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxRotateBar_ratingCenterTitle:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterText:Ljava/lang/String;

    .line 75
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxRotateBar_centerTitleSize:I

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {v0}, Lcom/tamsiree/rxkit/RxImageTool;->dip2px(F)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextSize:I

    .line 76
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxRotateBar_ratingRatedColor:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatedColor:I

    .line 77
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxRotateBar_ratingUnratedColor:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mUnratedColor:I

    .line 78
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxRotateBar_ratingTitleColor:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mTitleColor:I

    .line 79
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxRotateBar_ratingOutlineColor:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mOutlineColor:I

    .line 80
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxRotateBar_ratingCenterColor:I

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextColor:I

    .line 81
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxRotateBar_ratingDefaultColor:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mDefaultColor:I

    .line 82
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxRotateBar_ratingTitleVisible:I

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShowTitle:Z

    .line 83
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxRotateBar_ratingMax:I

    invoke-virtual {p1, p2, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingMax:I

    .line 84
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private initRatingBar()V
    .locals 8

    .line 274
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingBars:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x168

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    mul-int/lit8 v3, v0, 0xa

    sub-int/2addr v1, v3

    .line 276
    div-int/2addr v1, v0

    :goto_0
    const/16 v3, 0x5a

    if-ne v0, v2, :cond_1

    goto :goto_1

    .line 278
    :cond_1
    div-int/lit8 v4, v1, 0x2

    add-int/2addr v3, v4

    :goto_1
    const/4 v4, 0x0

    :goto_2
    if-ge v4, v0, :cond_9

    add-int/lit8 v5, v1, 0xa

    mul-int/2addr v5, v4

    sub-int/2addr v5, v3

    int-to-float v5, v5

    .line 282
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingBars:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/tamsiree/rxui/view/RxRotateBarBasic;

    if-ne v0, v2, :cond_2

    .line 286
    invoke-virtual {v6, v2}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setIsSingle(Z)V

    .line 288
    :cond_2
    iget v7, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterX:I

    invoke-virtual {v6, v7}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setCenterX(I)V

    .line 289
    iget v7, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterY:I

    invoke-virtual {v6, v7}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setCenterY(I)V

    .line 290
    invoke-virtual {v6, v5}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setStartAngle(F)V

    int-to-float v5, v1

    .line 291
    invoke-virtual {v6, v5}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setSweepAngle(F)V

    .line 294
    iget-boolean v5, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShowTitle:Z

    invoke-virtual {v6, v5}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->isShowTitle(Z)V

    .line 295
    iget v5, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mDefaultColor:I

    if-eqz v5, :cond_3

    .line 296
    invoke-virtual {v6, v5}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setRatingBarColor(I)V

    .line 298
    :cond_3
    iget v5, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mTitleColor:I

    if-eqz v5, :cond_4

    .line 299
    invoke-virtual {v6, v5}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setTitleColor(I)V

    .line 301
    :cond_4
    iget v5, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatedColor:I

    if-eqz v5, :cond_5

    .line 302
    invoke-virtual {v6, v5}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setRatedColor(I)V

    .line 304
    :cond_5
    iget v5, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mUnratedColor:I

    if-eqz v5, :cond_6

    .line 305
    invoke-virtual {v6, v5}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setUnRatedColor(I)V

    .line 307
    :cond_6
    iget v5, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mOutlineColor:I

    if-eqz v5, :cond_7

    .line 308
    invoke-virtual {v6, v5}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setOutlineColor(I)V

    .line 310
    :cond_7
    iget v5, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingMax:I

    if-eqz v5, :cond_8

    .line 311
    invoke-virtual {v6, v5}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->setMaxRate(I)V

    .line 314
    :cond_8
    invoke-virtual {v6}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->init()V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_9
    return-void
.end method

.method private initTextAnimation()V
    .locals 3

    const/4 v0, 0x0

    const/16 v1, 0xff

    .line 88
    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->titleAnimator:Landroid/animation/ValueAnimator;

    .line 89
    new-instance v1, Lcom/tamsiree/rxui/view/RxRotateBar$1;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/RxRotateBar$1;-><init>(Lcom/tamsiree/rxui/view/RxRotateBar;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 96
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->titleAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 97
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->titleAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method


# virtual methods
.method public addRatingBar(Lcom/tamsiree/rxui/view/RxRotateBarBasic;)V
    .locals 1

    .line 240
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingBars:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clear()V
    .locals 2

    const/4 v0, 0x0

    .line 253
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShow:Z

    const/4 v1, -0x1

    .line 254
    iput v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->ratingGap:I

    .line 255
    iput v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->textAlpha:I

    return-void
.end method

.method public getAnimatorListener()Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mAnimatorListener:Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;

    return-object v0
.end method

.method public getCenterText()Ljava/lang/String;
    .locals 1

    .line 354
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterText:Ljava/lang/String;

    return-object v0
.end method

.method public getCenterTextColor()I
    .locals 1

    .line 336
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextColor:I

    return v0
.end method

.method public getCenterTextSize()I
    .locals 1

    .line 345
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextSize:I

    return v0
.end method

.method public initRatingAnimation()V
    .locals 3

    const/4 v0, 0x0

    const/16 v1, 0x9

    .line 143
    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->ratingAnimator:Landroid/animation/ValueAnimator;

    .line 144
    new-instance v1, Lcom/tamsiree/rxui/view/RxRotateBar$4;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/RxRotateBar$4;-><init>(Lcom/tamsiree/rxui/view/RxRotateBar;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 151
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->ratingAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 152
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->ratingAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 153
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->rotateAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/tamsiree/rxui/view/RxRotateBar$5;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/RxRotateBar$5;-><init>(Lcom/tamsiree/rxui/view/RxRotateBar;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public initRotatingAnimation()V
    .locals 3

    const/4 v0, 0x2

    .line 101
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->rotateAnimator:Landroid/animation/ValueAnimator;

    .line 102
    new-instance v1, Lcom/tamsiree/rxui/view/RxRotateBar$2;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/RxRotateBar$2;-><init>(Lcom/tamsiree/rxui/view/RxRotateBar;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 109
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->rotateAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v1, 0xbb8

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 110
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->rotateAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 112
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->rotateAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/tamsiree/rxui/view/RxRotateBar$3;

    invoke-direct {v1, p0}, Lcom/tamsiree/rxui/view/RxRotateBar$3;-><init>(Lcom/tamsiree/rxui/view/RxRotateBar;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x44870000    # 1080.0f
    .end array-data
.end method

.method public isShowTitle(Z)V
    .locals 0

    .line 328
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShowTitle:Z

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    .line 191
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    .line 194
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 195
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 196
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 197
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 199
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShow:Z

    if-eqz v0, :cond_6

    .line 200
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 201
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->rotateAngle:F

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterX:I

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterY:I

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 202
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingBars:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/RxRotateBarBasic;

    .line 203
    invoke-virtual {v1, p1}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->drawOutLine(Landroid/graphics/Canvas;)V

    goto :goto_0

    .line 205
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 207
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 208
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->rotateAngle:F

    neg-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterX:I

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterY:I

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 209
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingBars:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/RxRotateBarBasic;

    .line 210
    invoke-virtual {v1, p1}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->drawUnRate(Landroid/graphics/Canvas;)V

    .line 211
    invoke-virtual {v1, p1}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->drawShadow(Landroid/graphics/Canvas;)V

    goto :goto_1

    .line 213
    :cond_1
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 215
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->ratingGap:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_4

    .line 216
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingBars:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/RxRotateBarBasic;

    const/4 v2, 0x0

    .line 217
    :goto_2
    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->getRate()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 218
    iget v3, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->ratingGap:I

    if-gt v2, v3, :cond_3

    .line 219
    invoke-virtual {v1, p1, v2}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->drawRate(Landroid/graphics/Canvas;I)V

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 225
    :cond_4
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingBars:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tamsiree/rxui/view/RxRotateBarBasic;

    .line 226
    iget v2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->textAlpha:I

    invoke-virtual {v1, p1, v2}, Lcom/tamsiree/rxui/view/RxRotateBarBasic;->drawTitle(Landroid/graphics/Canvas;I)V

    goto :goto_3

    .line 229
    :cond_5
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 230
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v1

    .line 231
    iget v2, v1, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v1, v1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v2, v1

    .line 233
    iget-boolean v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShowCenterTitle:Z

    if-eqz v1, :cond_6

    .line 234
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterText:Ljava/lang/String;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterX:I

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v0, v4

    sub-float/2addr v3, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterY:I

    int-to-float v0, v0

    const/high16 v4, 0x40800000    # 4.0f

    div-float/2addr v2, v4

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_6
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 183
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 184
    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterX:I

    .line 185
    div-int/lit8 p2, p2, 0x2

    iput p2, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterY:I

    .line 186
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRotateBar;->initRatingBar()V

    return-void
.end method

.method public removeAll()V
    .locals 1

    .line 248
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingBars:Ljava/util/ArrayList;

    invoke-virtual {v0, v0}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 249
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRotateBar;->clear()V

    return-void
.end method

.method public removeRatingBar(Lcom/tamsiree/rxui/view/RxRotateBarBasic;)V
    .locals 1

    .line 244
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingBars:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public setAnimatorListener(Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;)V
    .locals 0

    .line 324
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mAnimatorListener:Lcom/tamsiree/rxui/view/RxRotateBar$AnimatorListener;

    return-void
.end method

.method public setCenterText(Ljava/lang/String;)V
    .locals 0

    .line 358
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterText:Ljava/lang/String;

    .line 359
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRotateBar;->invalidate()V

    return-void
.end method

.method public setCenterTextColor(I)V
    .locals 0

    .line 340
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextColor:I

    .line 341
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRotateBar;->invalidate()V

    return-void
.end method

.method public setCenterTextSize(I)V
    .locals 0

    .line 349
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mCenterTextSize:I

    .line 350
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRotateBar;->invalidate()V

    return-void
.end method

.method public setDefaultColor(I)V
    .locals 0

    .line 332
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mDefaultColor:I

    return-void
.end method

.method public show()V
    .locals 1

    const/4 v0, 0x0

    .line 259
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShowCenterTitle:Z

    .line 261
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->titleAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 262
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->ratingAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 264
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->mRatingBars:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 267
    :cond_0
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRotateBar;->initRatingBar()V

    .line 268
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->rotateAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    const/4 v0, 0x1

    .line 269
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRotateBar;->isShow:Z

    return-void
.end method
