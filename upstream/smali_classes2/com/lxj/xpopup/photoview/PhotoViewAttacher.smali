.class public Lcom/lxj/xpopup/photoview/PhotoViewAttacher;
.super Ljava/lang/Object;
.source "PhotoViewAttacher.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;,
        Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;
    }
.end annotation


# static fields
.field private static DEFAULT_MAX_SCALE:F = 4.0f

.field private static DEFAULT_MID_SCALE:F = 2.5f

.field private static DEFAULT_MIN_SCALE:F = 1.0f

.field private static DEFAULT_ZOOM_DURATION:I = 0xc8

.field private static final HORIZONTAL_EDGE_BOTH:I = 0x2

.field private static final HORIZONTAL_EDGE_LEFT:I = 0x0

.field private static final HORIZONTAL_EDGE_NONE:I = -0x1

.field private static final HORIZONTAL_EDGE_RIGHT:I = 0x1

.field private static SINGLE_TOUCH:I = 0x1

.field private static final VERTICAL_EDGE_BOTH:I = 0x2

.field private static final VERTICAL_EDGE_BOTTOM:I = 0x1

.field private static final VERTICAL_EDGE_NONE:I = -0x1

.field private static final VERTICAL_EDGE_TOP:I


# instance fields
.field public isBottomEnd:Z

.field public isHorizontal:Z

.field public isLeftEnd:Z

.field private isLongImage:Z

.field public isRightEnd:Z

.field public isTopEnd:Z

.field public isVertical:Z

.field private mAllowParentInterceptOnEdge:Z

.field private final mBaseMatrix:Landroid/graphics/Matrix;

.field private mBaseRotation:F

.field private mBlockParentIntercept:Z

.field private mCurrentFlingRunnable:Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

.field private final mDisplayRect:Landroid/graphics/RectF;

.field private final mDrawMatrix:Landroid/graphics/Matrix;

.field private mGestureDetector:Landroid/view/GestureDetector;

.field private mHorizontalScrollEdge:I

.field private mImageView:Landroid/widget/ImageView;

.field private mInterpolator:Landroid/view/animation/Interpolator;

.field private mLongClickListener:Landroid/view/View$OnLongClickListener;

.field private mMatrixChangeListener:Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;

.field private final mMatrixValues:[F

.field private mMaxScale:F

.field private mMidScale:F

.field private mMinScale:F

.field private mOnClickListener:Landroid/view/View$OnClickListener;

.field private mOnViewDragListener:Lcom/lxj/xpopup/photoview/OnViewDragListener;

.field private mOutsidePhotoTapListener:Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;

.field private mPhotoTapListener:Lcom/lxj/xpopup/photoview/OnPhotoTapListener;

.field private mScaleChangeListener:Lcom/lxj/xpopup/photoview/OnScaleChangedListener;

.field private mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

.field private mScaleType:Landroid/widget/ImageView$ScaleType;

.field private mSingleFlingListener:Lcom/lxj/xpopup/photoview/OnSingleFlingListener;

.field private final mSuppMatrix:Landroid/graphics/Matrix;

.field private mVerticalScrollEdge:I

.field private mViewTapListener:Lcom/lxj/xpopup/photoview/OnViewTapListener;

.field private mZoomDuration:I

.field private mZoomEnabled:Z

.field private onGestureListener:Lcom/lxj/xpopup/photoview/OnGestureListener;

.field x:F

.field y:F


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/widget/ImageView;)V
    .locals 3

    .line 168
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mInterpolator:Landroid/view/animation/Interpolator;

    .line 59
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->DEFAULT_ZOOM_DURATION:I

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomDuration:I

    .line 60
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->DEFAULT_MIN_SCALE:F

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    .line 61
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->DEFAULT_MID_SCALE:F

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    .line 62
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->DEFAULT_MAX_SCALE:F

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    const/4 v0, 0x1

    .line 64
    iput-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mAllowParentInterceptOnEdge:Z

    const/4 v1, 0x0

    .line 65
    iput-boolean v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBlockParentIntercept:Z

    .line 74
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    .line 75
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;

    .line 76
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    .line 77
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;

    const/16 v2, 0x9

    .line 78
    new-array v2, v2, [F

    iput-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixValues:[F

    const/4 v2, 0x2

    .line 92
    iput v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    .line 93
    iput v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    .line 95
    iput-boolean v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isRightEnd:Z

    .line 97
    iput-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    .line 98
    iput-boolean v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isLongImage:Z

    .line 99
    sget-object v0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    .line 100
    new-instance v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;

    invoke-direct {v0, p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$1;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V

    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->onGestureListener:Lcom/lxj/xpopup/photoview/OnGestureListener;

    .line 169
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    .line 170
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 171
    invoke-virtual {p1, p0}, Landroid/widget/ImageView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 172
    invoke-virtual {p1}, Landroid/widget/ImageView;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 175
    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseRotation:F

    .line 177
    new-instance v0, Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->onGestureListener:Lcom/lxj/xpopup/photoview/OnGestureListener;

    invoke-direct {v0, v1, v2}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;-><init>(Landroid/content/Context;Lcom/lxj/xpopup/photoview/OnGestureListener;)V

    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    .line 178
    new-instance v0, Landroid/view/GestureDetector;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;

    invoke-direct {v1, p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$2;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mGestureDetector:Landroid/view/GestureDetector;

    .line 203
    new-instance p1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;

    invoke-direct {p1, p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$3;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/CustomGestureDetector;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    return-object p0
.end method

.method static synthetic access$100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewDragListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOnViewDragListener:Lcom/lxj/xpopup/photoview/OnViewDragListener;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;)Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewWidth(Landroid/widget/ImageView;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;Landroid/widget/ImageView;)I
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewHeight(Landroid/widget/ImageView;)I

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)F
    .locals 0

    .line 40
    iget p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    return p0
.end method

.method static synthetic access$1400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnScaleChangedListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleChangeListener:Lcom/lxj/xpopup/photoview/OnScaleChangedListener;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnLongClickListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnSingleFlingListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSingleFlingListener:Lcom/lxj/xpopup/photoview/OnSingleFlingListener;

    return-object p0
.end method

.method static synthetic access$1700()F
    .locals 1

    .line 40
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->DEFAULT_MIN_SCALE:F

    return v0
.end method

.method static synthetic access$1800()I
    .locals 1

    .line 40
    sget v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->SINGLE_TOUCH:I

    return v0
.end method

.method static synthetic access$1900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/View$OnClickListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOnClickListener:Landroid/view/View$OnClickListener;

    return-object p0
.end method

.method static synthetic access$200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/graphics/Matrix;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnViewTapListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mViewTapListener:Lcom/lxj/xpopup/photoview/OnViewTapListener;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnPhotoTapListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mPhotoTapListener:Lcom/lxj/xpopup/photoview/OnPhotoTapListener;

    return-object p0
.end method

.method static synthetic access$2200(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOutsidePhotoTapListener:Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;

    return-object p0
.end method

.method static synthetic access$2300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Lcom/lxj/xpopup/photoview/OnGestureListener;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->onGestureListener:Lcom/lxj/xpopup/photoview/OnGestureListener;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomDuration:I

    return p0
.end method

.method static synthetic access$2500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/view/animation/Interpolator;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mInterpolator:Landroid/view/animation/Interpolator;

    return-object p0
.end method

.method static synthetic access$300(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    return-void
.end method

.method static synthetic access$400(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    return p0
.end method

.method static synthetic access$500(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)I
    .locals 0

    .line 40
    iget p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    return p0
.end method

.method static synthetic access$600(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Landroid/widget/ImageView;
    .locals 0

    .line 40
    iget-object p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mAllowParentInterceptOnEdge:Z

    return p0
.end method

.method static synthetic access$800(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBlockParentIntercept:Z

    return p0
.end method

.method static synthetic access$900(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;)Z
    .locals 0

    .line 40
    iget-boolean p0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isLongImage:Z

    return p0
.end method

.method private cancelFling()V
    .locals 1

    .line 751
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    if-eqz v0, :cond_0

    .line 752
    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;->cancelFling()V

    const/4 v0, 0x0

    .line 753
    iput-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mCurrentFlingRunnable:Lcom/lxj/xpopup/photoview/PhotoViewAttacher$FlingRunnable;

    :cond_0
    return-void
.end method

.method private checkAndDisplayMatrix()V
    .locals 1

    .line 593
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkMatrixBounds()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 594
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setImageViewMatrix(Landroid/graphics/Matrix;)V

    :cond_0
    return-void
.end method

.method private checkMatrixBounds()Z
    .locals 13

    .line 683
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 687
    :cond_0
    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    .line 689
    iget-object v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v4}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewHeight(Landroid/widget/ImageView;)I

    move-result v4

    int-to-float v4, v4

    cmpg-float v5, v2, v4

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v7, -0x1

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/4 v10, 0x2

    const/4 v11, 0x0

    if-gtz v5, :cond_3

    .line 690
    iget v5, v0, Landroid/graphics/RectF;->top:F

    cmpl-float v5, v5, v11

    if-ltz v5, :cond_3

    .line 691
    sget-object v5, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v12, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v12

    aget v5, v5, v12

    if-eq v5, v10, :cond_2

    if-eq v5, v8, :cond_1

    sub-float/2addr v4, v2

    div-float/2addr v4, v6

    .line 699
    iget v2, v0, Landroid/graphics/RectF;->top:F

    goto :goto_0

    :cond_1
    sub-float/2addr v4, v2

    .line 696
    iget v2, v0, Landroid/graphics/RectF;->top:F

    :goto_0
    sub-float/2addr v4, v2

    goto :goto_1

    .line 693
    :cond_2
    iget v2, v0, Landroid/graphics/RectF;->top:F

    neg-float v4, v2

    .line 702
    :goto_1
    iput v10, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    goto :goto_2

    .line 703
    :cond_3
    iget v2, v0, Landroid/graphics/RectF;->top:F

    cmpl-float v2, v2, v11

    if-ltz v2, :cond_4

    .line 704
    iput v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    .line 705
    iget v2, v0, Landroid/graphics/RectF;->top:F

    neg-float v4, v2

    goto :goto_2

    .line 706
    :cond_4
    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float v2, v2, v4

    if-gtz v2, :cond_5

    .line 707
    iput v9, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    .line 708
    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v2

    goto :goto_2

    .line 710
    :cond_5
    iput v7, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mVerticalScrollEdge:I

    move v4, v11

    .line 712
    :goto_2
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewWidth(Landroid/widget/ImageView;)I

    move-result v2

    int-to-float v2, v2

    cmpg-float v5, v3, v2

    if-gtz v5, :cond_8

    .line 715
    iget v5, v0, Landroid/graphics/RectF;->left:F

    cmpl-float v5, v5, v11

    if-ltz v5, :cond_8

    .line 716
    sget-object v1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v5, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v5

    aget v1, v1, v5

    if-eq v1, v10, :cond_7

    if-eq v1, v8, :cond_6

    sub-float/2addr v2, v3

    div-float/2addr v2, v6

    .line 724
    iget v0, v0, Landroid/graphics/RectF;->left:F

    goto :goto_3

    :cond_6
    sub-float/2addr v2, v3

    .line 721
    iget v0, v0, Landroid/graphics/RectF;->left:F

    :goto_3
    sub-float/2addr v2, v0

    move v11, v2

    goto :goto_4

    .line 718
    :cond_7
    iget v0, v0, Landroid/graphics/RectF;->left:F

    neg-float v0, v0

    move v11, v0

    .line 727
    :goto_4
    iput v10, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    goto :goto_5

    .line 728
    :cond_8
    iget v3, v0, Landroid/graphics/RectF;->left:F

    cmpl-float v3, v3, v11

    if-ltz v3, :cond_9

    .line 729
    iput v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    .line 730
    iget v0, v0, Landroid/graphics/RectF;->left:F

    neg-float v11, v0

    goto :goto_5

    .line 731
    :cond_9
    iget v1, v0, Landroid/graphics/RectF;->right:F

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_a

    .line 732
    iget v0, v0, Landroid/graphics/RectF;->right:F

    sub-float v11, v2, v0

    .line 733
    iput v9, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    goto :goto_5

    .line 735
    :cond_a
    iput v7, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mHorizontalScrollEdge:I

    .line 738
    :goto_5
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v11, v4}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    return v9
.end method

.method private getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;
    .locals 4

    .line 605
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 607
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    int-to-float v2, v2

    .line 608
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v3, 0x0

    .line 607
    invoke-virtual {v1, v3, v3, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 609
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 610
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDisplayRect:Landroid/graphics/RectF;

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private getDrawMatrix()Landroid/graphics/Matrix;
    .locals 2

    .line 543
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 544
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 545
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;

    return-object v0
.end method

.method private getImageViewHeight(Landroid/widget/ImageView;)I
    .locals 2

    .line 747
    invoke-virtual {p1}, Landroid/widget/ImageView;->getHeight()I

    move-result v0

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingBottom()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method private getImageViewWidth(Landroid/widget/ImageView;)I
    .locals 2

    .line 743
    invoke-virtual {p1}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/widget/ImageView;->getPaddingRight()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method private resetMatrix()V
    .locals 1

    .line 572
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 573
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseRotation:F

    invoke-virtual {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setRotationBy(F)V

    .line 574
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setImageViewMatrix(Landroid/graphics/Matrix;)V

    .line 575
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkMatrixBounds()Z

    return-void
.end method

.method private setImageViewMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 579
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageMatrix(Landroid/graphics/Matrix;)V

    .line 581
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixChangeListener:Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;

    if-eqz v0, :cond_0

    .line 582
    invoke-direct {p0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 584
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixChangeListener:Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;

    invoke-interface {v0, p1}, Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;->onMatrixChanged(Landroid/graphics/RectF;)V

    :cond_0
    return-void
.end method

.method private updateBaseMatrix(Landroid/graphics/drawable/Drawable;)V
    .locals 10

    if-nez p1, :cond_0

    return-void

    .line 624
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewWidth(Landroid/widget/ImageView;)I

    move-result v0

    int-to-float v0, v0

    .line 625
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getImageViewHeight(Landroid/widget/ImageView;)I

    move-result v1

    int-to-float v1, v1

    .line 626
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    .line 627
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p1

    .line 628
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v3}, Landroid/graphics/Matrix;->reset()V

    int-to-float v2, v2

    div-float v3, v0, v2

    int-to-float p1, p1

    div-float v4, v1, p1

    .line 631
    iget-object v5, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    const/high16 v7, 0x40000000    # 2.0f

    if-ne v5, v6, :cond_1

    .line 632
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    sub-float/2addr v0, v2

    div-float/2addr v0, v7

    sub-float/2addr v1, p1

    div-float/2addr v1, v7

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_0

    .line 635
    :cond_1
    iget-object v5, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    if-ne v5, v6, :cond_2

    .line 636
    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 637
    iget-object v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 638
    iget-object v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v7

    mul-float/2addr p1, v3

    sub-float/2addr v1, p1

    div-float/2addr v1, v7

    invoke-virtual {v4, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto/16 :goto_0

    .line 641
    :cond_2
    iget-object v5, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    const/high16 v8, 0x3f800000    # 1.0f

    if-ne v5, v6, :cond_3

    .line 642
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v8, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 643
    iget-object v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v4, v3, v3}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 644
    iget-object v4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    mul-float/2addr v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, v7

    mul-float/2addr p1, v3

    sub-float/2addr v1, p1

    div-float/2addr v1, v7

    invoke-virtual {v4, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_0

    .line 648
    :cond_3
    new-instance v4, Landroid/graphics/RectF;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v5, v2, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 649
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6, v5, v5, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 650
    iget v7, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseRotation:F

    float-to-int v7, v7

    rem-int/lit16 v7, v7, 0xb4

    if-eqz v7, :cond_4

    .line 651
    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4, v5, v5, p1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 653
    :cond_4
    sget-object v7, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$4;->$SwitchMap$android$widget$ImageView$ScaleType:[I

    iget-object v9, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9}, Landroid/widget/ImageView$ScaleType;->ordinal()I

    move-result v9

    aget v7, v7, v9

    const/4 v9, 0x1

    if-eq v7, v9, :cond_8

    const/4 p1, 0x2

    if-eq v7, p1, :cond_7

    const/4 p1, 0x3

    if-eq v7, p1, :cond_6

    const/4 p1, 0x4

    if-eq v7, p1, :cond_5

    goto :goto_0

    .line 673
    :cond_5
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->FILL:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v4, v6, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_0

    .line 670
    :cond_6
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->END:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v4, v6, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_0

    .line 667
    :cond_7
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->START:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v4, v6, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_0

    :cond_8
    cmpl-float v7, p1, v1

    if-lez v7, :cond_9

    mul-float v7, p1, v8

    div-float/2addr v7, v2

    mul-float/2addr v1, v8

    div-float/2addr v1, v0

    cmpl-float v1, v7, v1

    if-lez v1, :cond_9

    .line 660
    iput-boolean v9, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isLongImage:Z

    .line 661
    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    new-instance v2, Landroid/graphics/RectF;

    mul-float/2addr p1, v3

    invoke-direct {v2, v5, v5, v0, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object p1, Landroid/graphics/Matrix$ScaleToFit;->START:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {v1, v4, v2, p1}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    goto :goto_0

    .line 663
    :cond_9
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseMatrix:Landroid/graphics/Matrix;

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v4, v6, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 679
    :goto_0
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->resetMatrix()V

    return-void
.end method


# virtual methods
.method public getDisplayMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 532
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public getDisplayRect()Landroid/graphics/RectF;
    .locals 1

    .line 279
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkMatrixBounds()Z

    .line 280
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDrawMatrix()Landroid/graphics/Matrix;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect(Landroid/graphics/Matrix;)Landroid/graphics/RectF;

    move-result-object v0

    return-object v0
.end method

.method public getImageMatrix()Landroid/graphics/Matrix;
    .locals 1

    .line 549
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mDrawMatrix:Landroid/graphics/Matrix;

    return-object v0
.end method

.method public getMaximumScale()F
    .locals 1

    .line 321
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    return v0
.end method

.method public getMediumScale()F
    .locals 1

    .line 317
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    return v0
.end method

.method public getMinimumScale()F
    .locals 1

    .line 313
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    return v0
.end method

.method public getScale()F
    .locals 6

    .line 325
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getValue(Landroid/graphics/Matrix;I)F

    move-result v0

    float-to-double v0, v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-float v0, v0

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    const/4 v4, 0x3

    .line 326
    invoke-virtual {p0, v1, v4}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getValue(Landroid/graphics/Matrix;I)F

    move-result v1

    float-to-double v4, v1

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v1

    double-to-float v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    .line 325
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    return v0
.end method

.method public getScaleType()Landroid/widget/ImageView$ScaleType;
    .locals 1

    .line 330
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    return-object v0
.end method

.method public getSuppMatrix(Landroid/graphics/Matrix;)V
    .locals 1

    .line 539
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public getValue(Landroid/graphics/Matrix;I)F
    .locals 1

    .line 564
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixValues:[F

    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    .line 565
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixValues:[F

    aget p1, p1, p2

    return p1
.end method

.method public isZoomEnabled()Z
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 275
    iget-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    return v0
.end method

.method public isZoomable()Z
    .locals 1

    .line 508
    iget-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    return v0
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    if-ne p2, p6, :cond_1

    if-ne p3, p7, :cond_1

    if-ne p4, p8, :cond_1

    if-eq p5, p9, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 338
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->updateBaseMatrix(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 11

    .line 347
    iget-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    const/4 v7, 0x0

    if-eqz v0, :cond_f

    move-object v0, p1

    check-cast v0, Landroid/widget/ImageView;

    invoke-static {v0}, Lcom/lxj/xpopup/photoview/Util;->hasDrawable(Landroid/widget/ImageView;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 348
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v8, 0x1

    if-eqz v0, :cond_8

    if-eq v0, v8, :cond_6

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_6

    goto/16 :goto_5

    .line 385
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->x:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 386
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->y:F

    sub-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 387
    iget-boolean v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isLongImage:Z

    const/high16 v4, 0x40000000    # 2.0f

    if-eqz v3, :cond_3

    cmpl-float v3, v2, v0

    if-lez v3, :cond_1

    move v3, v8

    goto :goto_0

    :cond_1
    move v3, v7

    .line 388
    :goto_0
    iput-boolean v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z

    mul-float/2addr v2, v4

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    move v0, v8

    goto :goto_1

    :cond_2
    move v0, v7

    .line 389
    :goto_1
    iput-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z

    goto/16 :goto_5

    .line 391
    :cond_3
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v3

    float-to-double v5, v3

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    cmpl-double v3, v5, v9

    if-eqz v3, :cond_4

    cmpl-float v3, v2, v0

    if-lez v3, :cond_4

    move v3, v8

    goto :goto_2

    :cond_4
    move v3, v7

    :goto_2
    iput-boolean v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isVertical:Z

    .line 392
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v3

    float-to-double v5, v3

    cmpl-double v3, v5, v9

    if-eqz v3, :cond_5

    mul-float/2addr v2, v4

    cmpl-float v0, v0, v2

    if-lez v0, :cond_5

    move v0, v8

    goto :goto_3

    :cond_5
    move v0, v7

    :goto_3
    iput-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isHorizontal:Z

    goto/16 :goto_5

    .line 365
    :cond_6
    iput-boolean v7, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->isTopEnd:Z

    .line 368
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v0

    iget v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    cmpg-float v0, v0, v2

    if-gez v0, :cond_7

    .line 369
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v0

    if-eqz v0, :cond_9

    move-object v2, v0

    .line 371
    new-instance v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;

    move-object v3, v2

    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v2

    move-object v4, v3

    iget v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    move-object v5, v4

    .line 372
    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;FFFF)V

    .line 371
    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :goto_4
    move v0, v8

    goto :goto_6

    .line 375
    :cond_7
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v0

    iget v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    cmpl-float v0, v0, v2

    if-lez v0, :cond_9

    .line 376
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getDisplayRect()Landroid/graphics/RectF;

    move-result-object v0

    if-eqz v0, :cond_9

    move-object v2, v0

    .line 378
    new-instance v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;

    move-object v3, v2

    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v2

    move-object v4, v3

    iget v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    move-object v5, v4

    .line 379
    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;FFFF)V

    .line 378
    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_4

    .line 350
    :cond_8
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->x:F

    .line 351
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->y:F

    .line 352
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 357
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->cancelFling()V

    if-eqz v0, :cond_9

    .line 359
    invoke-interface {v0, v8}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_9
    :goto_5
    move v0, v7

    .line 397
    :goto_6
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    if-eqz v2, :cond_d

    .line 398
    invoke-virtual {v2}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isScaling()Z

    move-result v0

    .line 399
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    invoke-virtual {v2}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isDragging()Z

    move-result v2

    .line 400
    iget-object v3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    invoke-virtual {v3, p2}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v3

    if-nez v0, :cond_a

    .line 401
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    invoke-virtual {v0}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isScaling()Z

    move-result v0

    if-nez v0, :cond_a

    move v0, v8

    goto :goto_7

    :cond_a
    move v0, v7

    :goto_7
    if-nez v2, :cond_b

    .line 402
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleDragDetector:Lcom/lxj/xpopup/photoview/CustomGestureDetector;

    invoke-virtual {v2}, Lcom/lxj/xpopup/photoview/CustomGestureDetector;->isDragging()Z

    move-result v2

    if-nez v2, :cond_b

    move v2, v8

    goto :goto_8

    :cond_b
    move v2, v7

    :goto_8
    if-eqz v0, :cond_c

    if-eqz v2, :cond_c

    move v7, v8

    .line 403
    :cond_c
    iput-boolean v7, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBlockParentIntercept:Z

    move v0, v3

    .line 406
    :cond_d
    iget-object v2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mGestureDetector:Landroid/view/GestureDetector;

    if-eqz v2, :cond_e

    invoke-virtual {v2, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_e

    return v8

    :cond_e
    return v0

    :cond_f
    return v7
.end method

.method public setAllowParentInterceptOnEdge(Z)V
    .locals 0

    .line 415
    iput-boolean p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mAllowParentInterceptOnEdge:Z

    return-void
.end method

.method public setBaseRotation(F)V
    .locals 1

    const/high16 v0, 0x43b40000    # 360.0f

    rem-float/2addr p1, v0

    .line 296
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseRotation:F

    .line 297
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->update()V

    .line 298
    iget p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mBaseRotation:F

    invoke-virtual {p0, p1}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setRotationBy(F)V

    .line 299
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    return-void
.end method

.method public setDisplayMatrix(Landroid/graphics/Matrix;)Z
    .locals 1

    if-eqz p1, :cond_1

    .line 287
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 290
    :cond_0
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->set(Landroid/graphics/Matrix;)V

    .line 291
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    const/4 p1, 0x1

    return p1

    .line 285
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Matrix cannot be null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setMaximumScale(F)V
    .locals 2

    .line 429
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    iget v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    invoke-static {v0, v1, p1}, Lcom/lxj/xpopup/photoview/Util;->checkZoomLevels(FFF)V

    .line 430
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    return-void
.end method

.method public setMediumScale(F)V
    .locals 2

    .line 424
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    iget v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    invoke-static {v0, p1, v1}, Lcom/lxj/xpopup/photoview/Util;->checkZoomLevels(FFF)V

    .line 425
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    return-void
.end method

.method public setMinimumScale(F)V
    .locals 2

    .line 419
    iget v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    iget v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    invoke-static {p1, v0, v1}, Lcom/lxj/xpopup/photoview/Util;->checkZoomLevels(FFF)V

    .line 420
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    return-void
.end method

.method public setOnClickListener(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 445
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOnClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V
    .locals 1

    .line 262
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mGestureDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->setOnDoubleTapListener(Landroid/view/GestureDetector$OnDoubleTapListener;)V

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 441
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mLongClickListener:Landroid/view/View$OnLongClickListener;

    return-void
.end method

.method public setOnMatrixChangeListener(Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;)V
    .locals 0

    .line 449
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMatrixChangeListener:Lcom/lxj/xpopup/photoview/OnMatrixChangedListener;

    return-void
.end method

.method public setOnOutsidePhotoTapListener(Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;)V
    .locals 0

    .line 457
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOutsidePhotoTapListener:Lcom/lxj/xpopup/photoview/OnOutsidePhotoTapListener;

    return-void
.end method

.method public setOnPhotoTapListener(Lcom/lxj/xpopup/photoview/OnPhotoTapListener;)V
    .locals 0

    .line 453
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mPhotoTapListener:Lcom/lxj/xpopup/photoview/OnPhotoTapListener;

    return-void
.end method

.method public setOnScaleChangeListener(Lcom/lxj/xpopup/photoview/OnScaleChangedListener;)V
    .locals 0

    .line 266
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleChangeListener:Lcom/lxj/xpopup/photoview/OnScaleChangedListener;

    return-void
.end method

.method public setOnSingleFlingListener(Lcom/lxj/xpopup/photoview/OnSingleFlingListener;)V
    .locals 0

    .line 270
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSingleFlingListener:Lcom/lxj/xpopup/photoview/OnSingleFlingListener;

    return-void
.end method

.method public setOnViewDragListener(Lcom/lxj/xpopup/photoview/OnViewDragListener;)V
    .locals 0

    .line 465
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mOnViewDragListener:Lcom/lxj/xpopup/photoview/OnViewDragListener;

    return-void
.end method

.method public setOnViewTapListener(Lcom/lxj/xpopup/photoview/OnViewTapListener;)V
    .locals 0

    .line 461
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mViewTapListener:Lcom/lxj/xpopup/photoview/OnViewTapListener;

    return-void
.end method

.method public setRotationBy(F)V
    .locals 2

    .line 308
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 309
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    return-void
.end method

.method public setRotationTo(F)V
    .locals 2

    .line 303
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 304
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    return-void
.end method

.method public setScale(F)V
    .locals 1

    const/4 v0, 0x0

    .line 469
    invoke-virtual {p0, p1, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FZ)V

    return-void
.end method

.method public setScale(FFFZ)V
    .locals 6

    if-eqz p4, :cond_0

    .line 483
    iget-object p4, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    new-instance v0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;

    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->getScale()F

    move-result v2

    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher$AnimatedZoomRunnable;-><init>(Lcom/lxj/xpopup/photoview/PhotoViewAttacher;FFFF)V

    invoke-virtual {p4, v0}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    .line 486
    iget-object p1, v1, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mSuppMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, v3, v3, v4, v5}, Landroid/graphics/Matrix;->setScale(FFFF)V

    .line 487
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->checkAndDisplayMatrix()V

    return-void
.end method

.method public setScale(FZ)V
    .locals 2

    .line 473
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getRight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget-object v1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getBottom()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->setScale(FFFZ)V

    return-void
.end method

.method public setScaleLevels(FFF)V
    .locals 0

    .line 434
    invoke-static {p1, p2, p3}, Lcom/lxj/xpopup/photoview/Util;->checkZoomLevels(FFF)V

    .line 435
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMinScale:F

    .line 436
    iput p2, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMidScale:F

    .line 437
    iput p3, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mMaxScale:F

    return-void
.end method

.method public setScaleType(Landroid/widget/ImageView$ScaleType;)V
    .locals 1

    .line 501
    invoke-static {p1}, Lcom/lxj/xpopup/photoview/Util;->isSupportedScaleType(Landroid/widget/ImageView$ScaleType;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    if-eq p1, v0, :cond_0

    .line 502
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mScaleType:Landroid/widget/ImageView$ScaleType;

    .line 503
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->update()V

    :cond_0
    return-void
.end method

.method public setZoomInterpolator(Landroid/view/animation/Interpolator;)V
    .locals 0

    .line 497
    iput-object p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mInterpolator:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public setZoomTransitionDuration(I)V
    .locals 0

    .line 553
    iput p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomDuration:I

    return-void
.end method

.method public setZoomable(Z)V
    .locals 0

    .line 512
    iput-boolean p1, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    .line 513
    invoke-virtual {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->update()V

    return-void
.end method

.method public update()V
    .locals 1

    .line 517
    iget-boolean v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mZoomEnabled:Z

    if-eqz v0, :cond_0

    .line 519
    iget-object v0, p0, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->updateBaseMatrix(Landroid/graphics/drawable/Drawable;)V

    return-void

    .line 522
    :cond_0
    invoke-direct {p0}, Lcom/lxj/xpopup/photoview/PhotoViewAttacher;->resetMatrix()V

    return-void
.end method
