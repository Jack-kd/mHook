.class public Lcom/tamsiree/rxui/view/waveview/RxWaveView;
.super Landroid/view/View;
.source "RxWaveView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;
    }
.end annotation


# static fields
.field private static final DEFAULT_AMPLITUDE_RATIO:F = 0.05f

.field public static final DEFAULT_BEHIND_WAVE_COLOR:I

.field public static final DEFAULT_FRONT_WAVE_COLOR:I

.field private static final DEFAULT_WATER_LEVEL_RATIO:F = 0.5f

.field private static final DEFAULT_WAVE_LENGTH_RATIO:F = 1.0f

.field public static final DEFAULT_WAVE_SHAPE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

.field private static final DEFAULT_WAVE_SHIFT_RATIO:F


# instance fields
.field private mAmplitudeRatio:F

.field private mAnimatorSet:Landroid/animation/AnimatorSet;

.field private mBehindWaveColor:I

.field private mBorderColor:I

.field private mBorderPaint:Landroid/graphics/Paint;

.field private mBorderWidth:I

.field private mDefaultAmplitude:F

.field private mDefaultAngularFrequency:D

.field private mDefaultWaterLevel:F

.field private mDefaultWaveLength:F

.field private mFrontWaveColor:I

.field private mShaderMatrix:Landroid/graphics/Matrix;

.field private mShapeType:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

.field private mShowWave:Z

.field private mViewPaint:Landroid/graphics/Paint;

.field private mWaterLevelRatio:F

.field private mWaveLengthRatio:F

.field private mWaveShader:Landroid/graphics/BitmapShader;

.field private mWaveShiftRatio:F


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 71
    const-string v0, "#2889CFF0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_BEHIND_WAVE_COLOR:I

    .line 72
    const-string v0, "#3C89CFF0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_FRONT_WAVE_COLOR:I

    .line 73
    sget-object v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->CIRCLE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    sput-object v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_WAVE_SHAPE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 114
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v0, 0x3d4ccccd    # 0.05f

    .line 99
    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mAmplitudeRatio:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 100
    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveLengthRatio:F

    const/high16 v0, 0x3f000000    # 0.5f

    .line 101
    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaterLevelRatio:F

    const/4 v0, 0x0

    .line 102
    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShiftRatio:F

    .line 104
    sget v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_BEHIND_WAVE_COLOR:I

    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBehindWaveColor:I

    .line 105
    sget v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_FRONT_WAVE_COLOR:I

    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mFrontWaveColor:I

    .line 106
    sget-object v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_WAVE_SHAPE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShapeType:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    const/16 v0, 0xa

    .line 109
    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderWidth:I

    .line 110
    const-string v0, "#4489CFF0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderColor:I

    const/4 v0, 0x0

    .line 115
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 119
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const v0, 0x3d4ccccd    # 0.05f

    .line 99
    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mAmplitudeRatio:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 100
    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveLengthRatio:F

    const/high16 v0, 0x3f000000    # 0.5f

    .line 101
    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaterLevelRatio:F

    const/4 v0, 0x0

    .line 102
    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShiftRatio:F

    .line 104
    sget v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_BEHIND_WAVE_COLOR:I

    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBehindWaveColor:I

    .line 105
    sget v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_FRONT_WAVE_COLOR:I

    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mFrontWaveColor:I

    .line 106
    sget-object v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_WAVE_SHAPE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    iput-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShapeType:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    const/16 v0, 0xa

    .line 109
    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderWidth:I

    .line 110
    const-string v0, "#4489CFF0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderColor:I

    .line 120
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 124
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const p3, 0x3d4ccccd    # 0.05f

    .line 99
    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mAmplitudeRatio:F

    const/high16 p3, 0x3f800000    # 1.0f

    .line 100
    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveLengthRatio:F

    const/high16 p3, 0x3f000000    # 0.5f

    .line 101
    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaterLevelRatio:F

    const/4 p3, 0x0

    .line 102
    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShiftRatio:F

    .line 104
    sget p3, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_BEHIND_WAVE_COLOR:I

    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBehindWaveColor:I

    .line 105
    sget p3, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_FRONT_WAVE_COLOR:I

    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mFrontWaveColor:I

    .line 106
    sget-object p3, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_WAVE_SHAPE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    iput-object p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShapeType:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    const/16 p3, 0xa

    .line 109
    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderWidth:I

    .line 110
    const-string p3, "#4489CFF0"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderColor:I

    .line 125
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 130
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const p3, 0x3d4ccccd    # 0.05f

    .line 99
    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mAmplitudeRatio:F

    const/high16 p3, 0x3f800000    # 1.0f

    .line 100
    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveLengthRatio:F

    const/high16 p3, 0x3f000000    # 0.5f

    .line 101
    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaterLevelRatio:F

    const/4 p3, 0x0

    .line 102
    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShiftRatio:F

    .line 104
    sget p3, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_BEHIND_WAVE_COLOR:I

    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBehindWaveColor:I

    .line 105
    sget p3, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_FRONT_WAVE_COLOR:I

    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mFrontWaveColor:I

    .line 106
    sget-object p3, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->DEFAULT_WAVE_SHAPE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    iput-object p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShapeType:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    const/16 p3, 0xa

    .line 109
    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderWidth:I

    .line 110
    const-string p3, "#4489CFF0"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    iput p3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderColor:I

    .line 131
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->init(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private createShader()V
    .locals 14

    .line 276
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result v0

    int-to-double v0, v0

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    div-double/2addr v2, v0

    iput-wide v2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mDefaultAngularFrequency:D

    .line 277
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mDefaultAmplitude:F

    .line 278
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mDefaultWaterLevel:F

    .line 279
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mDefaultWaveLength:F

    .line 281
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 282
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 284
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    const/high16 v2, 0x40000000    # 2.0f

    .line 285
    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v2, 0x1

    .line 286
    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 290
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result v3

    add-int/lit8 v7, v3, 0x1

    .line 291
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getHeight()I

    move-result v3

    add-int/lit8 v8, v3, 0x1

    .line 293
    new-array v9, v7, [F

    .line 295
    iget v2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBehindWaveColor:I

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v10, 0x0

    move v11, v10

    :goto_0
    if-ge v11, v7, :cond_0

    int-to-double v2, v11

    .line 297
    iget-wide v4, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mDefaultAngularFrequency:D

    mul-double/2addr v2, v4

    .line 298
    iget v4, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mDefaultWaterLevel:F

    float-to-double v4, v4

    iget v12, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mDefaultAmplitude:F

    float-to-double v12, v12

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double/2addr v12, v2

    add-double/2addr v4, v12

    double-to-float v3, v4

    int-to-float v2, v11

    int-to-float v5, v8

    move v4, v2

    .line 299
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 301
    aput v3, v9, v11

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 304
    :cond_0
    iget v2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mFrontWaveColor:I

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 305
    iget v2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mDefaultWaveLength:F

    const/high16 v3, 0x40800000    # 4.0f

    div-float/2addr v2, v3

    float-to-int v11, v2

    :goto_1
    if-ge v10, v7, :cond_1

    int-to-float v2, v10

    add-int v3, v10, v11

    .line 307
    rem-int/2addr v3, v7

    aget v3, v9, v3

    int-to-float v5, v8

    move v4, v2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 311
    :cond_1
    new-instance v1, Landroid/graphics/BitmapShader;

    sget-object v2, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v3, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v1, v0, v2, v3}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShader:Landroid/graphics/BitmapShader;

    .line 312
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mViewPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method private init(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 210
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getContext()Landroid/content/Context;

    move-result-object p1

    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->RxWaveView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 216
    :try_start_0
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxWaveView_RxWaveColor:I

    const-string v0, "#89CFF0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mFrontWaveColor:I

    const/16 v0, 0x28

    .line 217
    invoke-static {p2, v0}, Lcom/tamsiree/rxkit/RxImageTool;->changeColorAlpha(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBehindWaveColor:I

    .line 218
    iget p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mFrontWaveColor:I

    const/16 v0, 0x44

    invoke-static {p2, v0}, Lcom/tamsiree/rxkit/RxImageTool;->changeColorAlpha(II)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderColor:I

    .line 219
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxWaveView_RxWaveBorder:I

    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderWidth:I

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr v0, v1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p2

    float-to-int p2, p2

    iput p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderWidth:I

    .line 221
    sget p2, Lcom/tamsiree/rxui/R$styleable;->RxWaveView_RxWaveShapeType:I

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    if-eq p2, v0, :cond_0

    goto :goto_0

    .line 224
    :cond_0
    sget-object p2, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->SQUARE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShapeType:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    goto :goto_0

    .line 227
    :cond_1
    sget-object p2, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->CIRCLE:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    iput-object p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShapeType:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 234
    :goto_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 238
    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShaderMatrix:Landroid/graphics/Matrix;

    .line 239
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mViewPaint:Landroid/graphics/Paint;

    .line 240
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 241
    iget p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBehindWaveColor:I

    iget p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mFrontWaveColor:I

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->setWaveColor(II)V

    .line 242
    iget p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderWidth:I

    iget p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderColor:I

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->setBorder(II)V

    .line 244
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->initAnimation()V

    .line 245
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->start()V

    return-void

    :catchall_0
    move-exception p2

    .line 234
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 235
    throw p2
.end method

.method private initAnimation()V
    .locals 6

    .line 428
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x2

    .line 432
    new-array v2, v1, [F

    fill-array-data v2, :array_0

    const-string v3, "waveShiftRatio"

    invoke-static {p0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    const/4 v3, -0x1

    .line 434
    invoke-virtual {v2, v3}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    const-wide/16 v4, 0x3e8

    .line 435
    invoke-virtual {v2, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 436
    new-instance v4, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v4}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v2, v4}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 437
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 441
    new-array v2, v1, [F

    fill-array-data v2, :array_1

    const-string v4, "waterLevelRatio"

    invoke-static {p0, v4, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    const-wide/16 v4, 0x2710

    .line 443
    invoke-virtual {v2, v4, v5}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 444
    new-instance v4, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v4}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v2, v4}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 445
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 449
    new-array v2, v1, [F

    fill-array-data v2, :array_2

    const-string v4, "amplitudeRatio"

    invoke-static {p0, v4, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 451
    invoke-virtual {v2, v3}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 452
    invoke-virtual {v2, v1}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    const-wide/16 v3, 0x1388

    .line 453
    invoke-virtual {v2, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 454
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v2, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 455
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 457
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    .line 458
    invoke-virtual {v1, v0}, Landroid/animation/AnimatorSet;->playTogether(Ljava/util/Collection;)V

    return-void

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

    :array_2
    .array-data 4
        0x38d1b717    # 1.0E-4f
        0x3d4ccccd    # 0.05f
    .end array-data
.end method


# virtual methods
.method public cancel()V
    .locals 1

    .line 462
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    .line 464
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->end()V

    :cond_0
    return-void
.end method

.method public getAmplitudeRatio()F
    .locals 1

    .line 169
    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mAmplitudeRatio:F

    return v0
.end method

.method public getBehindWaveColor()I
    .locals 1

    .line 385
    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBehindWaveColor:I

    return v0
.end method

.method public getBorderColor()I
    .locals 1

    .line 413
    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderColor:I

    return v0
.end method

.method public getBorderWidth()I
    .locals 1

    .line 405
    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderWidth:I

    return v0
.end method

.method public getFrontWaveColor()I
    .locals 1

    .line 393
    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mFrontWaveColor:I

    return v0
.end method

.method public getShapeType()Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;
    .locals 1

    .line 401
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShapeType:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    return-object v0
.end method

.method public getWaterLevelRatio()F
    .locals 1

    .line 152
    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaterLevelRatio:F

    return v0
.end method

.method public getWaveLengthRatio()F
    .locals 1

    .line 186
    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveLengthRatio:F

    return v0
.end method

.method public getWaveShiftRatio()F
    .locals 1

    .line 135
    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShiftRatio:F

    return v0
.end method

.method public isShowWave()Z
    .locals 1

    .line 200
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShowWave:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    .line 318
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShowWave:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShader:Landroid/graphics/BitmapShader;

    if-eqz v0, :cond_6

    .line 320
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mViewPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getShader()Landroid/graphics/Shader;

    move-result-object v0

    if-nez v0, :cond_0

    .line 321
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mViewPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 326
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShaderMatrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveLengthRatio:F

    const/high16 v2, 0x3f800000    # 1.0f

    div-float/2addr v1, v2

    iget v3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mAmplitudeRatio:F

    const v4, 0x3d4ccccd    # 0.05f

    div-float/2addr v3, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mDefaultWaterLevel:F

    const/4 v5, 0x0

    invoke-virtual {v0, v1, v3, v5, v4}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 333
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShaderMatrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShiftRatio:F

    .line 334
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v1, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaterLevelRatio:F

    const/high16 v4, 0x3f000000    # 0.5f

    sub-float v3, v4, v3

    .line 335
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v3, v6

    .line 333
    invoke-virtual {v0, v1, v3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 338
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShader:Landroid/graphics/BitmapShader;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShaderMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 340
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_1

    move v7, v5

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    move v7, v0

    .line 341
    :goto_0
    sget-object v0, Lcom/tamsiree/rxui/view/waveview/RxWaveView$1;->$SwitchMap$com$tamsiree$rxui$view$waveview$RxWaveView$ShapeType:[I

    iget-object v1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShapeType:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    invoke-virtual {v1}, Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/high16 v3, 0x40000000    # 2.0f

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    return-void

    :cond_2
    cmpl-float v0, v7, v5

    if-lez v0, :cond_3

    div-float v9, v7, v3

    .line 355
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v9

    sub-float v11, v0, v4

    .line 356
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v9

    sub-float v12, v0, v4

    iget-object v13, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderPaint:Landroid/graphics/Paint;

    move v10, v9

    move-object v8, p1

    .line 352
    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object v6, v8

    goto :goto_1

    :cond_3
    move-object v6, p1

    .line 359
    :goto_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    sub-float v9, p1, v7

    .line 360
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getHeight()I

    move-result p1

    int-to-float p1, p1

    sub-float v10, p1, v7

    iget-object v11, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mViewPaint:Landroid/graphics/Paint;

    move v8, v7

    .line 359
    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void

    :cond_4
    move-object v6, p1

    cmpl-float p1, v7, v5

    if-lez p1, :cond_5

    .line 344
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v3

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    .line 345
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v7

    div-float/2addr v1, v3

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderPaint:Landroid/graphics/Paint;

    .line 344
    invoke-virtual {v6, p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 347
    :cond_5
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v3

    sub-float/2addr p1, v7

    .line 348
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v3

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    iget-object v2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mViewPaint:Landroid/graphics/Paint;

    invoke-virtual {v6, v0, v1, p1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    .line 366
    :cond_6
    iget-object p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mViewPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 470
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 475
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 267
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 269
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->createShader()V

    return-void
.end method

.method public setAmplitudeRatio(F)V
    .locals 1

    .line 179
    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mAmplitudeRatio:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 180
    iput p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mAmplitudeRatio:F

    .line 181
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setBehindWaveColor(I)V
    .locals 0

    .line 389
    iput p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBehindWaveColor:I

    return-void
.end method

.method public setBorder(II)V
    .locals 2

    .line 371
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderPaint:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 372
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 373
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 374
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 376
    :cond_0
    iput p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderColor:I

    .line 377
    iput p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderWidth:I

    .line 378
    iget-object p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 379
    iget-object p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderWidth:I

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 381
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->invalidate()V

    return-void
.end method

.method public setBorderColor(I)V
    .locals 0

    .line 417
    iput p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderColor:I

    return-void
.end method

.method public setBorderWidth(I)V
    .locals 0

    .line 409
    iput p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBorderWidth:I

    return-void
.end method

.method public setFrontWaveColor(I)V
    .locals 0

    .line 397
    iput p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mFrontWaveColor:I

    return-void
.end method

.method public setShapeType(Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;)V
    .locals 0

    .line 261
    iput-object p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShapeType:Lcom/tamsiree/rxui/view/waveview/RxWaveView$ShapeType;

    .line 262
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->invalidate()V

    return-void
.end method

.method public setShowWave(Z)V
    .locals 0

    .line 204
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mShowWave:Z

    return-void
.end method

.method public setWaterLevelRatio(F)V
    .locals 1

    .line 162
    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaterLevelRatio:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 163
    iput p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaterLevelRatio:F

    .line 164
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setWaveColor(II)V
    .locals 0

    .line 249
    iput p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mBehindWaveColor:I

    .line 250
    iput p2, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mFrontWaveColor:I

    .line 252
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getWidth()I

    move-result p1

    if-lez p1, :cond_0

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->getHeight()I

    move-result p1

    if-lez p1, :cond_0

    const/4 p1, 0x0

    .line 254
    iput-object p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShader:Landroid/graphics/BitmapShader;

    .line 255
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->createShader()V

    .line 256
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->invalidate()V

    :cond_0
    return-void
.end method

.method public setWaveLengthRatio(F)V
    .locals 0

    .line 196
    iput p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveLengthRatio:F

    return-void
.end method

.method public setWaveShiftRatio(F)V
    .locals 1

    .line 145
    iget v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShiftRatio:F

    cmpl-float v0, v0, p1

    if-eqz v0, :cond_0

    .line 146
    iput p1, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mWaveShiftRatio:F

    .line 147
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->invalidate()V

    :cond_0
    return-void
.end method

.method public start()V
    .locals 1

    const/4 v0, 0x1

    .line 421
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->setShowWave(Z)V

    .line 422
    iget-object v0, p0, Lcom/tamsiree/rxui/view/waveview/RxWaveView;->mAnimatorSet:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_0

    .line 423
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    :cond_0
    return-void
.end method
