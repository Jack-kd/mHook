.class public Lcom/tamsiree/rxui/view/progress/TOrangeJuice;
.super Landroid/view/View;
.source "TOrangeJuice.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;,
        Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;,
        Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;
    }
.end annotation


# static fields
.field private static final AMPLITUDE_DISPARITY:I = 0x5

.field private static final LEAF_FLOAT_TIME:J = 0xbb8L

.field private static final LEAF_ROTATE_TIME:J = 0x7d0L

.field private static final LEFT_MARGIN:I = 0x9

.field private static final MIDDLE_AMPLITUDE:I = 0xd

.field private static final ORANGE_COLOR:I = -0x5800

.field private static final RIGHT_MARGIN:I = 0x19

.field private static final TAG:Ljava/lang/String; = "TOrangeJuice"

.field private static final TOTAL_PROGRESS:I = 0x64

.field private static final WHITE_COLOR:I = -0x21c67


# instance fields
.field private mAddTime:I

.field private mAmplitudeDisparity:I

.field private mArcRadius:I

.field private mArcRectF:Landroid/graphics/RectF;

.field private mArcRightLocation:I

.field private mBitmapPaint:Landroid/graphics/Paint;

.field private mCurrentProgressPosition:I

.field private mLeafBitmap:Landroid/graphics/Bitmap;

.field private mLeafFactory:Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;

.field private mLeafFloatTime:J

.field private mLeafHeight:I

.field private mLeafInfos:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;",
            ">;"
        }
    .end annotation
.end field

.field private mLeafRotateTime:J

.field private mLeafWidth:I

.field private mLeftMargin:I

.field private mMiddleAmplitude:I

.field private mOrangePaint:Landroid/graphics/Paint;

.field private mOrangeRectF:Landroid/graphics/RectF;

.field private mOuterBitmap:Landroid/graphics/Bitmap;

.field private mOuterDestRect:Landroid/graphics/Rect;

.field private mOuterHeight:I

.field private mOuterSrcRect:Landroid/graphics/Rect;

.field private mOuterWidth:I

.field private mProgress:I

.field private mProgressWidth:I

.field private mResources:Landroid/content/res/Resources;

.field private mRightMargin:I

.field private mTotalHeight:I

.field private mTotalWidth:I

.field private mWhitePaint:Landroid/graphics/Paint;

.field private mWhiteRectF:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 87
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p2, 0xd

    .line 48
    iput p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mMiddleAmplitude:I

    const/4 p2, 0x5

    .line 50
    iput p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mAmplitudeDisparity:I

    const-wide/16 v0, 0xbb8

    .line 53
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFloatTime:J

    const-wide/16 v2, 0x7d0

    .line 55
    iput-wide v2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafRotateTime:J

    .line 88
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iput-object p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mResources:Landroid/content/res/Resources;

    const/high16 p2, 0x41100000    # 9.0f

    .line 89
    invoke-static {p1, p2}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result p2

    iput p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeftMargin:I

    const/high16 p2, 0x41c80000    # 25.0f

    .line 90
    invoke-static {p1, p2}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mRightMargin:I

    .line 92
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFloatTime:J

    .line 93
    iput-wide v2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafRotateTime:J

    .line 95
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->initBitmap()V

    .line 96
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->initPaint()V

    .line 97
    new-instance p1, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;-><init>(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;Lcom/tamsiree/rxui/view/progress/TOrangeJuice$1;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFactory:Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;

    .line 98
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$LeafFactory;->generateLeafs()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafInfos:Ljava/util/List;

    return-void
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;)J
    .locals 2

    .line 23
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFloatTime:J

    return-wide v0
.end method

.method static synthetic access$202(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;J)J
    .locals 0

    .line 23
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFloatTime:J

    return-wide p1
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;)I
    .locals 0

    .line 23
    iget p0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mAddTime:I

    return p0
.end method

.method static synthetic access$302(Lcom/tamsiree/rxui/view/progress/TOrangeJuice;I)I
    .locals 0

    .line 23
    iput p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mAddTime:I

    return p1
.end method

.method private drawLeafs(Landroid/graphics/Canvas;)V
    .locals 13

    .line 193
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafRotateTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const-wide/16 v0, 0x7d0

    :cond_0
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafRotateTime:J

    .line 194
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v4, 0x0

    .line 195
    :goto_0
    iget-object v5, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafInfos:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    .line 196
    iget-object v5, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafInfos:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;

    .line 197
    iget-wide v6, v5, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->startTime:J

    cmp-long v6, v0, v6

    if-lez v6, :cond_2

    iget-wide v6, v5, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->startTime:J

    cmp-long v6, v6, v2

    if-eqz v6, :cond_2

    .line 199
    invoke-direct {p0, v5, v0, v1}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->getLeafLocation(Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;J)V

    .line 201
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 203
    new-instance v6, Landroid/graphics/Matrix;

    invoke-direct {v6}, Landroid/graphics/Matrix;-><init>()V

    .line 204
    iget v7, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeftMargin:I

    int-to-float v7, v7

    iget v8, v5, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->x:F

    add-float/2addr v7, v8

    .line 205
    iget v8, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeftMargin:I

    int-to-float v8, v8

    iget v9, v5, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->y:F

    add-float/2addr v8, v9

    .line 207
    invoke-virtual {v6, v7, v8}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 209
    iget-wide v9, v5, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->startTime:J

    sub-long v9, v0, v9

    iget-wide v11, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafRotateTime:J

    rem-long/2addr v9, v11

    long-to-float v9, v9

    long-to-float v10, v11

    div-float/2addr v9, v10

    const/high16 v10, 0x43b40000    # 360.0f

    mul-float/2addr v9, v10

    float-to-int v9, v9

    .line 213
    iget v10, v5, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->rotateDirection:I

    if-nez v10, :cond_1

    goto :goto_1

    :cond_1
    neg-int v9, v9

    :goto_1
    iget v5, v5, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->rotateAngle:I

    add-int/2addr v9, v5

    int-to-float v5, v9

    .line 215
    iget v9, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafWidth:I

    div-int/lit8 v9, v9, 0x2

    int-to-float v9, v9

    add-float/2addr v7, v9

    iget v9, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafHeight:I

    div-int/lit8 v9, v9, 0x2

    int-to-float v9, v9

    add-float/2addr v8, v9

    invoke-virtual {v6, v5, v7, v8}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    .line 217
    iget-object v5, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafBitmap:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 218
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method private drawProgressAndLeafs(Landroid/graphics/Canvas;)V
    .locals 14

    .line 133
    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mProgress:I

    const/16 v1, 0x64

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    .line 134
    iput v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mProgress:I

    .line 137
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mProgressWidth:I

    iget v2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mProgress:I

    mul-int/2addr v0, v2

    div-int/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mCurrentProgressPosition:I

    .line 139
    iget v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRadius:I

    if-ge v0, v1, :cond_1

    .line 145
    iget-object v3, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRectF:Landroid/graphics/RectF;

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mWhitePaint:Landroid/graphics/Paint;

    const/high16 v4, 0x42b40000    # 90.0f

    const/high16 v5, 0x43340000    # 180.0f

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    move-object v8, v2

    .line 148
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mWhiteRectF:Landroid/graphics/RectF;

    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRightLocation:I

    int-to-float v0, v0

    iput v0, p1, Landroid/graphics/RectF;->left:F

    .line 149
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mWhiteRectF:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mWhitePaint:Landroid/graphics/Paint;

    invoke-virtual {v8, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 152
    invoke-direct {p0, v8}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->drawLeafs(Landroid/graphics/Canvas;)V

    .line 156
    iget p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRadius:I

    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mCurrentProgressPosition:I

    sub-int v0, p1, v0

    int-to-float v0, v0

    int-to-float p1, p1

    div-float/2addr v0, p1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->acos(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-int p1, v0

    rsub-int v0, p1, 0xb4

    mul-int/lit8 p1, p1, 0x2

    .line 163
    iget-object v9, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRectF:Landroid/graphics/RectF;

    int-to-float v10, v0

    int-to-float v11, p1

    const/4 v12, 0x0

    iget-object v13, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOrangePaint:Landroid/graphics/Paint;

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    return-void

    :cond_1
    move-object v8, p1

    .line 172
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mWhiteRectF:Landroid/graphics/RectF;

    int-to-float v0, v0

    iput v0, p1, Landroid/graphics/RectF;->left:F

    .line 173
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mWhiteRectF:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mWhitePaint:Landroid/graphics/Paint;

    invoke-virtual {v8, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 175
    invoke-direct {p0, v8}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->drawLeafs(Landroid/graphics/Canvas;)V

    .line 177
    iget-object v9, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRectF:Landroid/graphics/RectF;

    const/4 v12, 0x0

    iget-object v13, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOrangePaint:Landroid/graphics/Paint;

    const/high16 v10, 0x42b40000    # 90.0f

    const/high16 v11, 0x43340000    # 180.0f

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 179
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOrangeRectF:Landroid/graphics/RectF;

    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRightLocation:I

    int-to-float v0, v0

    iput v0, p1, Landroid/graphics/RectF;->left:F

    .line 180
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOrangeRectF:Landroid/graphics/RectF;

    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mCurrentProgressPosition:I

    int-to-float v0, v0

    iput v0, p1, Landroid/graphics/RectF;->right:F

    .line 181
    iget-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOrangeRectF:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOrangePaint:Landroid/graphics/Paint;

    invoke-virtual {v8, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private getLeafLocation(Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;J)V
    .locals 5

    .line 226
    iget-wide v0, p1, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->startTime:J

    sub-long/2addr p2, v0

    .line 227
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFloatTime:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const-wide/16 v0, 0xbb8

    :cond_0
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFloatTime:J

    cmp-long v2, p2, v2

    if-gez v2, :cond_1

    return-void

    :cond_1
    cmp-long v0, p2, v0

    if-lez v0, :cond_2

    .line 231
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    iget-wide v3, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFloatTime:J

    long-to-int v3, v3

    .line 232
    invoke-virtual {v2, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    int-to-long v2, v2

    add-long/2addr v0, v2

    iput-wide v0, p1, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->startTime:J

    :cond_2
    long-to-float p2, p2

    .line 235
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFloatTime:J

    long-to-float p3, v0

    div-float/2addr p2, p3

    .line 236
    iget p3, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mProgressWidth:I

    int-to-float v0, p3

    int-to-float p3, p3

    mul-float/2addr p3, p2

    sub-float/2addr v0, p3

    float-to-int p2, v0

    int-to-float p2, p2

    iput p2, p1, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->x:F

    .line 237
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->getLocationY(Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;)I

    move-result p2

    int-to-float p2, p2

    iput p2, p1, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->y:F

    return-void
.end method

.method private getLocationY(Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;)I
    .locals 8

    .line 243
    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mProgressWidth:I

    int-to-double v0, v0

    const-wide v2, 0x401921fb54442d18L    # 6.283185307179586

    div-double/2addr v2, v0

    double-to-float v0, v2

    .line 244
    iget v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mMiddleAmplitude:I

    int-to-float v1, v1

    .line 245
    sget-object v2, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$1;->$SwitchMap$com$tamsiree$rxui$view$progress$TOrangeJuice$StartType:[I

    iget-object v3, p1, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->type:Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;

    invoke-virtual {v3}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$StartType;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const/4 v3, 0x1

    const/4 v4, 0x3

    const/4 v5, 0x2

    if-eq v2, v3, :cond_2

    if-eq v2, v5, :cond_1

    if-eq v2, v4, :cond_0

    goto :goto_1

    .line 255
    :cond_0
    iget v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mMiddleAmplitude:I

    iget v2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mAmplitudeDisparity:I

    add-int/2addr v1, v2

    goto :goto_0

    .line 251
    :cond_1
    iget v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mMiddleAmplitude:I

    goto :goto_0

    .line 248
    :cond_2
    iget v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mMiddleAmplitude:I

    iget v2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mAmplitudeDisparity:I

    sub-int/2addr v1, v2

    :goto_0
    int-to-float v1, v1

    :goto_1
    float-to-double v1, v1

    .line 261
    iget p1, p1, Lcom/tamsiree/rxui/view/progress/TOrangeJuice$Leaf;->x:F

    mul-float/2addr v0, p1

    float-to-double v6, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double/2addr v1, v6

    double-to-int p1, v1

    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRadius:I

    mul-int/2addr v0, v5

    div-int/2addr v0, v4

    add-int/2addr p1, v0

    return p1
.end method

.method private initBitmap()V
    .locals 2

    .line 270
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mResources:Landroid/content/res/Resources;

    sget v1, Lcom/tamsiree/rxui/R$drawable;->orange_pulp:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafBitmap:Landroid/graphics/Bitmap;

    .line 271
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafWidth:I

    .line 272
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafHeight:I

    .line 274
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mResources:Landroid/content/res/Resources;

    sget v1, Lcom/tamsiree/rxui/R$drawable;->orange_pulp_frame:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOuterBitmap:Landroid/graphics/Bitmap;

    .line 275
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOuterWidth:I

    .line 276
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOuterBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOuterHeight:I

    return-void
.end method

.method private initPaint()V
    .locals 3

    .line 103
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mBitmapPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    .line 104
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 105
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 106
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 108
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mWhitePaint:Landroid/graphics/Paint;

    .line 109
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 110
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mWhitePaint:Landroid/graphics/Paint;

    const v2, -0x21c67

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 112
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOrangePaint:Landroid/graphics/Paint;

    .line 113
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 114
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOrangePaint:Landroid/graphics/Paint;

    const/16 v1, -0x5800

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public getLeafFloatTime()J
    .locals 4

    .line 348
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFloatTime:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const-wide/16 v0, 0xbb8

    :cond_0
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFloatTime:J

    return-wide v0
.end method

.method public getLeafRotateTime()J
    .locals 4

    .line 365
    iget-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafRotateTime:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_0

    const-wide/16 v0, 0x7d0

    :cond_0
    iput-wide v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafRotateTime:J

    return-wide v0
.end method

.method public getMiddleAmplitude()I
    .locals 1

    .line 306
    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mMiddleAmplitude:I

    return v0
.end method

.method public getMplitudeDisparity()I
    .locals 1

    .line 322
    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mAmplitudeDisparity:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    .line 119
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 123
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->drawProgressAndLeafs(Landroid/graphics/Canvas;)V

    .line 126
    iget-object v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOuterBitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOuterSrcRect:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOuterDestRect:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mBitmapPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 128
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->postInvalidate()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 266
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2

    .line 281
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 282
    iput p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mTotalWidth:I

    .line 283
    iput p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mTotalHeight:I

    .line 284
    iget p3, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeftMargin:I

    sub-int/2addr p1, p3

    iget p4, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mRightMargin:I

    sub-int/2addr p1, p4

    iput p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mProgressWidth:I

    mul-int/lit8 p3, p3, 0x2

    sub-int/2addr p2, p3

    .line 285
    div-int/lit8 p2, p2, 0x2

    iput p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRadius:I

    .line 287
    new-instance p1, Landroid/graphics/Rect;

    iget p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOuterWidth:I

    iget p3, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOuterHeight:I

    const/4 p4, 0x0

    invoke-direct {p1, p4, p4, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOuterSrcRect:Landroid/graphics/Rect;

    .line 288
    new-instance p1, Landroid/graphics/Rect;

    iget p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mTotalWidth:I

    iget p3, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mTotalHeight:I

    invoke-direct {p1, p4, p4, p2, p3}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOuterDestRect:Landroid/graphics/Rect;

    .line 290
    new-instance p1, Landroid/graphics/RectF;

    iget p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeftMargin:I

    iget p3, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mCurrentProgressPosition:I

    add-int/2addr p3, p2

    int-to-float p3, p3

    int-to-float p4, p2

    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mTotalWidth:I

    iget v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mRightMargin:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mTotalHeight:I

    sub-int/2addr v1, p2

    int-to-float p2, v1

    invoke-direct {p1, p3, p4, v0, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mWhiteRectF:Landroid/graphics/RectF;

    .line 293
    new-instance p1, Landroid/graphics/RectF;

    iget p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeftMargin:I

    iget p3, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRadius:I

    add-int/2addr p3, p2

    int-to-float p3, p3

    int-to-float p4, p2

    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mCurrentProgressPosition:I

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mTotalHeight:I

    sub-int/2addr v1, p2

    int-to-float p2, v1

    invoke-direct {p1, p3, p4, v0, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mOrangeRectF:Landroid/graphics/RectF;

    .line 297
    new-instance p1, Landroid/graphics/RectF;

    iget p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeftMargin:I

    int-to-float p3, p2

    int-to-float p4, p2

    iget v0, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRadius:I

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr v0, p2

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mTotalHeight:I

    sub-int/2addr v1, p2

    int-to-float p2, v1

    invoke-direct {p1, p3, p4, v0, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRectF:Landroid/graphics/RectF;

    .line 299
    iget p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeftMargin:I

    iget p2, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRadius:I

    add-int/2addr p1, p2

    iput p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mArcRightLocation:I

    return-void
.end method

.method public setLeafFloatTime(J)V
    .locals 0

    .line 358
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafFloatTime:J

    return-void
.end method

.method public setLeafRotateTime(J)V
    .locals 0

    .line 375
    iput-wide p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mLeafRotateTime:J

    return-void
.end method

.method public setMiddleAmplitude(I)V
    .locals 0

    .line 315
    iput p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mMiddleAmplitude:I

    return-void
.end method

.method public setMplitudeDisparity(I)V
    .locals 0

    .line 331
    iput p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mAmplitudeDisparity:I

    return-void
.end method

.method public setProgress(I)V
    .locals 0

    .line 340
    iput p1, p0, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->mProgress:I

    .line 341
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/progress/TOrangeJuice;->postInvalidate()V

    return-void
.end method
