.class public Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;
.super Landroidx/appcompat/widget/AppCompatImageView;
.source "RxSwipeCaptcha.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$OnCaptchaMatchCallback;
    }
.end annotation


# instance fields
.field private final TAG:Ljava/lang/String;

.field private isDrawMask:Z

.field private isMatchMode:Z

.field private isShowSuccessAnim:Z

.field private mCaptchaHeight:I

.field private mCaptchaPath:Landroid/graphics/Path;

.field private mCaptchaWidth:I

.field private mCaptchaX:I

.field private mCaptchaY:I

.field private mDragerOffset:I

.field private mFailAnim:Landroid/animation/ValueAnimator;

.field protected mHeight:I

.field private mMaskBitmap:Landroid/graphics/Bitmap;

.field private mMaskPaint:Landroid/graphics/Paint;

.field private mMaskShadowBitmap:Landroid/graphics/Bitmap;

.field private mMaskShadowPaint:Landroid/graphics/Paint;

.field private mMatchDeviation:F

.field private mPaint:Landroid/graphics/Paint;

.field private mPorterDuffXfermode:Landroid/graphics/PorterDuffXfermode;

.field private mRandom:Ljava/util/Random;

.field private mSuccessAnim:Landroid/animation/ValueAnimator;

.field private mSuccessAnimOffset:I

.field private mSuccessPaint:Landroid/graphics/Paint;

.field private mSuccessPath:Landroid/graphics/Path;

.field protected mWidth:I

.field private onCaptchaMatchCallback:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$OnCaptchaMatchCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 85
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 89
    invoke-direct {p0, p1, p2, v0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 93
    invoke-direct {p0, p1, p2, p3}, Landroidx/appcompat/widget/AppCompatImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 39
    const-class v0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->TAG:Ljava/lang/String;

    .line 94
    invoke-direct {p0, p1, p2, p3}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->init(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;)Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$OnCaptchaMatchCallback;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->onCaptchaMatchCallback:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$OnCaptchaMatchCallback;

    return-object p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->TAG:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$202(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->isDrawMask:Z

    return p1
.end method

.method static synthetic access$302(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;I)I
    .locals 0

    .line 38
    iput p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessAnimOffset:I

    return p1
.end method

.method static synthetic access$402(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->isShowSuccessAnim:Z

    return p1
.end method

.method static synthetic access$502(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;Z)Z
    .locals 0

    .line 38
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->isMatchMode:Z

    return p1
.end method

.method private craeteMask()V
    .locals 2

    .line 311
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    invoke-direct {p0, v0, v1}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->getMaskBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Path;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskBitmap:Landroid/graphics/Bitmap;

    .line 313
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskShadowBitmap:Landroid/graphics/Bitmap;

    const/4 v0, 0x0

    .line 315
    iput v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mDragerOffset:I

    const/4 v0, 0x1

    .line 317
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->isDrawMask:Z

    return-void
.end method

.method private createCaptchaPath()V
    .locals 7

    .line 241
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mRandom:Ljava/util/Random;

    iget v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    .line 242
    iget v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    div-int/lit8 v1, v0, 0x3

    .line 245
    iget-object v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mRandom:Ljava/util/Random;

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mWidth:I

    sub-int/2addr v3, v0

    sub-int/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    .line 246
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mRandom:Ljava/util/Random;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mHeight:I

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    sub-int/2addr v2, v3

    sub-int/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    .line 247
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createCaptchaPath() called mWidth:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mWidth:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", mHeight:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mHeight:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", mCaptchaX:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", mCaptchaY:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 249
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 250
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 254
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 263
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    add-int/2addr v2, v1

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 265
    new-instance v0, Landroid/graphics/PointF;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    add-int/2addr v2, v1

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    int-to-float v3, v3

    invoke-direct {v0, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v2, Landroid/graphics/PointF;

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    mul-int/lit8 v4, v1, 0x2

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    int-to-float v5, v5

    invoke-direct {v2, v3, v5}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mRandom:Ljava/util/Random;

    .line 267
    invoke-virtual {v5}, Ljava/util/Random;->nextBoolean()Z

    move-result v5

    .line 265
    invoke-direct {p0, v0, v2, v3, v5}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->drawPartCircle(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;Z)V

    .line 270
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 271
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    add-int/2addr v3, v1

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 273
    new-instance v0, Landroid/graphics/PointF;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    add-int/2addr v3, v1

    int-to-float v3, v3

    invoke-direct {v0, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v2, Landroid/graphics/PointF;

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    add-int/2addr v3, v5

    int-to-float v3, v3

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    add-int/2addr v5, v4

    int-to-float v5, v5

    invoke-direct {v2, v3, v5}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mRandom:Ljava/util/Random;

    .line 275
    invoke-virtual {v5}, Ljava/util/Random;->nextBoolean()Z

    move-result v5

    .line 273
    invoke-direct {p0, v0, v2, v3, v5}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->drawPartCircle(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;Z)V

    .line 278
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    add-int/2addr v3, v5

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 279
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    add-int/2addr v2, v3

    sub-int/2addr v2, v1

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    add-int/2addr v3, v5

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 281
    new-instance v0, Landroid/graphics/PointF;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    add-int/2addr v2, v3

    sub-int/2addr v2, v1

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    add-int/2addr v3, v5

    int-to-float v3, v3

    invoke-direct {v0, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v2, Landroid/graphics/PointF;

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    add-int/2addr v3, v5

    sub-int/2addr v3, v4

    int-to-float v3, v3

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    iget v6, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    invoke-direct {v2, v3, v5}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget-object v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mRandom:Ljava/util/Random;

    .line 283
    invoke-virtual {v5}, Ljava/util/Random;->nextBoolean()Z

    move-result v5

    .line 281
    invoke-direct {p0, v0, v2, v3, v5}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->drawPartCircle(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;Z)V

    .line 286
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    add-int/2addr v3, v5

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 287
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    add-int/2addr v3, v5

    sub-int/2addr v3, v1

    int-to-float v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 289
    new-instance v0, Landroid/graphics/PointF;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    add-int/2addr v3, v5

    sub-int/2addr v3, v1

    int-to-float v1, v3

    invoke-direct {v0, v2, v1}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v1, Landroid/graphics/PointF;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    int-to-float v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaY:I

    iget v5, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    add-int/2addr v3, v5

    sub-int/2addr v3, v4

    int-to-float v3, v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mRandom:Ljava/util/Random;

    .line 291
    invoke-virtual {v3}, Ljava/util/Random;->nextBoolean()Z

    move-result v3

    .line 289
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->drawPartCircle(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;Z)V

    .line 294
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    return-void
.end method

.method private createMatchAnim()V
    .locals 12

    const/4 v0, 0x2

    .line 159
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mFailAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x64

    .line 160
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v1

    const/4 v2, 0x4

    .line 161
    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 162
    iget-object v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mFailAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    .line 164
    iget-object v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mFailAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$2;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$2;-><init>(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 170
    iget-object v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mFailAnim:Landroid/animation/ValueAnimator;

    new-instance v2, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$3;

    invoke-direct {v2, p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$3;-><init>(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 180
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/4 v2, 0x1

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-static {v2, v3, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    float-to-int v1, v1

    .line 181
    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mWidth:I

    add-int/2addr v2, v1

    const/4 v3, 0x0

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessAnim:Landroid/animation/ValueAnimator;

    const-wide/16 v3, 0x1f4

    .line 182
    invoke-virtual {v2, v3, v4}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 183
    iget-object v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Landroidx/interpolator/view/animation/FastOutLinearInInterpolator;

    invoke-direct {v3}, Landroidx/interpolator/view/animation/FastOutLinearInInterpolator;-><init>()V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 184
    iget-object v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$4;

    invoke-direct {v3, p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$4;-><init>(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 191
    iget-object v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessAnim:Landroid/animation/ValueAnimator;

    new-instance v3, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$5;

    invoke-direct {v3, p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$5;-><init>(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 204
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iput-object v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessPaint:Landroid/graphics/Paint;

    .line 205
    new-instance v3, Landroid/graphics/LinearGradient;

    div-int/lit8 v11, v1, 0x2

    mul-int/lit8 v4, v11, 0x3

    int-to-float v6, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mHeight:I

    int-to-float v7, v4

    const v4, 0xffffff

    const v5, -0x77000001

    filled-new-array {v4, v5}, [I

    move-result-object v8

    new-array v9, v0, [F

    fill-array-data v9, :array_1

    sget-object v10, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 209
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessPath:Landroid/graphics/Path;

    const/4 v2, 0x0

    .line 210
    invoke-virtual {v0, v2, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 211
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessPath:Landroid/graphics/Path;

    int-to-float v3, v1

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->rLineTo(FF)V

    .line 212
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessPath:Landroid/graphics/Path;

    int-to-float v3, v11

    iget v4, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mHeight:I

    int-to-float v4, v4

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->rLineTo(FF)V

    .line 213
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessPath:Landroid/graphics/Path;

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->rLineTo(FF)V

    .line 214
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f000000    # 0.5f
    .end array-data
.end method

.method private drawPartCircle(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;Z)V
    .locals 21

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    .line 473
    new-instance v2, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v4, v1, Landroid/graphics/PointF;->x:F

    iget v5, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    iget v4, v0, Landroid/graphics/PointF;->y:F

    iget v6, v1, Landroid/graphics/PointF;->y:F

    iget v7, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v6, v7

    div-float/2addr v6, v5

    add-float/2addr v4, v6

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 475
    iget v3, v2, Landroid/graphics/PointF;->x:F

    iget v4, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, v4

    float-to-double v3, v3

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    iget v7, v2, Landroid/graphics/PointF;->y:F

    iget v8, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v7, v8

    float-to-double v7, v7

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    add-double/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3f0d4a4e

    mul-float/2addr v4, v3

    .line 479
    iget v5, v0, Landroid/graphics/PointF;->x:F

    iget v6, v1, Landroid/graphics/PointF;->x:F

    cmpl-float v5, v5, v6

    const/4 v6, 0x1

    const/4 v7, -0x1

    const/4 v8, 0x0

    if-nez v5, :cond_2

    .line 483
    iget v5, v1, Landroid/graphics/PointF;->y:F

    iget v9, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v5, v9

    cmpl-float v5, v5, v8

    if-lez v5, :cond_0

    goto :goto_0

    :cond_0
    move v6, v7

    :goto_0
    if-eqz p4, :cond_1

    .line 493
    iget v5, v0, Landroid/graphics/PointF;->x:F

    int-to-float v6, v6

    mul-float/2addr v4, v6

    add-float v8, v5, v4

    iget v9, v0, Landroid/graphics/PointF;->y:F

    iget v0, v2, Landroid/graphics/PointF;->x:F

    mul-float/2addr v3, v6

    add-float v10, v0, v3

    iget v0, v2, Landroid/graphics/PointF;->y:F

    sub-float v11, v0, v4

    iget v0, v2, Landroid/graphics/PointF;->x:F

    add-float v12, v0, v3

    iget v13, v2, Landroid/graphics/PointF;->y:F

    move-object/from16 v7, p3

    invoke-virtual/range {v7 .. v13}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 496
    iget v0, v2, Landroid/graphics/PointF;->x:F

    add-float v15, v0, v3

    iget v0, v2, Landroid/graphics/PointF;->y:F

    add-float v16, v0, v4

    iget v0, v1, Landroid/graphics/PointF;->x:F

    add-float v17, v0, v4

    iget v0, v1, Landroid/graphics/PointF;->y:F

    iget v2, v1, Landroid/graphics/PointF;->x:F

    iget v1, v1, Landroid/graphics/PointF;->y:F

    move-object/from16 v14, p3

    move/from16 v18, v0

    move/from16 v20, v1

    move/from16 v19, v2

    invoke-virtual/range {v14 .. v20}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    return-void

    .line 501
    :cond_1
    iget v5, v0, Landroid/graphics/PointF;->x:F

    int-to-float v6, v6

    mul-float/2addr v4, v6

    sub-float v15, v5, v4

    iget v0, v0, Landroid/graphics/PointF;->y:F

    iget v5, v2, Landroid/graphics/PointF;->x:F

    mul-float/2addr v3, v6

    sub-float v17, v5, v3

    iget v5, v2, Landroid/graphics/PointF;->y:F

    sub-float v18, v5, v4

    iget v5, v2, Landroid/graphics/PointF;->x:F

    sub-float v19, v5, v3

    iget v5, v2, Landroid/graphics/PointF;->y:F

    move-object/from16 v14, p3

    move/from16 v16, v0

    move/from16 v20, v5

    invoke-virtual/range {v14 .. v20}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 504
    iget v0, v2, Landroid/graphics/PointF;->x:F

    sub-float v15, v0, v3

    iget v0, v2, Landroid/graphics/PointF;->y:F

    add-float v16, v0, v4

    iget v0, v1, Landroid/graphics/PointF;->x:F

    sub-float v17, v0, v4

    iget v0, v1, Landroid/graphics/PointF;->y:F

    iget v2, v1, Landroid/graphics/PointF;->x:F

    iget v1, v1, Landroid/graphics/PointF;->y:F

    move/from16 v18, v0

    move/from16 v20, v1

    move/from16 v19, v2

    invoke-virtual/range {v14 .. v20}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    return-void

    .line 512
    :cond_2
    iget v5, v1, Landroid/graphics/PointF;->x:F

    iget v9, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v5, v9

    cmpl-float v5, v5, v8

    if-lez v5, :cond_3

    goto :goto_1

    :cond_3
    move v6, v7

    :goto_1
    if-eqz p4, :cond_4

    .line 522
    iget v15, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    int-to-float v5, v6

    mul-float/2addr v4, v5

    sub-float v16, v0, v4

    iget v0, v2, Landroid/graphics/PointF;->x:F

    sub-float v17, v0, v4

    iget v0, v2, Landroid/graphics/PointF;->y:F

    mul-float/2addr v3, v5

    sub-float v18, v0, v3

    iget v0, v2, Landroid/graphics/PointF;->x:F

    iget v5, v2, Landroid/graphics/PointF;->y:F

    sub-float v20, v5, v3

    move-object/from16 v14, p3

    move/from16 v19, v0

    invoke-virtual/range {v14 .. v20}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 525
    iget v0, v2, Landroid/graphics/PointF;->x:F

    add-float v15, v0, v4

    iget v0, v2, Landroid/graphics/PointF;->y:F

    sub-float v16, v0, v3

    iget v0, v1, Landroid/graphics/PointF;->x:F

    iget v2, v1, Landroid/graphics/PointF;->y:F

    sub-float v18, v2, v4

    iget v2, v1, Landroid/graphics/PointF;->x:F

    iget v1, v1, Landroid/graphics/PointF;->y:F

    move/from16 v17, v0

    move/from16 v20, v1

    move/from16 v19, v2

    invoke-virtual/range {v14 .. v20}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    return-void

    .line 530
    :cond_4
    iget v15, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    int-to-float v5, v6

    mul-float/2addr v4, v5

    add-float v16, v0, v4

    iget v0, v2, Landroid/graphics/PointF;->x:F

    sub-float v17, v0, v4

    iget v0, v2, Landroid/graphics/PointF;->y:F

    mul-float/2addr v3, v5

    add-float v18, v0, v3

    iget v0, v2, Landroid/graphics/PointF;->x:F

    iget v5, v2, Landroid/graphics/PointF;->y:F

    add-float v20, v5, v3

    move-object/from16 v14, p3

    move/from16 v19, v0

    invoke-virtual/range {v14 .. v20}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 533
    iget v0, v2, Landroid/graphics/PointF;->x:F

    add-float v15, v0, v4

    iget v0, v2, Landroid/graphics/PointF;->y:F

    add-float v16, v0, v3

    iget v0, v1, Landroid/graphics/PointF;->x:F

    iget v2, v1, Landroid/graphics/PointF;->y:F

    add-float v18, v2, v4

    iget v2, v1, Landroid/graphics/PointF;->x:F

    iget v1, v1, Landroid/graphics/PointF;->y:F

    move/from16 v17, v0

    move/from16 v20, v1

    move/from16 v19, v2

    invoke-virtual/range {v14 .. v20}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    return-void
.end method

.method private getMaskBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Path;)Landroid/graphics/Bitmap;
    .locals 5

    .line 323
    iget v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mWidth:I

    iget v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mHeight:I

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 324
    iget-object v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " getMaskBitmap: width:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",  height:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 325
    iget-object v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, " View: width:"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mWidth:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mHeight:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 327
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 331
    new-instance v2, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v3, 0x0

    const/4 v4, 0x3

    invoke-direct {v2, v3, v4}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    .line 333
    iget-object v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p2, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 335
    iget-object p2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskPaint:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mPorterDuffXfermode:Landroid/graphics/PorterDuffXfermode;

    invoke-virtual {p2, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 347
    new-instance p2, Landroid/graphics/BlurMaskFilter;

    const/high16 v2, 0x41200000    # 10.0f

    sget-object v3, Landroid/graphics/BlurMaskFilter$Blur;->SOLID:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {p2, v2, v3}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    .line 349
    iget-object v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 352
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->getImageMatrix()Landroid/graphics/Matrix;

    move-result-object p2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, p2, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 353
    iget-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskPaint:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    return-object v0
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4

    .line 98
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v1, v2, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v0

    float-to-int v0, v0

    .line 99
    iput v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    .line 100
    iput v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    .line 101
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/4 v2, 0x1

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v2, v3, v1}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMatchDeviation:F

    .line 102
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    sget-object v1, Lcom/tamsiree/rxui/R$styleable;->RxSwipeCaptcha:[I

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v1, p3, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 103
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->getIndexCount()I

    move-result p2

    :goto_0
    if-ge v2, p2, :cond_3

    .line 105
    invoke-virtual {p1, v2}, Landroid/content/res/TypedArray;->getIndex(I)I

    move-result p3

    .line 106
    sget v1, Lcom/tamsiree/rxui/R$styleable;->RxSwipeCaptcha_captchaHeight:I

    if-ne p3, v1, :cond_0

    int-to-float v1, v0

    .line 107
    invoke-virtual {p1, p3, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p3

    float-to-int p3, p3

    iput p3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    goto :goto_1

    .line 108
    :cond_0
    sget v1, Lcom/tamsiree/rxui/R$styleable;->RxSwipeCaptcha_captchaWidth:I

    if-ne p3, v1, :cond_1

    int-to-float v1, v0

    .line 109
    invoke-virtual {p1, p3, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p3

    float-to-int p3, p3

    iput p3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    goto :goto_1

    .line 110
    :cond_1
    sget v1, Lcom/tamsiree/rxui/R$styleable;->RxSwipeCaptcha_matchDeviation:I

    if-ne p3, v1, :cond_2

    .line 111
    iget v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMatchDeviation:F

    invoke-virtual {p1, p3, v1}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p3

    iput p3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMatchDeviation:F

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 114
    :cond_3
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 116
    new-instance p1, Ljava/util/Random;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide p2

    invoke-direct {p1, p2, p3}, Ljava/util/Random;-><init>(J)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mRandom:Ljava/util/Random;

    .line 117
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x5

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mPaint:Landroid/graphics/Paint;

    const/high16 p3, 0x77000000

    .line 118
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 121
    iget-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mPaint:Landroid/graphics/Paint;

    new-instance p3, Landroid/graphics/BlurMaskFilter;

    const/high16 v0, 0x41a00000    # 20.0f

    sget-object v1, Landroid/graphics/BlurMaskFilter$Blur;->SOLID:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {p3, v0, v1}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 124
    new-instance p1, Landroid/graphics/PorterDuffXfermode;

    sget-object p3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {p1, p3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mPorterDuffXfermode:Landroid/graphics/PorterDuffXfermode;

    .line 125
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskPaint:Landroid/graphics/Paint;

    .line 128
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskShadowPaint:Landroid/graphics/Paint;

    const/high16 p2, -0x1000000

    .line 129
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 133
    iget-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskShadowPaint:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/BlurMaskFilter;

    const/high16 p3, 0x41200000    # 10.0f

    sget-object v0, Landroid/graphics/BlurMaskFilter$Blur;->SOLID:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {p2, p3, v0}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 135
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    .line 137
    iget p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    iput p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mWidth:I

    .line 138
    iget p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaHeight:I

    iput p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mHeight:I

    return-void
.end method

.method private resetFlags()V
    .locals 1

    const/4 v0, 0x1

    .line 233
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->isMatchMode:Z

    return-void
.end method


# virtual methods
.method public createCaptcha()V
    .locals 1

    .line 221
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 222
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->resetFlags()V

    .line 223
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->createCaptchaPath()V

    .line 224
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->craeteMask()V

    .line 225
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->invalidate()V

    :cond_0
    return-void
.end method

.method public getMaxSwipeValue()I
    .locals 2

    .line 422
    iget v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mWidth:I

    iget v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaWidth:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public getOnCaptchaMatchCallback()Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$OnCaptchaMatchCallback;
    .locals 1

    .line 447
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->onCaptchaMatchCallback:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$OnCaptchaMatchCallback;

    return-object v0
.end method

.method public matchCaptcha()V
    .locals 4

    .line 390
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->onCaptchaMatchCallback:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$OnCaptchaMatchCallback;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->isMatchMode:Z

    if-eqz v0, :cond_1

    .line 392
    iget v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mDragerOffset:I

    iget v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMatchDeviation:F

    cmpg-float v0, v0, v1

    const-string v1, ", mCaptchaX:"

    if-gez v0, :cond_0

    .line 393
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "matchCaptcha() true: mDragerOffset:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mDragerOffset:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    .line 398
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "matchCaptcha() false: mDragerOffset:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mDragerOffset:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mFailAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    :cond_1
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 360
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 365
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->isMatchMode:Z

    if-eqz v0, :cond_2

    .line 367
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaPath:Landroid/graphics/Path;

    if-eqz v0, :cond_0

    .line 368
    iget-object v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 372
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskShadowBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->isDrawMask:Z

    if-eqz v2, :cond_1

    .line 374
    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    neg-int v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mDragerOffset:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskShadowPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 375
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mMaskBitmap:Landroid/graphics/Bitmap;

    iget v2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mCaptchaX:I

    neg-int v2, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mDragerOffset:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 378
    :cond_1
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->isShowSuccessAnim:Z

    if-eqz v0, :cond_2

    .line 379
    iget v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessAnimOffset:I

    int-to-float v0, v0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 380
    iget-object v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mSuccessPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_2
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 143
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/appcompat/widget/AppCompatImageView;->onSizeChanged(IIII)V

    .line 144
    iput p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mWidth:I

    .line 145
    iput p2, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mHeight:I

    .line 147
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->createMatchAnim()V

    .line 149
    new-instance p1, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$1;-><init>(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;)V

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public resetCaptcha()V
    .locals 1

    const/4 v0, 0x0

    .line 410
    iput v0, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mDragerOffset:I

    .line 411
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->invalidate()V

    return-void
.end method

.method public setCurrentSwipeValue(I)V
    .locals 0

    .line 431
    iput p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->mDragerOffset:I

    .line 432
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->invalidate()V

    return-void
.end method

.method public setOnCaptchaMatchCallback(Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$OnCaptchaMatchCallback;)Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;
    .locals 0

    .line 457
    iput-object p1, p0, Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha;->onCaptchaMatchCallback:Lcom/tamsiree/rxui/view/swipecaptcha/RxSwipeCaptcha$OnCaptchaMatchCallback;

    return-object p0
.end method
