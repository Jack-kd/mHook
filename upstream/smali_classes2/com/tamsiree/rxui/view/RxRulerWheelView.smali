.class public Lcom/tamsiree/rxui/view/RxRulerWheelView;
.super Landroid/view/View;
.source "RxRulerWheelView.java"

# interfaces
.implements Landroid/view/GestureDetector$OnGestureListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/tamsiree/rxui/view/RxRulerWheelView$SavedState;,
        Lcom/tamsiree/rxui/view/RxRulerWheelView$OnWheelItemSelectedListener;
    }
.end annotation


# static fields
.field public static final DEFAULT_INTERVAL_FACTOR:F = 1.2f

.field public static final DEFAULT_MARK_RATIO:F = 0.7f


# instance fields
.field private mAdditionCenterMark:Ljava/lang/String;

.field private mAdditionCenterMarkWidth:F

.field private mBottomSpace:F

.field private mCenterIndex:I

.field private mCenterIndicatorPath:Landroid/graphics/Path;

.field private mCenterMarkWidth:F

.field private mCenterTextSize:F

.field private mContentRectF:Landroid/graphics/RectF;

.field private mCursorSize:F

.field private mFadeMarkColor:I

.field private mFling:Z

.field private mGestureDetectorCompat:Landroidx/core/view/GestureDetectorCompat;

.field private mHeight:I

.field private mHighlightColor:I

.field private mIntervalDis:F

.field private mIntervalFactor:F

.field private mItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mLastSelectedIndex:I

.field private mMarkColor:I

.field private mMarkCount:I

.field private mMarkPaint:Landroid/graphics/Paint;

.field private mMarkRatio:F

.field private mMarkTextColor:I

.field private mMarkTextPaint:Landroid/text/TextPaint;

.field private mMarkWidth:F

.field private mMaxOverScrollDistance:F

.field private mMaxSelectableIndex:I

.field private mMinSelectableIndex:I

.field private mNormalTextSize:F

.field private mOnWheelItemSelectedListener:Lcom/tamsiree/rxui/view/RxRulerWheelView$OnWheelItemSelectedListener;

.field private mScroller:Landroid/widget/OverScroller;

.field private mTopSpace:F

.field private mViewScopeSize:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 74
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 39
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    const v0, 0x3f99999a    # 1.2f

    .line 48
    iput v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalFactor:F

    const v0, 0x3f333333    # 0.7f

    .line 49
    iput v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkRatio:F

    .line 53
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndicatorPath:Landroid/graphics/Path;

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mFling:Z

    .line 69
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mLastSelectedIndex:I

    const/high16 p1, -0x80000000

    .line 70
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    const p1, 0x7fffffff

    .line 71
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    const/4 p1, 0x0

    .line 75
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 79
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    .line 39
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    const v0, 0x3f99999a    # 1.2f

    .line 48
    iput v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalFactor:F

    const v0, 0x3f333333    # 0.7f

    .line 49
    iput v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkRatio:F

    .line 53
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndicatorPath:Landroid/graphics/Path;

    const/4 v0, 0x0

    .line 61
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mFling:Z

    .line 69
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mLastSelectedIndex:I

    const/high16 p1, -0x80000000

    .line 70
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    const p1, 0x7fffffff

    .line 71
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    .line 80
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 84
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, -0x1

    .line 39
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    const p3, 0x3f99999a    # 1.2f

    .line 48
    iput p3, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalFactor:F

    const p3, 0x3f333333    # 0.7f

    .line 49
    iput p3, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkRatio:F

    .line 53
    new-instance p3, Landroid/graphics/Path;

    invoke-direct {p3}, Landroid/graphics/Path;-><init>()V

    iput-object p3, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndicatorPath:Landroid/graphics/Path;

    const/4 p3, 0x0

    .line 61
    iput-boolean p3, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mFling:Z

    .line 69
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mLastSelectedIndex:I

    const/high16 p1, -0x80000000

    .line 70
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    const p1, 0x7fffffff

    .line 71
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    .line 85
    invoke-virtual {p0, p2}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->init(Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/tamsiree/rxui/view/RxRulerWheelView;)I
    .locals 0

    .line 33
    iget p0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    return p0
.end method

.method static synthetic access$100(Lcom/tamsiree/rxui/view/RxRulerWheelView;)F
    .locals 0

    .line 33
    iget p0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    return p0
.end method

.method static synthetic access$200(Lcom/tamsiree/rxui/view/RxRulerWheelView;)F
    .locals 0

    .line 33
    iget p0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    return p0
.end method

.method static synthetic access$300(Lcom/tamsiree/rxui/view/RxRulerWheelView;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->refreshCenter()V

    return-void
.end method

.method private autoSettle()V
    .locals 4

    .line 357
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getScrollX()I

    move-result v0

    .line 358
    iget v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    int-to-float v1, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr v1, v2

    int-to-float v2, v0

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    sub-float/2addr v1, v2

    .line 359
    iget-object v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mScroller:Landroid/widget/OverScroller;

    const/4 v3, 0x0

    float-to-int v1, v1

    invoke-virtual {v2, v0, v3, v1, v3}, Landroid/widget/OverScroller;->startScroll(IIII)V

    .line 360
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->postInvalidate()V

    .line 361
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mLastSelectedIndex:I

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    if-eq v0, v1, :cond_0

    .line 362
    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mLastSelectedIndex:I

    .line 363
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mOnWheelItemSelectedListener:Lcom/tamsiree/rxui/view/RxRulerWheelView$OnWheelItemSelectedListener;

    if-eqz v0, :cond_0

    .line 364
    invoke-interface {v0, p0, v1}, Lcom/tamsiree/rxui/view/RxRulerWheelView$OnWheelItemSelectedListener;->onWheelItemSelected(Lcom/tamsiree/rxui/view/RxRulerWheelView;I)V

    :cond_0
    return-void
.end method

.method private calcIntervalDis()V
    .locals 7

    .line 141
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    if-nez v0, :cond_0

    return-void

    .line 145
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 147
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mItems:Ljava/util/List;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_2

    .line 148
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v3, v2

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 149
    iget-object v5, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v5, v4, v2, v6, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 150
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    if-le v4, v3, :cond_1

    .line 151
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    goto :goto_0

    .line 155
    :cond_2
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    const-string v3, "888888"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v1, v3, v2, v4, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 156
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    .line 159
    :cond_3
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mAdditionCenterMark:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    .line 160
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    iget v4, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mNormalTextSize:F

    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 161
    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    iget-object v4, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mAdditionCenterMark:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v1, v4, v2, v5, v0}, Landroid/text/TextPaint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 162
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mAdditionCenterMarkWidth:F

    .line 163
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    add-int/2addr v3, v0

    :cond_4
    int-to-float v0, v3

    .line 166
    iget v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalFactor:F

    mul-float/2addr v0, v1

    iput v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    return-void
.end method

.method private measureHeight(I)I
    .locals 4

    .line 193
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 194
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 195
    iget v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mBottomSpace:F

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mTopSpace:F

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterTextSize:F

    add-float/2addr v1, v2

    float-to-int v1, v1

    const/high16 v2, -0x80000000

    if-eq v0, v2, :cond_1

    const/high16 v2, 0x40000000    # 2.0f

    if-eq v0, v2, :cond_0

    return v1

    .line 198
    :cond_0
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1

    .line 201
    :cond_1
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private measureWidth(I)I
    .locals 3

    .line 175
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    .line 176
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 177
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getSuggestedMinimumWidth()I

    move-result v1

    const/high16 v2, -0x80000000

    if-eq v0, v2, :cond_0

    const/high16 v2, 0x40000000    # 2.0f

    if-eq v0, v2, :cond_0

    return v1

    :cond_0
    return p1
.end method

.method private refreshCenter()V
    .locals 1

    .line 398
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getScrollX()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->refreshCenter(I)V

    return-void
.end method

.method private refreshCenter(I)V
    .locals 1

    int-to-float p1, p1

    .line 385
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    add-float/2addr p1, v0

    float-to-int p1, p1

    int-to-float p1, p1

    .line 386
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    div-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 387
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->safeCenter(I)I

    move-result p1

    .line 388
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    if-ne v0, p1, :cond_0

    goto :goto_0

    .line 391
    :cond_0
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    .line 392
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mOnWheelItemSelectedListener:Lcom/tamsiree/rxui/view/RxRulerWheelView$OnWheelItemSelectedListener;

    if-eqz v0, :cond_1

    .line 393
    invoke-interface {v0, p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView$OnWheelItemSelectedListener;->onWheelItemChanged(Lcom/tamsiree/rxui/view/RxRulerWheelView;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private safeCenter(I)I
    .locals 1

    .line 376
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    if-ge p1, v0, :cond_0

    return v0

    .line 378
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    if-le p1, v0, :cond_1

    return v0

    :cond_1
    return p1
.end method


# virtual methods
.method public computeScroll()V
    .locals 2

    .line 337
    invoke-super {p0}, Landroid/view/View;->computeScroll()V

    .line 338
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 339
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrX()I

    move-result v0

    iget-object v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v1}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->scrollTo(II)V

    .line 340
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->refreshCenter()V

    .line 341
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->invalidate()V

    return-void

    .line 343
    :cond_0
    iget-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mFling:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 344
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mFling:Z

    .line 345
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->autoSettle()V

    :cond_1
    return-void
.end method

.method public fling(II)V
    .locals 11

    .line 210
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getScrollX()I

    move-result v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getScrollY()I

    move-result v2

    iget v3, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    neg-float v3, v3

    iget v4, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    int-to-float v4, v4

    iget v5, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    float-to-int v5, v3

    iget-object v3, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mContentRectF:Landroid/graphics/RectF;

    .line 212
    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    iget v4, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    sub-float/2addr v3, v4

    iget v6, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    add-int/lit8 v6, v6, -0x1

    iget v7, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    iget v7, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr v6, v7

    sub-float/2addr v3, v6

    float-to-int v6, v3

    float-to-int v9, v4

    const/4 v10, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move v3, p1

    move v4, p2

    .line 210
    invoke-virtual/range {v0 .. v10}, Landroid/widget/OverScroller;->fling(IIIIIIIIII)V

    .line 215
    invoke-static {p0}, Landroidx/core/view/ViewCompat;->postInvalidateOnAnimation(Landroid/view/View;)V

    return-void
.end method

.method public getItems()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 453
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mItems:Ljava/util/List;

    return-object v0
.end method

.method public getMaxSelectableIndex()I
    .locals 1

    .line 438
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    return v0
.end method

.method public getMinSelectableIndex()I
    .locals 1

    .line 423
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    return v0
.end method

.method public getSelectedPosition()I
    .locals 1

    .line 475
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    return v0
.end method

.method protected init(Landroid/util/AttributeSet;)V
    .locals 3

    .line 89
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v0

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr v1, v2

    float-to-int v1, v1

    int-to-float v1, v1

    .line 90
    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterMarkWidth:F

    .line 91
    iput v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkWidth:F

    const v1, -0x8b3c7

    .line 93
    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHighlightColor:I

    const v1, -0x99999a

    .line 94
    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextColor:I

    const v1, -0x111112

    .line 95
    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkColor:I

    const/high16 v1, 0x41900000    # 18.0f

    mul-float/2addr v1, v0

    .line 96
    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCursorSize:F

    const/high16 v2, 0x41b00000    # 22.0f

    mul-float/2addr v2, v0

    .line 97
    iput v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterTextSize:F

    .line 98
    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mNormalTextSize:F

    const/high16 v1, 0x40c00000    # 6.0f

    mul-float/2addr v1, v0

    .line 99
    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mBottomSpace:F

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 101
    :cond_0
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/tamsiree/rxui/R$styleable;->lwvWheelView:[I

    invoke-virtual {v1, p1, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    .line 103
    sget v1, Lcom/tamsiree/rxui/R$styleable;->lwvWheelView_lwvHighlightColor:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHighlightColor:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHighlightColor:I

    .line 104
    sget v1, Lcom/tamsiree/rxui/R$styleable;->lwvWheelView_lwvMarkTextColor:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextColor:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextColor:I

    .line 105
    sget v1, Lcom/tamsiree/rxui/R$styleable;->lwvWheelView_lwvMarkColor:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkColor:I

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkColor:I

    .line 106
    sget v1, Lcom/tamsiree/rxui/R$styleable;->lwvWheelView_lwvIntervalFactor:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalFactor:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalFactor:F

    .line 107
    sget v1, Lcom/tamsiree/rxui/R$styleable;->lwvWheelView_lwvMarkRatio:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkRatio:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkRatio:F

    .line 108
    sget v1, Lcom/tamsiree/rxui/R$styleable;->lwvWheelView_lwvAdditionalCenterMark:I

    invoke-virtual {p1, v1}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mAdditionCenterMark:Ljava/lang/String;

    .line 109
    sget v1, Lcom/tamsiree/rxui/R$styleable;->lwvWheelView_lwvCenterMarkTextSize:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterTextSize:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterTextSize:F

    .line 110
    sget v1, Lcom/tamsiree/rxui/R$styleable;->lwvWheelView_lwvMarkTextSize:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mNormalTextSize:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result v1

    iput v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mNormalTextSize:F

    .line 111
    sget v1, Lcom/tamsiree/rxui/R$styleable;->lwvWheelView_lwvCursorSize:I

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCursorSize:F

    invoke-virtual {p1, v1, v2}, Landroid/content/res/TypedArray;->getDimension(IF)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCursorSize:F

    .line 113
    :cond_1
    iget p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHighlightColor:I

    const v1, -0x55000001

    and-int/2addr p1, v1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mFadeMarkColor:I

    .line 114
    iget p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalFactor:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalFactor:F

    .line 115
    iget p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkRatio:F

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkRatio:F

    .line 116
    iget p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCursorSize:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    add-float/2addr p1, v0

    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mTopSpace:F

    .line 118
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    .line 119
    new-instance p1, Landroid/text/TextPaint;

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    .line 120
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 121
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHighlightColor:I

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 123
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkColor:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 124
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterMarkWidth:F

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 126
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterTextSize:F

    invoke-virtual {p1, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 127
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->calcIntervalDis()V

    .line 129
    new-instance p1, Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mScroller:Landroid/widget/OverScroller;

    .line 130
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mContentRectF:Landroid/graphics/RectF;

    .line 132
    new-instance p1, Landroidx/core/view/GestureDetectorCompat;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0, p0}, Landroidx/core/view/GestureDetectorCompat;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mGestureDetectorCompat:Landroidx/core/view/GestureDetectorCompat;

    const/4 p1, 0x0

    .line 134
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->selectIndex(I)V

    return-void
.end method

.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 484
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p1}, Landroid/widget/OverScroller;->isFinished()Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 485
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p1, v0}, Landroid/widget/OverScroller;->forceFinished(Z)V

    .line 487
    :cond_0
    iput-boolean v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mFling:Z

    .line 488
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    .line 489
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v0}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_1
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 231
    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 233
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndicatorPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 234
    iget v2, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCursorSize:F

    const/high16 v8, 0x40000000    # 2.0f

    div-float v3, v2, v8

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v2, v4

    .line 236
    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndicatorPath:Landroid/graphics/Path;

    iget v5, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    sub-float/2addr v5, v3

    invoke-virtual {v0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getScrollX()I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v5, v6

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 237
    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndicatorPath:Landroid/graphics/Path;

    invoke-virtual {v4, v6, v2}, Landroid/graphics/Path;->rLineTo(FF)V

    .line 238
    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndicatorPath:Landroid/graphics/Path;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Path;->rLineTo(FF)V

    .line 239
    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndicatorPath:Landroid/graphics/Path;

    neg-float v5, v3

    invoke-virtual {v4, v3, v5}, Landroid/graphics/Path;->rLineTo(FF)V

    .line 240
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndicatorPath:Landroid/graphics/Path;

    neg-float v2, v2

    invoke-virtual {v3, v6, v2}, Landroid/graphics/Path;->rLineTo(FF)V

    .line 241
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndicatorPath:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 243
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHighlightColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 244
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndicatorPath:Landroid/graphics/Path;

    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 246
    iget v2, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mViewScopeSize:I

    sub-int v4, v2, v3

    add-int/2addr v2, v3

    const/4 v9, 0x1

    add-int/2addr v2, v9

    neg-int v3, v3

    mul-int/lit8 v3, v3, 0x2

    .line 249
    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 250
    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    iget v5, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mViewScopeSize:I

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 253
    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    iget v5, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    if-ne v4, v5, :cond_0

    .line 254
    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mViewScopeSize:I

    add-int/2addr v2, v4

    goto :goto_0

    .line 255
    :cond_0
    iget v5, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    if-ne v4, v5, :cond_1

    .line 256
    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mViewScopeSize:I

    sub-int/2addr v3, v4

    :cond_1
    :goto_0
    move v10, v2

    int-to-float v2, v3

    .line 259
    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr v2, v4

    .line 261
    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHeight:I

    int-to-float v4, v4

    iget v5, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mBottomSpace:F

    sub-float/2addr v4, v5

    iget v5, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterTextSize:F

    sub-float/2addr v4, v5

    iget v5, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mTopSpace:F

    sub-float v11, v4, v5

    const/high16 v4, 0x3f800000    # 1.0f

    .line 263
    iget v5, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkRatio:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, v11

    div-float/2addr v4, v8

    .line 264
    iget v5, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkWidth:F

    sub-float v5, v11, v5

    div-float/2addr v5, v8

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v12

    move v13, v2

    move v14, v3

    :goto_1
    if-ge v14, v10, :cond_a

    .line 267
    iget v2, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    const/high16 v3, 0x40a00000    # 5.0f

    div-float v7, v2, v3

    const/4 v2, -0x2

    move v15, v2

    :goto_2
    const/4 v2, 0x3

    if-ge v15, v2, :cond_6

    int-to-float v2, v15

    mul-float/2addr v2, v7

    add-float/2addr v2, v13

    if-ltz v14, :cond_4

    .line 272
    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    if-gt v14, v3, :cond_4

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    if-ne v3, v14, :cond_4

    .line 273
    invoke-static {v15}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-nez v3, :cond_2

    .line 275
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHighlightColor:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_3

    :cond_2
    if-ne v3, v9, :cond_3

    .line 277
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mFadeMarkColor:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_3

    .line 279
    :cond_3
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkColor:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_3

    .line 282
    :cond_4
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkColor:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    :goto_3
    if-nez v15, :cond_5

    .line 287
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterMarkWidth:F

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 288
    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mTopSpace:F

    add-float v5, v3, v11

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    move v4, v2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_4

    .line 291
    :cond_5
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkWidth:F

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 292
    iget v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mTopSpace:F

    add-float v3, v1, v12

    add-float/2addr v1, v11

    sub-float v5, v1, v12

    iget-object v6, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkPaint:Landroid/graphics/Paint;

    move v4, v2

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :goto_4
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p1

    goto :goto_2

    .line 297
    :cond_6
    iget v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    if-lez v1, :cond_9

    if-ltz v14, :cond_9

    if-ge v14, v1, :cond_9

    .line 298
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mItems:Ljava/util/List;

    invoke-interface {v1, v14}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    .line 299
    iget v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    if-ne v1, v14, :cond_8

    .line 300
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHighlightColor:I

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 301
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterTextSize:F

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 302
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mAdditionCenterMark:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    .line 303
    iget v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mAdditionCenterMarkWidth:F

    div-float/2addr v1, v8

    .line 304
    iget-object v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    const/4 v4, 0x0

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v5

    invoke-virtual {v3, v2, v4, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/CharSequence;II)F

    move-result v15

    .line 305
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    sub-float v5, v13, v1

    iget v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHeight:I

    int-to-float v1, v1

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mBottomSpace:F

    sub-float v6, v1, v3

    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    .line 306
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mNormalTextSize:F

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 307
    iget-object v2, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mAdditionCenterMark:Ljava/lang/String;

    div-float/2addr v15, v8

    add-float/2addr v15, v13

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHeight:I

    int-to-float v3, v3

    iget v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mBottomSpace:F

    sub-float/2addr v3, v4

    iget-object v4, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v15, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_5

    :cond_7
    move-object/from16 v1, p1

    .line 309
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHeight:I

    int-to-float v3, v3

    iget v5, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mBottomSpace:F

    sub-float v6, v3, v5

    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    const/4 v3, 0x0

    move v5, v13

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    goto :goto_6

    :cond_8
    move v5, v13

    .line 312
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextColor:I

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 313
    iget-object v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mNormalTextSize:F

    invoke-virtual {v1, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 314
    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v4

    iget v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHeight:I

    int-to-float v1, v1

    iget v3, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mBottomSpace:F

    sub-float v6, v1, v3

    iget-object v7, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkTextPaint:Landroid/text/TextPaint;

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/CharSequence;IIFFLandroid/graphics/Paint;)V

    goto :goto_6

    :cond_9
    :goto_5
    move v5, v13

    .line 318
    :goto_6
    iget v1, v0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    add-float v13, v5, v1

    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p1

    goto/16 :goto_1

    :cond_a
    return-void
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 3

    .line 532
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getScrollX()I

    move-result p1

    int-to-float p1, p1

    .line 533
    iget p2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    neg-float p2, p2

    iget p4, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    int-to-float p4, p4

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr p4, v0

    add-float/2addr p2, p4

    cmpg-float p2, p1, p2

    const/4 p4, 0x0

    if-ltz p2, :cond_1

    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mContentRectF:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p2

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    sub-float/2addr p2, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr v0, v2

    sub-float/2addr p2, v0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    goto :goto_0

    .line 536
    :cond_0
    iput-boolean v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mFling:Z

    neg-float p1, p3

    float-to-int p1, p1

    .line 537
    invoke-virtual {p0, p1, p4}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->fling(II)V

    return v1

    :cond_1
    :goto_0
    return p4
.end method

.method public onLongPress(Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 171
    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->measureWidth(I)I

    move-result p1

    invoke-direct {p0, p2}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->measureHeight(I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onRestoreInstanceState(Landroid/os/Parcelable;)V
    .locals 1

    .line 554
    check-cast p1, Lcom/tamsiree/rxui/view/RxRulerWheelView$SavedState;

    .line 555
    invoke-virtual {p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView$SavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    .line 556
    iget v0, p1, Lcom/tamsiree/rxui/view/RxRulerWheelView$SavedState;->min:I

    iput v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    .line 557
    iget v0, p1, Lcom/tamsiree/rxui/view/RxRulerWheelView$SavedState;->max:I

    iput v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    .line 558
    iget p1, p1, Lcom/tamsiree/rxui/view/RxRulerWheelView$SavedState;->index:I

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->selectIndex(I)V

    .line 559
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->requestLayout()V

    return-void
.end method

.method public onSaveInstanceState()Landroid/os/Parcelable;
    .locals 2

    .line 544
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 545
    new-instance v1, Lcom/tamsiree/rxui/view/RxRulerWheelView$SavedState;

    invoke-direct {v1, v0}, Lcom/tamsiree/rxui/view/RxRulerWheelView$SavedState;-><init>(Landroid/os/Parcelable;)V

    .line 546
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getSelectedPosition()I

    move-result v0

    iput v0, v1, Lcom/tamsiree/rxui/view/RxRulerWheelView$SavedState;->index:I

    .line 547
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    iput v0, v1, Lcom/tamsiree/rxui/view/RxRulerWheelView$SavedState;->min:I

    .line 548
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    iput v0, v1, Lcom/tamsiree/rxui/view/RxRulerWheelView$SavedState;->max:I

    return-object v1
.end method

.method public onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 4

    .line 515
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getScrollX()I

    move-result p1

    int-to-float p1, p1

    .line 516
    iget p2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    int-to-float p4, p2

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr p4, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v2, v1

    sub-float/2addr p4, v2

    cmpg-float p4, p1, p4

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gez p4, :cond_0

    :goto_0
    move p3, v2

    goto :goto_2

    :cond_0
    int-to-float p2, p2

    mul-float/2addr p2, v0

    sub-float/2addr p2, v1

    cmpg-float p2, p1, p2

    const/high16 p4, 0x40800000    # 4.0f

    if-gez p2, :cond_1

    :goto_1
    div-float/2addr p3, p4

    goto :goto_2

    .line 520
    :cond_1
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mContentRectF:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p2

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    sub-int/2addr v0, v1

    sub-int/2addr v0, v3

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr v0, v1

    sub-float/2addr p2, v0

    cmpl-float p2, p1, p2

    if-lez p2, :cond_2

    goto :goto_0

    .line 522
    :cond_2
    iget-object p2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mContentRectF:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p2

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    sub-int/2addr v0, v1

    sub-int/2addr v0, v3

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr v0, v1

    sub-float/2addr p2, v0

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    sub-float/2addr p2, v0

    cmpl-float p1, p1, p2

    if-lez p1, :cond_3

    goto :goto_1

    :cond_3
    :goto_2
    float-to-int p1, p3

    const/4 p2, 0x0

    .line 525
    invoke-virtual {p0, p1, p2}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->scrollBy(II)V

    .line 526
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->refreshCenter()V

    return v3
.end method

.method public onShowPress(Landroid/view/MotionEvent;)V
    .locals 0

    return-void
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 1

    const/4 v0, 0x0

    .line 501
    invoke-virtual {p0, v0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->playSoundEffect(I)V

    .line 502
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    add-float/2addr v0, p1

    iget p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    sub-float/2addr v0, p1

    float-to-int p1, v0

    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->refreshCenter(I)V

    .line 503
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->autoSettle()V

    const/4 p1, 0x1

    return p1
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 220
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    if-ne p1, p3, :cond_1

    if-eq p2, p4, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 222
    :cond_1
    :goto_0
    iput p2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mHeight:I

    int-to-float p1, p1

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p1, p3

    .line 223
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    .line 224
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mContentRectF:Landroid/graphics/RectF;

    iget p3, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    add-int/lit8 p3, p3, -0x1

    int-to-float p3, p3

    iget p4, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr p3, p4

    int-to-float p2, p2

    const/4 p4, 0x0

    invoke-virtual {p1, p4, p4, p3, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 225
    iget p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxOverScrollDistance:F

    iget p2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    div-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mViewScopeSize:I

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    .line 324
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mItems:Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 327
    :cond_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mGestureDetectorCompat:Landroidx/core/view/GestureDetectorCompat;

    invoke-virtual {v0, p1}, Landroidx/core/view/GestureDetectorCompat;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 328
    iget-boolean v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mFling:Z

    const/4 v3, 0x1

    if-nez v2, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    if-ne v3, v2, :cond_1

    .line 329
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->autoSettle()V

    move v0, v3

    :cond_1
    if-nez v0, :cond_3

    .line 332
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    return v1

    :cond_3
    :goto_0
    return v3

    :cond_4
    :goto_1
    return v1
.end method

.method public selectIndex(I)V
    .locals 0

    .line 402
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    .line 403
    new-instance p1, Lcom/tamsiree/rxui/view/RxRulerWheelView$1;

    invoke-direct {p1, p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView$1;-><init>(Lcom/tamsiree/rxui/view/RxRulerWheelView;)V

    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setAdditionCenterMark(Ljava/lang/String;)V
    .locals 0

    .line 351
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mAdditionCenterMark:Ljava/lang/String;

    .line 352
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->calcIntervalDis()V

    .line 353
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->invalidate()V

    return-void
.end method

.method public setItems(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 457
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mItems:Ljava/util/List;

    if-nez v0, :cond_0

    .line 458
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mItems:Ljava/util/List;

    goto :goto_0

    .line 460
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 462
    :goto_0
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mItems:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 463
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mItems:Ljava/util/List;

    const/4 v0, 0x0

    if-nez p1, :cond_1

    move p1, v0

    goto :goto_1

    :cond_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_1
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    if-lez p1, :cond_2

    .line 465
    iget p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    .line 466
    iget p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    .line 468
    :cond_2
    iget-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mContentRectF:Landroid/graphics/RectF;

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    iget v1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getMeasuredHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v2, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 469
    iget p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMarkCount:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    .line 470
    invoke-direct {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->calcIntervalDis()V

    .line 471
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->invalidate()V

    return-void
.end method

.method public setMaxSelectableIndex(I)V
    .locals 1

    .line 442
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    if-ge p1, v0, :cond_0

    move p1, v0

    .line 445
    :cond_0
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    .line 446
    iget p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->safeCenter(I)I

    move-result p1

    .line 447
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    if-eq p1, v0, :cond_1

    .line 448
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->selectIndex(I)V

    :cond_1
    return-void
.end method

.method public setMinSelectableIndex(I)V
    .locals 1

    .line 427
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMaxSelectableIndex:I

    if-le p1, v0, :cond_0

    move p1, v0

    .line 430
    :cond_0
    iput p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mMinSelectableIndex:I

    .line 431
    iget p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    invoke-direct {p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->safeCenter(I)I

    move-result p1

    .line 432
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    if-eq p1, v0, :cond_1

    .line 433
    invoke-virtual {p0, p1}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->selectIndex(I)V

    :cond_1
    return-void
.end method

.method public setOnWheelItemSelectedListener(Lcom/tamsiree/rxui/view/RxRulerWheelView$OnWheelItemSelectedListener;)V
    .locals 0

    .line 479
    iput-object p1, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mOnWheelItemSelectedListener:Lcom/tamsiree/rxui/view/RxRulerWheelView$OnWheelItemSelectedListener;

    return-void
.end method

.method public smoothSelectIndex(I)V
    .locals 3

    .line 414
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_0

    .line 415
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    .line 417
    :cond_0
    iget v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mCenterIndex:I

    sub-int/2addr p1, v0

    .line 418
    iget-object v0, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mScroller:Landroid/widget/OverScroller;

    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->getScrollX()I

    move-result v1

    int-to-float p1, p1

    iget v2, p0, Lcom/tamsiree/rxui/view/RxRulerWheelView;->mIntervalDis:F

    mul-float/2addr p1, v2

    float-to-int p1, p1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1, v2}, Landroid/widget/OverScroller;->startScroll(IIII)V

    .line 419
    invoke-virtual {p0}, Lcom/tamsiree/rxui/view/RxRulerWheelView;->invalidate()V

    return-void
.end method
