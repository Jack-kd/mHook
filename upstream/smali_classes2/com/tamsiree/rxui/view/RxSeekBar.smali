.class public Lcom/tamsiree/rxui/view/RxSeekBar;
.super Landroid/view/View;
.source "RxSeekBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;,
        Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;,
        Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;
    }
.end annotation


# static fields
.field private static final DEFAULT_RADIUS:F = 0.5f


# instance fields
.field private callback:Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;

.field private cellsCount:I

.field private cellsPercent:F

.field private colorLineEdge:I

.field private colorLineSelected:I

.field private colorPrimary:I

.field private colorSecondary:I

.field private currTouch:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

.field private defaultPaddingLeftAndRight:I

.field private defaultPaddingTop:I

.field private heightNeeded:I

.field private isEnable:Z

.field private leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

.field private line:Landroid/graphics/RectF;

.field private lineBottom:I

.field private lineCorners:I

.field private lineLeft:I

.field private lineRight:I

.field private lineTop:I

.field private lineWidth:I

.field private mCellMode:I

.field private mCursorPaint:Landroid/graphics/Paint;

.field private mCursorTextHeight:I

.field private mHideProgressHint:Z

.field private mHintBGHeight:F

.field private mHintBGPadding:I

.field private mHintBGWith:F

.field private mIsHintHolder:Z

.field private mMainPaint:Landroid/graphics/Paint;

.field private mMax:F

.field private mMin:F

.field private mPartLength:I

.field private mProgressHintBG:Landroid/graphics/Bitmap;

.field private mProgressHintBGId:I

.field private mProgressPaint:Landroid/graphics/Paint;

.field private mSeekBarHeight:I

.field private mSeekBarMode:I

.field private mTextArray:[Ljava/lang/CharSequence;

.field private mTextSize:I

.field private mThumbResId:I

.field private mThumbSize:I

.field private maxValue:F

.field private minValue:F

.field private offsetValue:F

.field private reserveCount:I

.field private reservePercent:F

.field private reserveValue:F

.field private rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

.field private textPadding:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 157
    invoke-direct {p0, p1, v0}, Lcom/tamsiree/rxui/view/RxSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 161
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    .line 67
    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    .line 126
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->isEnable:Z

    .line 135
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMainPaint:Landroid/graphics/Paint;

    .line 136
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    .line 138
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->line:Landroid/graphics/RectF;

    .line 162
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeekBar;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 166
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x1

    .line 67
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    .line 126
    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->isEnable:Z

    .line 135
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMainPaint:Landroid/graphics/Paint;

    .line 136
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    .line 138
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->line:Landroid/graphics/RectF;

    .line 167
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeekBar;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 172
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p3, 0x1

    .line 67
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    .line 126
    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->isEnable:Z

    .line 135
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMainPaint:Landroid/graphics/Paint;

    .line 136
    new-instance p3, Landroid/graphics/Paint;

    invoke-direct {p3}, Landroid/graphics/Paint;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    .line 138
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->line:Landroid/graphics/RectF;

    .line 173
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeekBar;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/tamsiree/rxui/view/RxSeekBar;)F
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mHintBGWith:F

    return p0
.end method

.method static synthetic access$1100(Lcom/tamsiree/rxui/view/RxSeekBar;)Landroid/graphics/Paint;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/tamsiree/rxui/view/RxSeekBar;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->defaultPaddingLeftAndRight:I

    return p0
.end method

.method static synthetic access$1300(Lcom/tamsiree/rxui/view/RxSeekBar;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineTop:I

    return p0
.end method

.method static synthetic access$1400(Lcom/tamsiree/rxui/view/RxSeekBar;)Landroid/graphics/Bitmap;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mProgressHintBG:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/tamsiree/rxui/view/RxSeekBar;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->defaultPaddingTop:I

    return p0
.end method

.method static synthetic access$1600(Lcom/tamsiree/rxui/view/RxSeekBar;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorTextHeight:I

    return p0
.end method

.method static synthetic access$1700(Lcom/tamsiree/rxui/view/RxSeekBar;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineBottom:I

    return p0
.end method

.method static synthetic access$1800(Lcom/tamsiree/rxui/view/RxSeekBar;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarHeight:I

    return p0
.end method

.method static synthetic access$1900(Lcom/tamsiree/rxui/view/RxSeekBar;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorPrimary:I

    return p0
.end method

.method static synthetic access$2000(Lcom/tamsiree/rxui/view/RxSeekBar;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorSecondary:I

    return p0
.end method

.method static synthetic access$400(Lcom/tamsiree/rxui/view/RxSeekBar;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mThumbSize:I

    return p0
.end method

.method static synthetic access$500(Lcom/tamsiree/rxui/view/RxSeekBar;)Z
    .locals 0

    .line 38
    iget-boolean p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mHideProgressHint:Z

    return p0
.end method

.method static synthetic access$600(Lcom/tamsiree/rxui/view/RxSeekBar;)F
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMin:F

    return p0
.end method

.method static synthetic access$700(Lcom/tamsiree/rxui/view/RxSeekBar;FF)I
    .locals 0

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxSeekBar;->compareFloat(FF)I

    move-result p0

    return p0
.end method

.method static synthetic access$800(Lcom/tamsiree/rxui/view/RxSeekBar;)F
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMax:F

    return p0
.end method

.method static synthetic access$900(Lcom/tamsiree/rxui/view/RxSeekBar;)F
    .locals 0

    .line 38
    iget p0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mHintBGHeight:F

    return p0
.end method

.method private compareFloat(FF)I
    .locals 1

    const/high16 v0, 0x447a0000    # 1000.0f

    mul-float/2addr p1, v0

    .line 1041
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-float/2addr p2, v0

    .line 1042
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    if-le p1, p2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    if-ge p1, p2, :cond_1

    const/4 p1, -0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private initBitmap()V
    .locals 2

    .line 359
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mProgressHintBGId:I

    if-eqz v0, :cond_0

    .line 360
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mProgressHintBGId:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mProgressHintBG:Landroid/graphics/Bitmap;

    return-void

    .line 362
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/tamsiree/rxui/R$drawable;->progress_hint_bg:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mProgressHintBG:Landroid/graphics/Bitmap;

    return-void
.end method

.method private initPaint()V
    .locals 4

    .line 336
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMainPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 337
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMainPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorLineEdge:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 339
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 340
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorLineEdge:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 341
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mTextSize:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 343
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mProgressPaint:Landroid/graphics/Paint;

    .line 344
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 348
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    .line 349
    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v1, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    add-double/2addr v0, v2

    double-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorTextHeight:I

    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 6

    .line 178
    sget-object v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 179
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_cells:I

    const/4 v1, 0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    .line 180
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_reserve:I

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveValue:F

    .line 181
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_minProgress:I

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMin:F

    .line 182
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_maxProgress:I

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMax:F

    .line 183
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_seekBarResId:I

    sget v3, Lcom/tamsiree/rxui/R$drawable;->seekbar_thumb:I

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mThumbResId:I

    .line 184
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_progressHintResId:I

    const/4 v3, 0x0

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mProgressHintBGId:I

    .line 185
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_lineColorSelected:I

    const v4, -0xb4269e    # -2.70962E38f

    invoke-virtual {p2, v0, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorLineSelected:I

    .line 186
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_lineColorEdge:I

    const v4, -0x282829

    invoke-virtual {p2, v0, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorLineEdge:I

    .line 187
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_thumbPrimaryColor:I

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorPrimary:I

    .line 188
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_thumbSecondaryColor:I

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorSecondary:I

    .line 189
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_markTextArray:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getTextArray(I)[Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mTextArray:[Ljava/lang/CharSequence;

    .line 190
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_hideProgressHint:I

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mHideProgressHint:Z

    .line 191
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_isHintHolder:I

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v0

    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mIsHintHolder:Z

    .line 192
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_textPadding:I

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {p1, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p2, v0, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->textPadding:I

    .line 193
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_textSize2:I

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p1, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {p2, v0, v4}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mTextSize:I

    .line 194
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_hintBGHeight:I

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mHintBGHeight:F

    .line 195
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_hintBGWith:I

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mHintBGWith:F

    .line 196
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_seekBarHeight:I

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {p1, v4}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p2, v0, v5}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarHeight:I

    .line 197
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_hintBGPadding:I

    invoke-virtual {p2, v0, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mHintBGPadding:I

    .line 198
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_thumbSize:I

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {p1, v5}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p2, v0, v5}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mThumbSize:I

    .line 199
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_cellMode:I

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCellMode:I

    .line 200
    sget v0, Lcom/tamsiree/rxui/R$styleable;->RxSeekBar_seekBarMode:I

    const/4 v3, 0x2

    invoke-virtual {p2, v0, v3}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v0

    iput v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    const/4 v5, -0x1

    if-ne v0, v3, :cond_0

    .line 203
    new-instance v0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-direct {v0, p0, v5}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;-><init>(Lcom/tamsiree/rxui/view/RxSeekBar;I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    .line 204
    new-instance v0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-direct {v0, p0, v1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;-><init>(Lcom/tamsiree/rxui/view/RxSeekBar;I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    goto :goto_0

    .line 206
    :cond_0
    new-instance v0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-direct {v0, p0, v5}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;-><init>(Lcom/tamsiree/rxui/view/RxSeekBar;I)V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    .line 210
    :goto_0
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mHintBGWith:F

    cmpl-float v1, v0, v2

    const/high16 v5, 0x41c80000    # 25.0f

    if-nez v1, :cond_1

    .line 211
    invoke-static {p1, v5}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->defaultPaddingLeftAndRight:I

    goto :goto_1

    :cond_1
    div-float/2addr v0, v4

    const/high16 v1, 0x40a00000    # 5.0f

    .line 213
    invoke-static {p1, v1}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v0, v1

    float-to-int v0, v0

    invoke-static {p1, v5}, Lcom/tamsiree/rxkit/RxImageTool;->dp2px(Landroid/content/Context;F)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->defaultPaddingLeftAndRight:I

    .line 217
    :goto_1
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMin:F

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMax:F

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveValue:F

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    invoke-virtual {p0, p1, v0, v1, v4}, Lcom/tamsiree/rxui/view/RxSeekBar;->setRules(FFFI)V

    .line 218
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->initPaint()V

    .line 219
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->initBitmap()V

    .line 220
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 222
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarHeight:I

    div-int/2addr p1, v3

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->defaultPaddingTop:I

    .line 224
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mHintBGHeight:F

    cmpl-float p2, p1, v2

    if-nez p2, :cond_2

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    const-string p2, "\u56fd"

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    const/high16 p2, 0x40400000    # 3.0f

    mul-float/2addr p1, p2

    :cond_2
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mHintBGHeight:F

    return-void
.end method


# virtual methods
.method public getCurrentRange()[F
    .locals 7

    .line 762
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->maxValue:F

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    sub-float/2addr v0, v1

    .line 763
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x2

    if-ne v2, v5, :cond_0

    .line 764
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->offsetValue:F

    neg-float v2, v2

    add-float/2addr v2, v1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v1

    mul-float/2addr v1, v0

    add-float/2addr v2, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->offsetValue:F

    neg-float v1, v1

    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    add-float/2addr v1, v6

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    .line 765
    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v6

    mul-float/2addr v0, v6

    add-float/2addr v1, v0

    new-array v0, v5, [F

    aput v2, v0, v4

    aput v1, v0, v3

    return-object v0

    .line 767
    :cond_0
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->offsetValue:F

    neg-float v2, v2

    add-float/2addr v2, v1

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v1

    mul-float/2addr v1, v0

    add-float/2addr v2, v1

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->offsetValue:F

    neg-float v1, v1

    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    add-float/2addr v1, v6

    const/high16 v6, 0x3f800000    # 1.0f

    mul-float/2addr v0, v6

    add-float/2addr v1, v0

    new-array v0, v5, [F

    aput v2, v0, v4

    aput v1, v0, v3

    return-object v0
.end method

.method public getMax()F
    .locals 1

    .line 754
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMax:F

    return v0
.end method

.method public getMin()F
    .locals 1

    .line 758
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMin:F

    return v0
.end method

.method public isHintHolder()Z
    .locals 1

    .line 146
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mIsHintHolder:Z

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 11

    .line 279
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 285
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mTextArray:[Ljava/lang/CharSequence;

    const/4 v6, 0x2

    if-eqz v1, :cond_2

    .line 286
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineWidth:I

    array-length v1, v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    div-int/2addr v2, v1

    iput v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mPartLength:I

    const/4 v1, 0x0

    move v2, v1

    .line 287
    :goto_0
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mTextArray:[Ljava/lang/CharSequence;

    array-length v5, v4

    if-ge v2, v5, :cond_2

    .line 288
    aget-object v4, v4, v2

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 292
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCellMode:I

    const/high16 v7, 0x40000000    # 2.0f

    if-ne v5, v3, :cond_0

    .line 293
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    iget v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorLineEdge:I

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 294
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineLeft:I

    iget v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mPartLength:I

    mul-int/2addr v8, v2

    add-int/2addr v5, v8

    int-to-float v5, v5

    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v8

    div-float/2addr v8, v7

    sub-float/2addr v5, v8

    goto :goto_2

    .line 296
    :cond_0
    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    .line 297
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getCurrentRange()[F

    move-result-object v8

    .line 298
    aget v9, v8, v1

    invoke-direct {p0, v5, v9}, Lcom/tamsiree/rxui/view/RxSeekBar;->compareFloat(FF)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_1

    aget v8, v8, v3

    invoke-direct {p0, v5, v8}, Lcom/tamsiree/rxui/view/RxSeekBar;->compareFloat(FF)I

    move-result v8

    if-eq v8, v3, :cond_1

    iget v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne v8, v6, :cond_1

    .line 299
    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getContext()Landroid/content/Context;

    move-result-object v9

    sget v10, Lcom/tamsiree/rxui/R$color;->green:I

    invoke-static {v9, v10}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_1

    .line 301
    :cond_1
    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    iget v9, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorLineEdge:I

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 304
    :goto_1
    iget v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineLeft:I

    int-to-float v8, v8

    iget v9, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineWidth:I

    int-to-float v9, v9

    iget v10, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMin:F

    sub-float/2addr v5, v10

    mul-float/2addr v9, v5

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMax:F

    sub-float/2addr v5, v10

    div-float/2addr v9, v5

    add-float/2addr v8, v9

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    .line 305
    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    div-float/2addr v5, v7

    sub-float v5, v8, v5

    .line 307
    :goto_2
    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineTop:I

    iget v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->textPadding:I

    sub-int/2addr v7, v8

    int-to-float v7, v7

    .line 309
    iget-object v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mCursorPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    .line 314
    :cond_2
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMainPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorLineEdge:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 315
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->line:Landroid/graphics/RectF;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineCorners:I

    int-to-float v3, v2

    int-to-float v2, v2

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMainPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 316
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMainPaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->colorLineSelected:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 317
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne v1, v6, :cond_3

    .line 318
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$000(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I

    move-result v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$100(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I

    move-result v2

    div-int/2addr v2, v6

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$200(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v3

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineTop:I

    int-to-float v2, v2

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    .line 319
    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$000(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I

    move-result v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$100(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I

    move-result v4

    div-int/2addr v4, v6

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$200(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I

    move-result v4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v5

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineBottom:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMainPaint:Landroid/graphics/Paint;

    move-object v0, p1

    .line 318
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 321
    :cond_3
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$000(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I

    move-result v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$100(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I

    move-result v1

    div-int/2addr v1, v6

    add-int/2addr v0, v1

    int-to-float v1, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineTop:I

    int-to-float v2, v0

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    .line 322
    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$000(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I

    move-result v0

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$100(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I

    move-result v3

    div-int/2addr v3, v6

    add-int/2addr v0, v3

    int-to-float v0, v0

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$200(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v4}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v3, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineBottom:I

    int-to-float v4, v0

    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMainPaint:Landroid/graphics/Paint;

    move-object v0, p1

    .line 321
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 324
    :goto_3
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-virtual {v1, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->draw(Landroid/graphics/Canvas;)V

    .line 325
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne v1, v6, :cond_4

    .line 326
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-virtual {v1, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->draw(Landroid/graphics/Canvas;)V

    :cond_4
    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 230
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    .line 231
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result p2

    .line 233
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineTop:I

    mul-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarHeight:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->heightNeeded:I

    const/high16 v2, 0x40000000    # 2.0f

    if-ne p2, v2, :cond_0

    .line 242
    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    goto :goto_1

    :cond_0
    const/high16 v3, -0x80000000

    if-ne p2, v3, :cond_2

    if-ge v0, v1, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    .line 244
    :goto_0
    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    goto :goto_1

    .line 247
    :cond_2
    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 251
    :goto_1
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 4

    .line 984
    check-cast p1, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;

    .line 985
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 986
    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2400(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)F

    move-result v0

    .line 987
    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2500(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)F

    move-result v1

    .line 988
    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2600(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)F

    move-result v2

    .line 989
    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2700(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)I

    move-result v3

    .line 990
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/tamsiree/rxui/view/RxSeekBar;->setRules(FFFI)V

    .line 991
    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2800(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)F

    move-result v0

    .line 992
    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2900(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;)F

    move-result p1

    .line 993
    invoke-virtual {p0, v0, p1}, Lcom/tamsiree/rxui/view/RxSeekBar;->setValue(FF)V

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 3

    .line 970
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 971
    new-instance v1, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;

    invoke-direct {v1, p0, v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;-><init>(Lcom/tamsiree/rxui/view/RxSeekBar;Landroid/os/Parcelable;)V

    .line 972
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->offsetValue:F

    sub-float/2addr v0, v2

    invoke-static {v1, v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2402(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;F)F

    .line 973
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->maxValue:F

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->offsetValue:F

    sub-float/2addr v0, v2

    invoke-static {v1, v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2502(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;F)F

    .line 974
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveValue:F

    invoke-static {v1, v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2602(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;F)F

    .line 975
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    invoke-static {v1, v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2702(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;I)I

    .line 976
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getCurrentRange()[F

    move-result-object v0

    const/4 v2, 0x0

    .line 977
    aget v2, v0, v2

    invoke-static {v1, v2}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2802(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;F)F

    const/4 v2, 0x1

    .line 978
    aget v0, v0, v2

    invoke-static {v1, v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;->access$2902(Lcom/tamsiree/rxui/view/RxSeekBar$SavedState;F)F

    return-object v1
.end method

.method protected onSizeChanged(IIII)V
    .locals 10

    .line 256
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 262
    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->defaultPaddingLeftAndRight:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getPaddingLeft()I

    move-result p3

    add-int/2addr p2, p3

    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineLeft:I

    sub-int/2addr p1, p2

    .line 263
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getPaddingRight()I

    move-result p2

    sub-int/2addr p1, p2

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineRight:I

    .line 264
    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mHintBGHeight:F

    float-to-int p2, p2

    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mThumbSize:I

    const/4 p4, 0x2

    div-int/2addr p3, p4

    add-int/2addr p2, p3

    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarHeight:I

    div-int/lit8 v0, p3, 0x2

    sub-int/2addr p2, v0

    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineTop:I

    add-int/2addr p3, p2

    .line 265
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineBottom:I

    .line 266
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineLeft:I

    sub-int v1, p1, v0

    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineWidth:I

    .line 267
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->line:Landroid/graphics/RectF;

    int-to-float v0, v0

    int-to-float p2, p2

    int-to-float p1, p1

    int-to-float p3, p3

    invoke-virtual {v1, v0, p2, p1, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 268
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineBottom:I

    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineTop:I

    sub-int p1, v4, p1

    int-to-float p1, p1

    const p2, 0x3ee66666    # 0.45f

    mul-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineCorners:I

    .line 270
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineLeft:I

    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mThumbSize:I

    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineWidth:I

    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    const/4 p2, 0x0

    const/4 p3, 0x1

    if-le p1, p3, :cond_0

    move v7, p3

    goto :goto_0

    :cond_0
    move v7, p2

    :goto_0
    iget v8, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mThumbResId:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual/range {v2 .. v9}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->onSizeChanged(IIIIZILandroid/content/Context;)V

    .line 271
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne p1, p4, :cond_2

    .line 272
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineLeft:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineBottom:I

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mThumbSize:I

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineWidth:I

    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    if-le p1, p3, :cond_1

    move v5, p3

    goto :goto_1

    :cond_1
    move v5, p2

    :goto_1
    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mThumbResId:I

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-virtual/range {v0 .. v7}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->onSizeChanged(IIIIZILandroid/content/Context;)V

    :cond_2
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 8

    .line 802
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->isEnable:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 803
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1d

    const/4 v4, 0x2

    if-eq v0, v1, :cond_18

    if-eq v0, v4, :cond_5

    const/4 v3, 0x3

    if-eq v0, v3, :cond_1

    goto/16 :goto_b

    .line 924
    :cond_1
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mIsHintHolder:Z

    if-eqz v0, :cond_3

    .line 925
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne v0, v4, :cond_2

    .line 926
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iput-boolean v2, v0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isShowingHint:Z

    .line 928
    :cond_2
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iput-boolean v2, v0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isShowingHint:Z

    .line 931
    :cond_3
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->callback:Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;

    if-eqz v0, :cond_4

    .line 932
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getCurrentRange()[F

    move-result-object v0

    .line 933
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->callback:Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;

    aget v4, v0, v2

    aget v0, v0, v1

    invoke-interface {v3, p0, v4, v0, v2}, Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;->onRangeChanged(Lcom/tamsiree/rxui/view/RxSeekBar;FFZ)V

    .line 937
    :cond_4
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 938
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto/16 :goto_b

    .line 830
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 832
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->currTouch:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v5}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$2100(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v6

    cmpl-float v6, v6, v3

    if-ltz v6, :cond_6

    move v6, v3

    goto :goto_0

    :cond_6
    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->currTouch:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$2100(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v6

    const v7, 0x3dcccccd    # 0.1f

    add-float/2addr v6, v7

    :goto_0
    invoke-static {v5, v6}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$2102(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    .line 834
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->currTouch:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget-object v6, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    if-ne v5, v6, :cond_f

    .line 835
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    const/4 v6, 0x0

    if-le v5, v1, :cond_a

    .line 836
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineLeft:I

    int-to-float v7, v5

    cmpg-float v7, v0, v7

    if-gez v7, :cond_7

    goto :goto_1

    :cond_7
    int-to-float v5, v5

    sub-float/2addr v0, v5

    mul-float/2addr v0, v3

    .line 839
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineWidth:I

    int-to-float v5, v5

    div-float v6, v0, v5

    .line 841
    :goto_1
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    div-float/2addr v6, v0

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 843
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne v5, v4, :cond_8

    .line 844
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v3

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    goto :goto_2

    .line 846
    :cond_8
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    :goto_2
    int-to-float v4, v0

    .line 848
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    :goto_3
    mul-float/2addr v4, v5

    .line 850
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    sub-int v5, v3, v5

    if-le v0, v5, :cond_e

    add-int/lit8 v0, v0, -0x1

    if-gez v0, :cond_9

    goto :goto_5

    :cond_9
    int-to-float v4, v0

    .line 855
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    goto :goto_3

    .line 858
    :cond_a
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineLeft:I

    int-to-float v7, v5

    cmpg-float v7, v0, v7

    if-gez v7, :cond_b

    goto :goto_4

    :cond_b
    int-to-float v5, v5

    sub-float/2addr v0, v5

    mul-float/2addr v0, v3

    .line 861
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineWidth:I

    int-to-float v5, v5

    div-float v6, v0, v5

    .line 863
    :goto_4
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne v0, v4, :cond_c

    .line 864
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v0

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    sub-float/2addr v0, v3

    cmpl-float v0, v6, v0

    if-lez v0, :cond_d

    .line 865
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v0

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    sub-float v4, v0, v3

    goto :goto_5

    .line 868
    :cond_c
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    sub-float v4, v3, v0

    cmpl-float v4, v6, v4

    if-lez v4, :cond_d

    sub-float v4, v3, v0

    goto :goto_5

    :cond_d
    move v4, v6

    .line 873
    :cond_e
    :goto_5
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v0, v4}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$2200(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)V

    .line 874
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iput-boolean v1, v0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isShowingHint:Z

    .line 877
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 878
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto/16 :goto_a

    .line 880
    :cond_f
    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    if-ne v5, v4, :cond_16

    .line 881
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    if-le v4, v1, :cond_12

    .line 882
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineRight:I

    int-to-float v4, v4

    cmpl-float v4, v0, v4

    if-lez v4, :cond_10

    goto :goto_6

    .line 885
    :cond_10
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineLeft:I

    int-to-float v4, v4

    sub-float/2addr v0, v4

    mul-float/2addr v0, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineWidth:I

    int-to-float v3, v3

    div-float v3, v0, v3

    .line 887
    :goto_6
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    div-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 888
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v3}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v3

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    div-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    int-to-float v4, v0

    .line 889
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    mul-float/2addr v4, v5

    .line 891
    :goto_7
    iget v5, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    add-int/2addr v5, v3

    if-ge v0, v5, :cond_15

    add-int/lit8 v0, v0, 0x1

    int-to-float v5, v0

    .line 893
    iget v6, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->maxValue:F

    iget v7, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    sub-float/2addr v6, v7

    cmpl-float v6, v5, v6

    if-lez v6, :cond_11

    goto :goto_9

    .line 896
    :cond_11
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    mul-float/2addr v4, v5

    goto :goto_7

    .line 899
    :cond_12
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineRight:I

    int-to-float v4, v4

    cmpl-float v4, v0, v4

    if-lez v4, :cond_13

    goto :goto_8

    .line 902
    :cond_13
    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineLeft:I

    int-to-float v4, v4

    sub-float/2addr v0, v4

    mul-float/2addr v0, v3

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->lineWidth:I

    int-to-float v3, v3

    div-float v3, v0, v3

    .line 904
    :goto_8
    invoke-static {v6}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v0

    iget v4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    add-float/2addr v0, v4

    cmpg-float v0, v3, v0

    if-gez v0, :cond_14

    .line 905
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v0

    iget v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    add-float v4, v0, v3

    goto :goto_9

    :cond_14
    move v4, v3

    .line 908
    :cond_15
    :goto_9
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v0, v4}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$2200(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)V

    .line 909
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iput-boolean v1, v0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isShowingHint:Z

    .line 912
    :cond_16
    :goto_a
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->callback:Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;

    if-eqz v0, :cond_17

    .line 913
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getCurrentRange()[F

    move-result-object v0

    .line 914
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->callback:Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;

    aget v2, v0, v2

    aget v0, v0, v1

    invoke-interface {v3, p0, v2, v0, v1}, Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;->onRangeChanged(Lcom/tamsiree/rxui/view/RxSeekBar;FFZ)V

    .line 916
    :cond_17
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->invalidate()V

    .line 919
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 920
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    goto :goto_b

    .line 943
    :cond_18
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mIsHintHolder:Z

    if-eqz v0, :cond_1a

    .line 944
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne v0, v4, :cond_19

    .line 945
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iput-boolean v2, v0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isShowingHint:Z

    .line 947
    :cond_19
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iput-boolean v2, v0, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->isShowingHint:Z

    .line 950
    :cond_1a
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->currTouch:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$2300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)V

    .line 952
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->callback:Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;

    if-eqz v0, :cond_1b

    .line 953
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getCurrentRange()[F

    move-result-object v0

    .line 954
    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->callback:Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;

    aget v4, v0, v2

    aget v0, v0, v1

    invoke-interface {v3, p0, v4, v0, v2}, Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;->onRangeChanged(Lcom/tamsiree/rxui/view/RxSeekBar;FFZ)V

    .line 958
    :cond_1b
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_1c

    .line 959
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 965
    :cond_1c
    :goto_b
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    .line 807
    :cond_1d
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    if-eqz v0, :cond_1e

    invoke-static {v0}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v0

    cmpl-float v0, v0, v3

    if-ltz v0, :cond_1e

    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->collide(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1e

    .line 808
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->currTouch:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    goto :goto_c

    .line 811
    :cond_1e
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    if-eqz v0, :cond_1f

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->collide(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 812
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->currTouch:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    goto :goto_c

    .line 815
    :cond_1f
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->collide(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_20

    .line 816
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->currTouch:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    :goto_c
    move v2, v1

    .line 822
    :cond_20
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eqz p1, :cond_21

    .line 823
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_21
    return v2
.end method

.method public setEnabled(Z)V
    .locals 0

    .line 775
    invoke-super {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 776
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->isEnable:Z

    return-void
.end method

.method public setHintHolder(Z)V
    .locals 0

    .line 150
    iput-boolean p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mIsHintHolder:Z

    return-void
.end method

.method public setLeftProgressDescription(Ljava/lang/String;)V
    .locals 1

    .line 789
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    if-eqz v0, :cond_0

    .line 790
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->setProgressHint(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setOnRangeChangedListener(Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;)V
    .locals 0

    .line 648
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->callback:Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;

    return-void
.end method

.method public setProgressDescription(Ljava/lang/String;)V
    .locals 1

    .line 780
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    if-eqz v0, :cond_0

    .line 781
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->setProgressHint(Ljava/lang/String;)V

    .line 783
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    if-eqz v0, :cond_1

    .line 784
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->setProgressHint(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public setRange(FF)V
    .locals 2

    .line 694
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/tamsiree/rxui/view/RxSeekBar;->setRules(FFFI)V

    return-void
.end method

.method public setRightProgressDescription(Ljava/lang/String;)V
    .locals 1

    .line 795
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    if-eqz v0, :cond_0

    .line 796
    invoke-virtual {v0, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->setProgressHint(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public setRules(FFFI)V
    .locals 4

    cmpg-float v0, p2, p1

    if-lez v0, :cond_b

    .line 701
    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMax:F

    .line 702
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMin:F

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gez v1, :cond_0

    sub-float v1, v0, p1

    .line 704
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->offsetValue:F

    add-float/2addr p1, v1

    add-float/2addr p2, v1

    .line 708
    :cond_0
    iput p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    .line 709
    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->maxValue:F

    cmpg-float v1, p3, v0

    if-ltz v1, :cond_a

    sub-float/2addr p2, p1

    cmpl-float p1, p3, p2

    if-gez p1, :cond_9

    const/4 p1, 0x1

    if-lt p4, p1, :cond_8

    .line 720
    iput p4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsCount:I

    int-to-float v1, p4

    const/high16 v2, 0x3f800000    # 1.0f

    div-float v1, v2, v1

    .line 721
    iput v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    .line 722
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveValue:F

    div-float/2addr p3, p2

    .line 723
    iput p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    div-float p2, p3, v1

    rem-float v3, p3, v1

    cmpl-float v3, v3, v0

    if-eqz v3, :cond_1

    move v3, p1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    int-to-float v3, v3

    add-float/2addr p2, v3

    float-to-int p2, p2

    .line 724
    iput p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    const/4 v3, 0x2

    if-le p4, p1, :cond_4

    .line 726
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne p1, v3, :cond_3

    .line 727
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p1

    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    int-to-float p3, p3

    mul-float/2addr p2, p3

    add-float/2addr p1, p2

    cmpg-float p1, p1, v2

    if-gtz p1, :cond_2

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p1

    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    int-to-float p3, p3

    mul-float/2addr p2, p3

    add-float/2addr p1, p2

    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2

    .line 728
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    iget p4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    int-to-float p4, p4

    mul-float/2addr p3, p4

    add-float/2addr p2, p3

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$302(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    goto/16 :goto_1

    .line 729
    :cond_2
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p1

    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    int-to-float p3, p3

    mul-float/2addr p2, p3

    sub-float/2addr p1, p2

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_7

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p1

    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    int-to-float p3, p3

    mul-float/2addr p2, p3

    sub-float/2addr p1, p2

    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_7

    .line 730
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    iget p4, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    int-to-float p4, p4

    mul-float/2addr p3, p4

    sub-float/2addr p2, p3

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$302(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    goto/16 :goto_1

    :cond_3
    int-to-float p1, p2

    mul-float/2addr p1, v1

    sub-float p1, v2, p1

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_7

    int-to-float p1, p2

    mul-float/2addr v1, p1

    sub-float p1, v2, v1

    .line 733
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_7

    .line 734
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    int-to-float p3, p3

    mul-float/2addr p2, p3

    sub-float/2addr v2, p2

    invoke-static {p1, v2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$302(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    goto/16 :goto_1

    .line 738
    :cond_4
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne p1, v3, :cond_6

    .line 739
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p1

    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    add-float/2addr p1, p2

    cmpg-float p1, p1, v2

    if-gtz p1, :cond_5

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p1

    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    add-float/2addr p1, p2

    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_5

    .line 740
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    add-float/2addr p2, p3

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$302(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    goto :goto_1

    .line 741
    :cond_5
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p1

    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    sub-float/2addr p1, p2

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_7

    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p1

    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    sub-float/2addr p1, p2

    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_7

    .line 742
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    iget p3, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    sub-float/2addr p2, p3

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$302(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    goto :goto_1

    :cond_6
    sub-float p1, v2, p3

    cmpl-float p1, p1, v0

    if-ltz p1, :cond_7

    sub-float p1, v2, p3

    .line 745
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    cmpg-float p1, p1, p2

    if-gez p1, :cond_7

    .line 746
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reservePercent:F

    sub-float/2addr v2, p2

    invoke-static {p1, v2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$302(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    .line 750
    :cond_7
    :goto_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->invalidate()V

    return-void

    .line 718
    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "setRules() cells must be greater than 1 ! #cells:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 715
    :cond_9
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "setRules() reserve must be less than (max - min) ! #reserve:"

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " #max - min:"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 712
    :cond_a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "setRules() reserve must be greater than zero ! #reserve:"

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 699
    :cond_b
    new-instance p3, Ljava/lang/IllegalArgumentException;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "setRules() max must be greater than min ! #max:"

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p4, " #min:"

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p3, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p3
.end method

.method public setValue(F)V
    .locals 1

    .line 690
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mMax:F

    invoke-virtual {p0, p1, v0}, Lcom/tamsiree/rxui/view/RxSeekBar;->setValue(FF)V

    return-void
.end method

.method public setValue(FF)V
    .locals 9

    .line 652
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->offsetValue:F

    add-float/2addr p1, v0

    add-float/2addr p2, v0

    .line 655
    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    cmpg-float v1, p1, v0

    const-string v2, " #offsetValue:"

    const-string v3, " #preset min:"

    if-ltz v1, :cond_7

    .line 658
    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->maxValue:F

    cmpl-float v4, p2, v1

    if-gtz v4, :cond_6

    .line 662
    iget v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    const/4 v4, 0x1

    const/4 v5, 0x2

    if-le v2, v4, :cond_2

    sub-float v1, p1, v0

    int-to-float v4, v2

    rem-float/2addr v1, v4

    const/4 v4, 0x0

    cmpl-float v1, v1, v4

    .line 663
    const-string v6, "#reserve:"

    const-string v7, "#reserveCount:"

    if-nez v1, :cond_1

    sub-float v1, p2, v0

    int-to-float v8, v2

    rem-float/2addr v1, v8

    cmpl-float v1, v1, v4

    if-nez v1, :cond_0

    .line 669
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    sub-float/2addr p1, v0

    int-to-float v0, v2

    div-float/2addr p1, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    mul-float/2addr p1, v0

    invoke-static {v1, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$302(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    .line 670
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne p1, v5, :cond_3

    .line 671
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    sub-float/2addr p2, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    int-to-float v0, v0

    div-float/2addr p2, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->cellsPercent:F

    mul-float/2addr p2, v0

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$302(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    goto/16 :goto_0

    .line 667
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setValue() (max - preset min) % reserveCount != 0 . #max:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveValue:F

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 664
    :cond_1
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setValue() (min - preset min) % reserveCount != 0 . #min:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveCount:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->reserveValue:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 674
    :cond_2
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    sub-float/2addr p1, v0

    sub-float/2addr v1, v0

    div-float/2addr p1, v1

    invoke-static {v2, p1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$302(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    .line 675
    iget p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    if-ne p1, v5, :cond_3

    .line 676
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    sub-float/2addr p2, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->maxValue:F

    sub-float/2addr v1, v0

    div-float/2addr p2, v1

    invoke-static {p1, p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$302(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;F)F

    .line 679
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->callback:Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;

    if-eqz p1, :cond_5

    .line 680
    iget p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->mSeekBarMode:I

    const/4 v0, 0x0

    if-ne p2, v5, :cond_4

    .line 681
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->rightSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v1

    invoke-interface {p1, p0, p2, v1, v0}, Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;->onRangeChanged(Lcom/tamsiree/rxui/view/RxSeekBar;FFZ)V

    goto :goto_1

    .line 683
    :cond_4
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {p2}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result p2

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->leftSB:Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;

    invoke-static {v1}, Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;->access$300(Lcom/tamsiree/rxui/view/RxSeekBar$SeekBar;)F

    move-result v1

    invoke-interface {p1, p0, p2, v1, v0}, Lcom/tamsiree/rxui/view/RxSeekBar$OnRangeChangedListener;->onRangeChanged(Lcom/tamsiree/rxui/view/RxSeekBar;FFZ)V

    .line 686
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxSeekBar;->invalidate()V

    return-void

    .line 659
    :cond_6
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setValue() max > (preset max - offsetValue) . #max:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, " #preset max:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->maxValue:F

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->offsetValue:F

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 656
    :cond_7
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setValue() min < (preset min - offsetValue) . #min:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->minValue:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/tamsiree/rxui/view/RxSeekBar;->offsetValue:F

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method
